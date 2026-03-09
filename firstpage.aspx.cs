using System;

namespace myreg
{
    public partial class firstpage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void GoToLogin(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }

        protected void GoToRegister(object sender, EventArgs e)
        {
            Response.Redirect("WebForm1.aspx");
        }

        protected void GoToSearch(object sender, EventArgs e)
        {
            Response.Redirect("Search.aspx");
        }
    }
}
