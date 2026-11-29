using System;
using System.Web.UI;

namespace E_Waste
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRequestPickup_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddEWaste.aspx");
        }
    }
}
