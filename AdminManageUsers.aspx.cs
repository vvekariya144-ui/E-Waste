using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace E_Waste
{
    public partial class AdminManageUsers : Page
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
                BindGrid("All");
            }
        }

        private DataTable LoadUsersFromDb()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("FullName");
            dt.Columns.Add("Email");
            dt.Columns.Add("Phone");
            dt.Columns.Add("Role");
            dt.Columns.Add("TotalPickups");
            dt.Columns.Add("Status");
            dt.Columns.Add("StatusClass");
            dt.Columns.Add("SuspendText");
            dt.Columns.Add("SuspendClass");

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(@"SELECT u.Fullname, u.Email, u.Phonenumber, u.Role, u.Status,
                                                         (SELECT COUNT(*) FROM PickupRequests p WHERE p.Userid = u.Id) AS PickupCount
                                                  FROM Users u ORDER BY u.Id DESC", con);
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    string role = dr["Role"] != DBNull.Value ? dr["Role"].ToString() : "User";
                    string status = dr["Status"] != DBNull.Value ? dr["Status"].ToString() : "Active";
                    string statusClass = status == "Active" ? "badge-active" : "badge-suspended";
                    string suspendText = role == "Admin" ? "" : (status == "Active" ? "Suspend" : "Reactivate");
                    string suspendClass = role == "Admin" ? "" : (status == "Active" ? "action-link danger" : "action-link");
                    int count = dr["PickupCount"] != DBNull.Value ? Convert.ToInt32(dr["PickupCount"]) : 0;

                    dt.Rows.Add(
                        dr["Fullname"].ToString(),
                        dr["Email"].ToString(),
                        dr["Phonenumber"] != DBNull.Value ? dr["Phonenumber"].ToString() : "",
                        role,
                        role == "Admin" ? "0 (Admin)" : count + " Pickup(s)",
                        status,
                        statusClass,
                        suspendText,
                        suspendClass
                    );
                }
                dr.Close();

                SqlCommand adminCmd = new SqlCommand("SELECT AdminUser FROM Admins", con);
                SqlDataReader adminDr = adminCmd.ExecuteReader();
                while (adminDr.Read())
                {
                    dt.Rows.Add(
                        "System Admin",
                        adminDr["AdminUser"].ToString(),
                        "-",
                        "Admin",
                        "0 (Admin)",
                        "Active",
                        "badge-active",
                        "",
                        ""
                    );
                }
                adminDr.Close();
            }

            ViewState["AdminUsersData"] = dt;
            return dt;
        }

        private void BindGrid(string filter)
        {
            DataTable dt = LoadUsersFromDb();
            if (filter != "All")
            {
                DataView dv = dt.DefaultView;
                dv.RowFilter = "Role = '" + filter + "'";
                gvUsers.DataSource = dv;
            }
            else
            {
                gvUsers.DataSource = dt;
            }
            gvUsers.DataBind();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            string filter = btn.CommandArgument;

            btnFilterAll.CssClass = "pill-btn";
            btnFilterUsers.CssClass = "pill-btn";
            btnFilterRecyclers.CssClass = "pill-btn";
            btnFilterAdmins.CssClass = "pill-btn";
            btn.CssClass = "pill-btn active";

            BindGrid(filter);
        }
    }
}
