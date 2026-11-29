using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace E_Waste
{
    public partial class MyRequests : Page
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
                ViewState["CurrentFilter"] = "All";
                BindGrid("All");
            }
        }

        private DataTable LoadRequestsFromDb()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("ReqId");
            dt.Columns.Add("ItemName");
            dt.Columns.Add("ItemDetails");
            dt.Columns.Add("ScheduledDate");
            dt.Columns.Add("Price");
            dt.Columns.Add("Status");
            dt.Columns.Add("StatusClass");
            dt.Columns.Add("ActionText");
            dt.Columns.Add("ActionClass");
            dt.Columns.Add("RecyclerName");

            int userId = Convert.ToInt32(Session["UserId"]);
            int countAll = 0, countPending = 0, countAccepted = 0, countCompleted = 0;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(@"SELECT p.Requestcode, p.Itemname, p.Itemdetails, p.Estimatedprice, p.Pickupdate, p.Pickuptimeslot, p.Status,
                                                         ISNULL(r.Companyname, 'Awaiting Partner Assignment') AS RecyclerName
                                                  FROM PickupRequests p
                                                  LEFT JOIN RecyclerPartners r ON p.Recyclerid = r.Id
                                                  WHERE p.Userid = @UserId
                                                  ORDER BY p.Id DESC", con);
                cmd.Parameters.AddWithValue("@UserId", userId);

                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    countAll++;
                    string status = dr["Status"] != DBNull.Value ? dr["Status"].ToString() : "Pending";
                    string statusClass = "badge-pending";
                    string actionText = "Track";
                    string actionClass = "btn-track";

                    if (status == "Pending")
                    {
                        countPending++;
                    }
                    else if (status == "Accepted")
                    {
                        countAccepted++;
                        statusClass = "badge-accepted";
                    }
                    else
                    {
                        countCompleted++;
                        statusClass = "badge-completed";
                        actionText = "View Details";
                        actionClass = "btn-details";
                    }

                    string dateText = "";
                    if (dr["Pickupdate"] != DBNull.Value)
                    {
                        dateText = Convert.ToDateTime(dr["Pickupdate"]).ToString("dd MMM yyyy");
                    }
                    if (dr["Pickuptimeslot"] != DBNull.Value)
                    {
                        dateText += ", " + dr["Pickuptimeslot"].ToString();
                    }

                    decimal price = dr["Estimatedprice"] != DBNull.Value ? Convert.ToDecimal(dr["Estimatedprice"]) : 0;

                    dt.Rows.Add(
                        dr["Requestcode"].ToString(),
                        dr["Itemname"].ToString(),
                        dr["Itemdetails"] != DBNull.Value ? dr["Itemdetails"].ToString() : "",
                        dateText,
                        "\u20B9 " + price.ToString("N0"),
                        status,
                        statusClass,
                        actionText,
                        actionClass,
                        dr["RecyclerName"].ToString()
                    );
                }
                dr.Close();
            }

            btnFilterAll.Text = "All (" + countAll + ")";
            btnFilterPending.Text = "Pending (" + countPending + ")";
            btnFilterAccepted.Text = "Accepted (" + countAccepted + ")";
            btnFilterCompleted.Text = "Completed (" + countCompleted + ")";

            ViewState["MyRequestsData"] = dt;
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

            ViewState["BoundRequestsData"] = boundTable;
            gvMyRequests.DataSource = boundTable;
            gvMyRequests.DataBind();
        }

        protected void gvMyRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int index;
            if (int.TryParse(e.CommandArgument.ToString(), out index))
            {
                DataTable dt = ViewState["BoundRequestsData"] as DataTable;
                if (dt == null) dt = LoadRequestsFromDb();

                if (index >= 0 && index < dt.Rows.Count)
                {
                    string reqId = dt.Rows[index]["ReqId"].ToString();
                    string itemName = dt.Rows[index]["ItemName"].ToString();
                    string details = dt.Rows[index]["ItemDetails"].ToString();
                    string date = dt.Rows[index]["ScheduledDate"].ToString();
                    string price = dt.Rows[index]["Price"].ToString();
                    string status = dt.Rows[index]["Status"].ToString();
                    string recycler = dt.Rows[index]["RecyclerName"].ToString();

                    lblTrackTitle.Text = "Track Request " + reqId + " - " + itemName;
                    lblTrackSub.Text = details + " | Scheduled: " + date;
                    lblTrackPrice.Text = price;
                    lblTrackStatus.Text = status;
                    lblTrackStatus.CssClass = dt.Rows[index]["StatusClass"].ToString();
                    lblTrackRecycler.Text = recycler;

                    lblStep1Date.Text = date;

                    if (status == "Pending")
                    {
                        step1.Attributes["class"] = "timeline-step completed";
                        step2.Attributes["class"] = "timeline-step active";
                        lblStep2Text.Text = "Searching Nearest Recycler Partner...";
                        step3.Attributes["class"] = "timeline-step";
                        lblStep3Text.Text = "Pending Partner Dispatch";
                        step4.Attributes["class"] = "timeline-step";
                        lblStep4Text.Text = "Pending Cash Credit (" + price + ")";
                    }
                    else if (status == "Accepted")
                    {
                        step1.Attributes["class"] = "timeline-step completed";
                        step2.Attributes["class"] = "timeline-step completed";
                        lblStep2Text.Text = "Assigned: " + recycler;
                        step3.Attributes["class"] = "timeline-step active";
                        lblStep3Text.Text = "Pickup Agent Out for Delivery";
                        step4.Attributes["class"] = "timeline-step";
                        lblStep4Text.Text = "Estimated Payout: " + price;
                    }
                    else
                    {
                        step1.Attributes["class"] = "timeline-step completed";
                        step2.Attributes["class"] = "timeline-step completed";
                        lblStep2Text.Text = "Assigned: " + recycler;
                        step3.Attributes["class"] = "timeline-step completed";
                        lblStep3Text.Text = "Pickup & Inspection Completed";
                        step4.Attributes["class"] = "timeline-step completed";
                        lblStep4Text.Text = "Payout Completed (" + price + ")";
                    }

                    pnlTrackModal.Visible = true;
                }
            }
        }

        protected void btnCloseTrackModal_Click(object sender, EventArgs e)
        {
            pnlTrackModal.Visible = false;
        }

        protected void btnFilterAll_Click(object sender, EventArgs e)
        {
            SetActivePill(btnFilterAll);
            BindGrid("All");
        }

        protected void btnFilterPending_Click(object sender, EventArgs e)
        {
            SetActivePill(btnFilterPending);
            BindGrid("Pending");
        }

        protected void btnFilterAccepted_Click(object sender, EventArgs e)
        {
            SetActivePill(btnFilterAccepted);
            BindGrid("Accepted");
        }

        protected void btnFilterCompleted_Click(object sender, EventArgs e)
        {
            SetActivePill(btnFilterCompleted);
            BindGrid("Completed");
        }

        private void SetActivePill(Button btn)
        {
            btnFilterAll.CssClass = "pill-btn";
            btnFilterPending.CssClass = "pill-btn";
            btnFilterAccepted.CssClass = "pill-btn";
            btnFilterCompleted.CssClass = "pill-btn";
            btn.CssClass = "pill-btn active";
        }
    }
}
