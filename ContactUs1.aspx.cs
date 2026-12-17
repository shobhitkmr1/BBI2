using System;

public partial class ContactUs1 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            DbHelper.BindQuery(GridView2, "SELECT fname, bgroup, how, city FROM register ORDER BY city, fname");
        }
    }
}
