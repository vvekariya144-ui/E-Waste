using System;
using System.Web.UI;

namespace E_Waste
{
    public partial class VerifyOTP : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            Response.Redirect("ResetPassword.aspx");
        }
    }
}
