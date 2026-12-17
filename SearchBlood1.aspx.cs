using System;
using System.Collections.Generic;
using System.Data.SqlClient;

public partial class SearchBlood1 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            DbHelper.PopulateBloodGroups(DropDownList1, "All Blood Groups");
            DbHelper.PopulateCities(DropDownList2, "All Cities");
            BindDonors();
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        BindDonors();
    }

    protected void btnGoLogin_Click(object sender, EventArgs e)
    {
        DbHelper.SafeRedirect(this, "Login.aspx");
    }

    private void BindDonors()
    {
        var conditions = new List<string>();
        var parameters = new List<SqlParameter>();

        if (!string.IsNullOrEmpty(DropDownList1.SelectedValue))
        {
            conditions.Add("bgroup = @bgroup");
            parameters.Add(new SqlParameter("@bgroup", DropDownList1.SelectedValue));
        }

        if (!string.IsNullOrEmpty(DropDownList2.SelectedValue))
        {
            conditions.Add("city = @city");
            parameters.Add(new SqlParameter("@city", DropDownList2.SelectedValue));
        }

        string sql = "SELECT fname, email, dob, bgroup, how, m_num, adress, city FROM register";
        if (conditions.Count > 0)
        {
            sql += " WHERE " + string.Join(" AND ", conditions);
        }
        sql += " ORDER BY fname";

        DbHelper.BindQuery(GridView1, sql, parameters.ToArray());
    }
}
