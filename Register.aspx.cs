using System;
using System.Data.SqlClient;

public partial class Register1 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            DbHelper.PopulateBloodGroups(DropDownList1, "Select Blood Group");
            DbHelper.PopulateCities(DropDownList3, "Select City");
        }
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        string fullName = TextBox1.Text.Trim();
        string password = TextBox2.Text;
        string confirmPassword = TextBox4.Text;
        string email = TextBox3.Text.Trim();
        string dobRaw = TextBox5.Text.Trim();
        string bloodGroup = DropDownList1.SelectedValue;
        string frequency = DropDownList2.SelectedValue;
        string mobile = TextBox9.Text.Trim();
        string address = TextBox10.Text.Trim();
        string city = DropDownList3.SelectedValue;

        if (!CheckBox1.Checked)
        {
            DbHelper.ShowAlert(lblMessage, "Please confirm that you meet the blood donation eligibility criteria.", true);
            return;
        }

        if (string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(email) ||
            string.IsNullOrEmpty(password) || string.IsNullOrEmpty(dobRaw) ||
            string.IsNullOrEmpty(bloodGroup) || string.IsNullOrEmpty(frequency) ||
            string.IsNullOrEmpty(mobile) || string.IsNullOrEmpty(address) ||
            string.IsNullOrEmpty(city) || (!Male.Checked && !Female.Checked))
        {
            DbHelper.ShowAlert(lblMessage, "Please fill in all required (*) fields.", true);
            return;
        }

        if (!DbHelper.IsValidEmail(email))
        {
            DbHelper.ShowAlert(lblMessage, "Please enter a valid email address.", true);
            return;
        }

        if (password != confirmPassword)
        {
            DbHelper.ShowAlert(lblMessage, "Password and Confirm Password do not match.", true);
            return;
        }

        DateTime dob;
        if (!DateTime.TryParse(dobRaw, out dob))
        {
            DbHelper.ShowAlert(lblMessage, "Please enter a valid date of birth.", true);
            return;
        }

        using (SqlConnection con = DbHelper.CreateConnection())
        {
            con.Open();

            using (SqlCommand checkCmd = new SqlCommand("SELECT COUNT(1) FROM register WHERE email = @email", con))
            {
                checkCmd.Parameters.AddWithValue("@email", email);
                int existing = Convert.ToInt32(checkCmd.ExecuteScalar());
                if (existing > 0)
                {
                    DbHelper.ShowAlert(lblMessage, "An account with this email address is already registered.", true);
                    return;
                }
            }

            const string insertSql = @"
INSERT INTO register (fname, pass, email, dob, bgroup, how, m_num, adress, city)
VALUES (@fname, @pass, @email, @dob, @bgroup, @how, @m_num, @adress, @city)";

            using (SqlCommand cmd = new SqlCommand(insertSql, con))
            {
                cmd.Parameters.AddWithValue("@fname", fullName);
                cmd.Parameters.AddWithValue("@pass", password);
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Parameters.AddWithValue("@dob", dob.Date);
                cmd.Parameters.AddWithValue("@bgroup", bloodGroup);
                cmd.Parameters.AddWithValue("@how", frequency);
                cmd.Parameters.AddWithValue("@m_num", mobile);
                cmd.Parameters.AddWithValue("@adress", address);
                cmd.Parameters.AddWithValue("@city", city);
                cmd.ExecuteNonQuery();
            }
        }

        DbHelper.SafeRedirect(this, "Login.aspx?registered=1");
    }
}
