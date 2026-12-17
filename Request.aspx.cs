using System;
using System.Data.SqlClient;

public partial class Request1 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            DbHelper.PopulateBloodGroups(DropDownList1, "Select Blood Group");
            DbHelper.PopulateCities(DropDownList2, "Select City");
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string patientName = TextBox5.Text.Trim();
        string bloodGroup = DropDownList1.SelectedValue;
        string city = DropDownList2.SelectedValue;
        string doctorName = TextBox4.Text.Trim();
        string hospitalAddress = TextBox6.Text.Trim();
        string contactName = TextBox1.Text.Trim();
        string contactEmail = TextBox2.Text.Trim();
        string contactNumber = TextBox3.Text.Trim();
        string requiredDate = TextBox7.Text.Trim();

        if (!CheckBox1.Checked)
        {
            DbHelper.ShowAlert(lblMessage, "Please confirm that the submitted details are true.", true);
            return;
        }

        if (string.IsNullOrEmpty(patientName) || string.IsNullOrEmpty(bloodGroup) ||
            string.IsNullOrEmpty(city) || string.IsNullOrEmpty(doctorName) ||
            string.IsNullOrEmpty(hospitalAddress) || string.IsNullOrEmpty(contactName) ||
            string.IsNullOrEmpty(contactEmail) || string.IsNullOrEmpty(contactNumber) ||
            string.IsNullOrEmpty(requiredDate))
        {
            DbHelper.ShowAlert(lblMessage, "Please fill in all required (*) fields.", true);
            return;
        }

        if (!DbHelper.IsValidEmail(contactEmail))
        {
            DbHelper.ShowAlert(lblMessage, "Please enter a valid contact email address.", true);
            return;
        }

        using (SqlConnection con = DbHelper.CreateConnection())
        {
            con.Open();
            const string insertSql = @"
INSERT INTO request (pname, bgroup, city, dname, haddress, cname, c_id, c_no, req)
VALUES (@pname, @bgroup, @city, @dname, @haddress, @cname, @c_id, @c_no, @req)";

            using (SqlCommand cmd = new SqlCommand(insertSql, con))
            {
                cmd.Parameters.AddWithValue("@pname", patientName);
                cmd.Parameters.AddWithValue("@bgroup", bloodGroup);
                cmd.Parameters.AddWithValue("@city", city);
                cmd.Parameters.AddWithValue("@dname", doctorName);
                cmd.Parameters.AddWithValue("@haddress", hospitalAddress);
                cmd.Parameters.AddWithValue("@cname", contactName);
                cmd.Parameters.AddWithValue("@c_id", contactEmail);
                cmd.Parameters.AddWithValue("@c_no", contactNumber);
                cmd.Parameters.AddWithValue("@req", requiredDate);
                cmd.ExecuteNonQuery();
            }
        }

        TextBox5.Text = string.Empty;
        DropDownList1.SelectedIndex = 0;
        DropDownList2.SelectedIndex = 0;
        TextBox4.Text = string.Empty;
        TextBox6.Text = string.Empty;
        TextBox1.Text = string.Empty;
        TextBox2.Text = string.Empty;
        TextBox3.Text = string.Empty;
        TextBox7.Text = string.Empty;
        CheckBox1.Checked = false;

        DbHelper.ShowAlert(lblMessage, "Blood request submitted successfully.", false);
    }
}
