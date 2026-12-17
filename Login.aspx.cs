using System;
using System.Data.SqlClient;

public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session[DbHelper.SessionUserEmailKey] != null)
        {
            DbHelper.SafeRedirect(this, "User Details.aspx");
            return;
        }

        if (!IsPostBack && Request.QueryString["registered"] == "1")
        {
            DbHelper.ShowAlert(lblMessage, "Registration successful! You can now log in.", false);
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string email = TextBox1.Text.Trim();
        string password = TextBox2.Text;

        if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
        {
            DbHelper.ShowAlert(lblMessage, "Please enter both email and password.", true);
            return;
        }

        using (SqlConnection con = DbHelper.CreateConnection())
        using (SqlCommand com = new SqlCommand("SELECT email FROM register WHERE email = @email AND pass = @pass", con))
        {
            com.Parameters.AddWithValue("@email", email);
            com.Parameters.AddWithValue("@pass", password);
            con.Open();

            object result = com.ExecuteScalar();
            if (result != null)
            {
                Session[DbHelper.SessionUserEmailKey] = Convert.ToString(result);
                DbHelper.SafeRedirect(this, "User Details.aspx");
                return;
            }
        }

        DbHelper.ShowAlert(lblMessage, "Check whether Email or Password is incorrect.", true);
    }
}
