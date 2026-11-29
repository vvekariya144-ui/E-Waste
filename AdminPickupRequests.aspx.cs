using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace E_Waste
{
    public partial class AdminPickupRequests : Page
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
                LoadRecyclerDropdown();
                ViewState["CurrentFilter"] = "All";
                BindGrid("All");
            }
        }

        private void LoadRecyclerDropdown()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT Id, Companyname FROM RecyclerPartners ORDER BY Companyname", con);
                SqlDataReader dr = cmd.ExecuteReader();
                ddlRecyclerAgency.Items.Clear();
                while (dr.Read())
                {
                    ddlRecyclerAgency.Items.Add(new ListItem(dr["Companyname"].ToString(), dr["Id"].ToString()));
                }
                dr.Close();
            }
        }

        private DataTable LoadRequestsFromDb()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("RequestId");
            dt.Columns.Add("UserId");
            dt.Columns.Add("EstimatedPriceVal");
            dt.Columns.Add("RecyclerIdVal");
            dt.Columns.Add("ReqIdUser");
            dt.Columns.Add("UserEmail");
            dt.Columns.Add("ItemName");
            dt.Columns.Add("Category");
            dt.Columns.Add("PickupSchedule");
            dt.Columns.Add("UserEarning");
            dt.Columns.Add("Status");
            dt.Columns.Add("StatusClass");
            dt.Columns.Add("ActionText");
            dt.Columns.Add("ActionCommand");
            dt.Columns.Add("AssignedRecycler");

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(@"SELECT p.Id, p.Userid, p.Requestcode, u.Fullname, u.Email, p.Itemname, c.Categoryname, p.Quantity,
                                                         p.Pickupdate, p.Pickuptimeslot, p.Estimatedprice, p.Status, p.Recyclerid,
                                                         ISNULL(r.Companyname, '') AS RecyclerName
                                                  FROM PickupRequests p
                                                  INNER JOIN Users u ON p.Userid = u.Id
                                                  INNER JOIN Categories c ON p.Categoryid = c.Id
                                                  LEFT JOIN RecyclerPartners r ON p.Recyclerid = r.Id
                                                  ORDER BY p.Id DESC", con);
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    string status = dr["Status"] != DBNull.Value ? dr["Status"].ToString() : "Pending";
                    string statusClass = "badge-pending";
                    string actionText = "Assign Recycler";
                    string actionCommand = "Assign";

                    if (status == "Accepted")
                    {
                        statusClass = "badge-accepted";
                        actionText = "Complete Pickup";
                        actionCommand = "Track";
                    }
                    else if (status == "Completed")
                    {
                        statusClass = "badge-completed";
                        actionText = "View Certificate";
                        actionCommand = "Certificate";
                    }

                    string dateText = dr["Pickupdate"] != DBNull.Value ? Convert.ToDateTime(dr["Pickupdate"]).ToString("dd MMM yyyy") : "";
                    if (dr["Pickuptimeslot"] != DBNull.Value) dateText += ", " + dr["Pickuptimeslot"].ToString();

                    int qty = dr["Quantity"] != DBNull.Value ? Convert.ToInt32(dr["Quantity"]) : 1;
                    decimal price = dr["Estimatedprice"] != DBNull.Value ? Convert.ToDecimal(dr["Estimatedprice"]) : 0;

                    dt.Rows.Add(
                        dr["Id"].ToString(),
                        dr["Userid"].ToString(),
                        price.ToString(),
                        dr["Recyclerid"] != DBNull.Value ? dr["Recyclerid"].ToString() : "0",
                        dr["Requestcode"].ToString() + " | " + dr["Fullname"].ToString(),
                        dr["Email"].ToString(),
                        dr["Itemname"].ToString(),
                        dr["Categoryname"].ToString() + " | " + qty + " Unit(s)",
                        dateText,
                        "\u20B9 " + price.ToString("N0"),
                        status,
                        statusClass,
                        actionText,
                        actionCommand,
                        dr["RecyclerName"].ToString()
                    );
                }
                dr.Close();
            }

            ViewState["AdminRequestsData"] = dt;
            return dt;
        }

        private void BindGrid(string filter)
        {
            ViewState["CurrentFilter"] = filter;
            DataTable dt = LoadRequestsFromDb();
            DataTable boundTable = dt;

            if (filter != "All")
            {
                DataView dv = dt.DefaultView;
                dv.RowFilter = "Status = '" + filter + "'";
                boundTable = dv.ToTable();
            }

            ViewState["BoundAdminRequests"] = boundTable;
            gvAdminRequests.DataSource = boundTable;
            gvAdminRequests.DataBind();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            string filter = btn.CommandArgument;

            btnFilterAll.CssClass = "pill-btn";
            btnFilterPending.CssClass = "pill-btn";
            btnFilterAccepted.CssClass = "pill-btn";
            btnFilterCompleted.CssClass = "pill-btn";
            btn.CssClass = "pill-btn active";

            BindGrid(filter);
        }

        protected void gvAdminRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int index = Convert.ToInt32(e.CommandArgument);
            DataTable dt = ViewState["BoundAdminRequests"] as DataTable;
            if (dt == null) dt = LoadRequestsFromDb();

            if (index < 0 || index >= dt.Rows.Count) return;

            int requestId = Convert.ToInt32(dt.Rows[index]["RequestId"]);

            if (e.CommandName == "Assign")
            {
                hfSelectedRowIndex.Value = requestId.ToString();
                lblModalReqId.Text = dt.Rows[index]["ReqIdUser"].ToString();
                lblModalItem.Text = dt.Rows[index]["ItemName"].ToString() + " (" + dt.Rows[index]["Category"].ToString() + ")";
                pnlAssignModal.Visible = true;
            }
            else if (e.CommandName == "Track")
            {
                int userId = Convert.ToInt32(dt.Rows[index]["UserId"]);
                decimal priceEarned = Convert.ToDecimal(dt.Rows[index]["EstimatedPriceVal"]);
                int recyclerId = Convert.ToInt32(dt.Rows[index]["RecyclerIdVal"]);
                int rewardPoints = 50;

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("UPDATE PickupRequests SET Status = @Status WHERE Id = @Id", con);
                    cmd.Parameters.AddWithValue("@Status", "Completed");
                    cmd.Parameters.AddWithValue("@Id", requestId);
                    cmd.ExecuteNonQuery();

                    SqlCommand histCmd = new SqlCommand("INSERT INTO RecyclingHistory (Userid, Requestid, Completeddate, Priceearned, Rewardpoints) VALUES (@Userid, @Requestid, GETDATE(), @Priceearned, @Rewardpoints)", con);
                    histCmd.Parameters.AddWithValue("@Userid", userId);
                    histCmd.Parameters.AddWithValue("@Requestid", requestId);
                    histCmd.Parameters.AddWithValue("@Priceearned", priceEarned);
                    histCmd.Parameters.AddWithValue("@Rewardpoints", rewardPoints);
                    histCmd.ExecuteNonQuery();

                    if (recyclerId > 0)
                    {
                        SqlCommand recCmd = new SqlCommand("UPDATE RecyclerPartners SET Totalpickupscompleted = ISNULL(Totalpickupscompleted, 0) + 1 WHERE Id = @RecId", con);
                        recCmd.Parameters.AddWithValue("@RecId", recyclerId);
                        recCmd.ExecuteNonQuery();
                    }
                }

                pnlAlert.Visible = true;
                lblAlertMessage.Text = "Pickup " + dt.Rows[index]["ReqIdUser"].ToString() + " marked as Completed and added to Recycling History!";
                BindGrid(ViewState["CurrentFilter"] != null ? ViewState["CurrentFilter"].ToString() : "All");
            }
            else if (e.CommandName == "Certificate")
            {
                pnlAlert.Visible = true;
                lblAlertMessage.Text = "Disposal certificate verified for " + dt.Rows[index]["ReqIdUser"].ToString() + ". Processed by " + dt.Rows[index]["AssignedRecycler"].ToString() + ".";
            }
        }

        protected void btnConfirmAssign_Click(object sender, EventArgs e)
        {
            int requestId;
            if (int.TryParse(hfSelectedRowIndex.Value, out requestId) && ddlRecyclerAgency.Items.Count > 0)
            {
                int recyclerId = Convert.ToInt32(ddlRecyclerAgency.SelectedValue);
                string selectedAgency = ddlRecyclerAgency.SelectedItem.Text;

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("UPDATE PickupRequests SET Status = @Status, Recyclerid = @RecyclerId WHERE Id = @Id", con);
                    cmd.Parameters.AddWithValue("@Status", "Accepted");
                    cmd.Parameters.AddWithValue("@RecyclerId", recyclerId);
                    cmd.Parameters.AddWithValue("@Id", requestId);
                    cmd.ExecuteNonQuery();
                }

                pnlAssignModal.Visible = false;
                pnlAlert.Visible = true;
                lblAlertMessage.Text = "Recycler partner (" + selectedAgency + ") successfully assigned to " + lblModalReqId.Text + "!";

                BindGrid(ViewState["CurrentFilter"] != null ? ViewState["CurrentFilter"].ToString() : "All");
            }
        }

        protected void btnCancelAssign_Click(object sender, EventArgs e)
        {
            pnlAssignModal.Visible = false;
        }
    }
}
