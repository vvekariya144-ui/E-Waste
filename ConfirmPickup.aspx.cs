using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class ConfirmPickup : Page
    {
        string cs = ConfigurationManager.ConnectionStrings["EwasteConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                if (Session["Booking_ItemName"] == null)
                {
                    Response.Redirect("AddEWaste.aspx");
                    return;
                }

                lblConfirmItem.Text = Session["Booking_ItemName"].ToString() + " (" + Session["Booking_CategoryName"].ToString() + ")";
                lblConfirmDetails.Text = "Quantity: " + Session["Booking_Quantity"].ToString() + " Unit(s) • " + Session["Booking_Description"].ToString();
                lblConfirmUser.Text = Session["UserName"] != null ? Session["UserName"].ToString() : "User";
                lblConfirmAddress.Text = Session["Booking_Address"].ToString();
                lblConfirmSchedule.Text = Session["Booking_PickupDate"].ToString() + " • " + Session["Booking_TimeSlot"].ToString();
                lblConfirmPrice.Text = "\u20B9 " + Convert.ToDecimal(Session["Booking_EstimatedPrice"]).ToString("N2");
            }
        }

        protected void btnFinalSubmit_Click(object sender, EventArgs e)
        {
            if (Session["Booking_ItemName"] == null)
            {
                Response.Redirect("AddEWaste.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);
            int categoryId = Convert.ToInt32(Session["Booking_CategoryId"]);
            string itemName = Session["Booking_ItemName"].ToString();
            string itemDetails = Session["Booking_Description"].ToString();
            int quantity = Convert.ToInt32(Session["Booking_Quantity"]);
            decimal estimatedPrice = Convert.ToDecimal(Session["Booking_EstimatedPrice"]);
            string pickupAddress = Session["Booking_Address"].ToString();
            DateTime pickupDate = DateTime.Now.AddDays(1);
            DateTime.TryParse(Session["Booking_PickupDate"].ToString(), out pickupDate);
            string timeSlot = Session["Booking_TimeSlot"].ToString();
            string requestCode = "#REQ-" + new Random().Next(1000, 9999).ToString();

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(@"INSERT INTO PickupRequests 
                    (Requestcode, Userid, Categoryid, Itemname, Itemdetails, Quantity, Estimatedprice, Pickupaddress, Pickupdate, Pickuptimeslot, Status, Createddate) 
                    VALUES (@Requestcode, @Userid, @Categoryid, @Itemname, @Itemdetails, @Quantity, @Estimatedprice, @Pickupaddress, @Pickupdate, @Pickuptimeslot, @Status, GETDATE())", con);

                cmd.Parameters.AddWithValue("@Requestcode", requestCode);
                cmd.Parameters.AddWithValue("@Userid", userId);
                cmd.Parameters.AddWithValue("@Categoryid", categoryId);
                cmd.Parameters.AddWithValue("@Itemname", itemName);
                cmd.Parameters.AddWithValue("@Itemdetails", itemDetails + " | " + quantity + " Unit(s)");
                cmd.Parameters.AddWithValue("@Quantity", quantity);
                cmd.Parameters.AddWithValue("@Estimatedprice", estimatedPrice);
                cmd.Parameters.AddWithValue("@Pickupaddress", pickupAddress);
                cmd.Parameters.AddWithValue("@Pickupdate", pickupDate);
                cmd.Parameters.AddWithValue("@Pickuptimeslot", timeSlot);
                cmd.Parameters.AddWithValue("@Status", "Pending");

                cmd.ExecuteNonQuery();
            }

            Session.Remove("Booking_CategoryId");
            Session.Remove("Booking_CategoryName");
            Session.Remove("Booking_ItemName");
            Session.Remove("Booking_Quantity");
            Session.Remove("Booking_Description");
            Session.Remove("Booking_PickupDate");
            Session.Remove("Booking_TimeSlot");
            Session.Remove("Booking_Address");
            Session.Remove("Booking_EstimatedPrice");

            Response.Redirect("MyRequests.aspx");
        }
    }
}
