using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace E_Waste
{
    public partial class AddEWaste : Page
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
                LoadCategories();
                LoadUserAddress();
                CalculatePrice();
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT Id, Categoryname, Rateperunit, Unittype FROM Categories WHERE Status = @Status ORDER BY Id", con);
                cmd.Parameters.AddWithValue("@Status", "Active");

                SqlDataReader dr = cmd.ExecuteReader();
                ddlCategory.Items.Clear();
                while (dr.Read())
                {
                    string unit = dr["Unittype"] != DBNull.Value ? dr["Unittype"].ToString().Replace("Per ", "").ToLower() : "piece";
                    string text = dr["Categoryname"].ToString() + " (\u20B9 " + Convert.ToDecimal(dr["Rateperunit"]).ToString("N0") + " / " + unit + ")";
                    ddlCategory.Items.Add(new ListItem(text, dr["Id"].ToString()));
                }
                dr.Close();
            }
        }

        private void LoadUserAddress()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT Address, City, Pincode FROM Users WHERE Id = @UserId", con);
                cmd.Parameters.AddWithValue("@UserId", userId);
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    string addr = dr["Address"] != DBNull.Value ? dr["Address"].ToString() : "";
                    string city = dr["City"] != DBNull.Value ? dr["City"].ToString() : "";
                    string pin = dr["Pincode"] != DBNull.Value ? dr["Pincode"].ToString() : "";

                    if (!string.IsNullOrWhiteSpace(addr))
                    {
                        lblAddressHeader.Text = addr;
                        txtAddressLine1.Text = addr;
                    }
                    if (!string.IsNullOrWhiteSpace(city) || !string.IsNullOrWhiteSpace(pin))
                    {
                        string line2 = (city + " " + pin).Trim();
                        lblAddressText.Text = line2;
                        txtAddressLine2.Text = line2;
                    }
                }
                dr.Close();
            }
        }

        protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            CalculatePrice();
        }

        protected void txtQuantity_TextChanged(object sender, EventArgs e)
        {
            CalculatePrice();
        }

        private decimal GetSelectedCategoryRate()
        {
            decimal rate = 0;
            if (ddlCategory.Items.Count == 0) return rate;

            int catId;
            if (int.TryParse(ddlCategory.SelectedValue, out catId))
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("SELECT Rateperunit FROM Categories WHERE Id = @Id", con);
                    cmd.Parameters.AddWithValue("@Id", catId);
                    object result = cmd.ExecuteScalar();
                    if (result != null && result != DBNull.Value)
                    {
                        rate = Convert.ToDecimal(result);
                    }
                }
            }
            return rate;
        }

        private void CalculatePrice()
        {
            decimal rate = GetSelectedCategoryRate();
            int qty = 1;
            string rawVal = System.Text.RegularExpressions.Regex.Replace(txtQuantity.Text.Trim(), @"[^\d]", "");
            int.TryParse(rawVal, out qty);
            if (qty <= 0) qty = 1;
            decimal total = rate * qty;
            lblEstimatedPrice.Text = "\u20B9 " + total.ToString("N2");
        }

        protected void btnToggleChangeAddress_Click(object sender, EventArgs e)
        {
            pnlEditAddress.Visible = !pnlEditAddress.Visible;
        }

        protected void btnSaveAddress_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrWhiteSpace(txtAddressLine1.Text))
            {
                lblAddressHeader.Text = txtAddressLine1.Text.Trim();
            }
            if (!string.IsNullOrWhiteSpace(txtAddressLine2.Text))
            {
                lblAddressText.Text = txtAddressLine2.Text.Trim();
            }
            pnlEditAddress.Visible = false;
        }

        protected void btnConfirmBooking_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                decimal rate = GetSelectedCategoryRate();
                int qty = 1;
                int.TryParse(txtQuantity.Text.Trim(), out qty);
                if (qty <= 0) qty = 1;
                decimal total = rate * qty;

                Session["Booking_CategoryId"] = ddlCategory.SelectedValue;
                Session["Booking_CategoryName"] = ddlCategory.SelectedItem != null ? ddlCategory.SelectedItem.Text : "";
                Session["Booking_ItemName"] = txtItemName.Text.Trim();
                Session["Booking_Quantity"] = qty;
                Session["Booking_Description"] = txtDescription.Text.Trim();
                Session["Booking_PickupDate"] = txtPickupDate.Text.Trim();
                Session["Booking_TimeSlot"] = ddlTimeSlot.SelectedValue;
                Session["Booking_Address"] = lblAddressHeader.Text.Trim() + ", " + lblAddressText.Text.Trim();
                Session["Booking_EstimatedPrice"] = total;

                Response.Redirect("ConfirmPickup.aspx");
            }
        }
    }
}
