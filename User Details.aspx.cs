using System;
using System.Data.SqlClient;

public partial class Blood_Requests : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string userEmail = Session[DbHelper.SessionUserEmailKey] as string;
        if (string.IsNullOrEmpty(userEmail))
        {
            DbHelper.SafeRedirect(this, "Login.aspx");
            return;
        }

        if (!IsPostBack)
        {
            TextBox3.Text = userEmail;
            BindRequests();
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string userEmail = Session[DbHelper.SessionUserEmailKey] as string;
        if (string.IsNullOrEmpty(userEmail))
        {
            DbHelper.SafeRedirect(this, "Login.aspx");
            return;
        }

        string oldPassword = TextBox4.Text;
        string newPassword = TextBox1.Text;
        string confirmPassword = TextBox2.Text;

        if (string.IsNullOrEmpty(oldPassword) || string.IsNullOrEmpty(newPassword) || string.IsNullOrEmpty(confirmPassword))
        {
            DbHelper.ShowAlert(lblMessage, "Please fill in old password, new password, and confirmation.", true);
            return;
        }

        if (newPassword != confirmPassword)
        {
            DbHelper.ShowAlert(lblMessage, "New Password and Confirm New Password do not match.", true);
            return;
        }

        using (SqlConnection con = DbHelper.CreateConnection())
        using (SqlCommand com = new SqlCommand("UPDATE register SET pass = @newPass WHERE email = @email AND pass = @oldPass", con))
        {
            com.Parameters.AddWithValue("@newPass", newPassword);
            com.Parameters.AddWithValue("@email", userEmail);
            com.Parameters.AddWithValue("@oldPass", oldPassword);
            con.Open();

            int rows = com.ExecuteNonQuery();
            if (rows == 0)
            {
                DbHelper.ShowAlert(lblMessage, "Current password is incorrect.", true);
                return;
            }
        }

        DbHelper.ShowAlert(lblMessage, "Password updated successfully.", false);
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        DbHelper.SafeRedirect(this, "Login.aspx");
    }

    private void BindRequests()
    {
        DbHelper.BindQuery(GridView1, "SELECT pname, bgroup, city, dname, haddress, cname, c_id, c_no, req FROM request ORDER BY req");
    }
}
