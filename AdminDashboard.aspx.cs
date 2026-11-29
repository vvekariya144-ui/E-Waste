using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace E_Waste
{
    public partial class AdminDashboard : Page
    {
        string cs = ConfigurationManager.ConnectionStrings["EwasteConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadAdminStats();
                LoadQueue();
            }
        }

        private void LoadAdminStats()
        {
            string adminName = Session["UserName"] != null ? Session["UserName"].ToString() : "Admin";
            lblAdminName.Text = adminName;
            lblAdminInitials.Text = adminName.Length >= 2 ? adminName.Substring(0, 2).ToUpper() : "AD";

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlCommand usersCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Role = @Role", con);
                usersCmd.Parameters.AddWithValue("@Role", "User");
                lblRegUsers.Text = Convert.ToInt32(usersCmd.ExecuteScalar()).ToString();

                SqlCommand reqCmd = new SqlCommand("SELECT COUNT(*) FROM PickupRequests", con);
                lblTotalRequests.Text = Convert.ToInt32(reqCmd.ExecuteScalar()).ToString();

                SqlCommand recCmd = new SqlCommand("SELECT ISNULL(SUM(Quantity), 0) FROM PickupRequests WHERE Status = @Status", con);
                recCmd.Parameters.AddWithValue("@Status", "Completed");
                lblTotalRecycled.Text = Convert.ToInt32(recCmd.ExecuteScalar()) + " Units";

                SqlCommand paidCmd = new SqlCommand("SELECT ISNULL(SUM(Priceearned), 0) FROM RecyclingHistory", con);
                decimal totalPaid = Convert.ToDecimal(paidCmd.ExecuteScalar());
                lblTotalPaid.Text = "\u20B9 " + totalPaid.ToString("N0");
            }
        }

        private void LoadQueue()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("UserName");
            dt.Columns.Add("UserEmail");
            dt.Columns.Add("ItemName");
            dt.Columns.Add("Category");
            dt.Columns.Add("DateTime");
            dt.Columns.Add("Price");
            dt.Columns.Add("Status");
            dt.Columns.Add("StatusClass");

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(@"SELECT TOP 10 u.Fullname, u.Email, p.Itemname, c.Categoryname, p.Quantity, p.Pickupdate, p.Pickuptimeslot, p.Estimatedprice, p.Status
                                                  FROM PickupRequests p
                                                  INNER JOIN Users u ON p.Userid = u.Id
                                                  INNER JOIN Categories c ON p.Categoryid = c.Id
                                                  ORDER BY p.Id DESC", con);
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    string status = dr["Status"] != DBNull.Value ? dr["Status"].ToString() : "Pending";
                    string statusClass = "badge-pending";
                    if (status == "Accepted") statusClass = "badge-accepted";
                    else if (status == "Completed") statusClass = "badge-completed";

                    string dateText = dr["Pickupdate"] != DBNull.Value ? Convert.ToDateTime(dr["Pickupdate"]).ToString("dd MMM yyyy") : "";
                    if (dr["Pickuptimeslot"] != DBNull.Value) dateText += ", " + dr["Pickuptimeslot"].ToString();

                    int qty = dr["Quantity"] != DBNull.Value ? Convert.ToInt32(dr["Quantity"]) : 1;
                    decimal price = dr["Estimatedprice"] != DBNull.Value ? Convert.ToDecimal(dr["Estimatedprice"]) : 0;

                    dt.Rows.Add(
                        dr["Fullname"].ToString(),
                        dr["Email"].ToString(),
                        dr["Itemname"].ToString(),
                        dr["Categoryname"].ToString() + " | " + qty + " Unit(s)",
                        dateText,
                        "\u20B9 " + price.ToString("N0"),
                        status,
                        statusClass
                    );
                }
                dr.Close();
            }

            gvAdminQueue.DataSource = dt;
            gvAdminQueue.DataBind();
        }
    }
}
