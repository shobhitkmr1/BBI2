using System;

public partial class BBI : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session[DbHelper.SessionUserEmailKey] != null)
        {
            lnkAuth.NavigateUrl = "~/User Details.aspx";
            lnkAuth.Text = "My Account";
        }
        else
        {
            lnkAuth.NavigateUrl = "~/Login.aspx";
            lnkAuth.Text = "Login";
        }
    }
}
