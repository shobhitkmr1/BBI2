using System;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

/// <summary>
/// Provides centralized database connections, dropdown lists, and UI feedback helpers.
/// </summary>
public static class DbHelper
{
    public const string SessionUserEmailKey = "UserEmail";

    private static readonly string[] BloodGroups =
    {
        "A+", "A-", "B+", "B-", "O+", "O-", "AB+", "AB-", "A"
    };

    private static readonly string[] Cities =
    {
        "Ghaziabad", "Delhi", "Shahdara", "Lucknow", "Moradabad",
        "Faridabad", "Gurgaon", "Noida", "Hapur", "Mumbai",
        "Varanasi", "Bangalore", "Jaipur", "Goa", "Vadodara"
    };

    /// <summary>
    /// Creates a new SqlConnection configured from Web.config's DatabaseConnectionString.
    /// </summary>
    public static SqlConnection CreateConnection()
    {
        string connStr = WebConfigurationManager.ConnectionStrings["DatabaseConnectionString"].ConnectionString;
        return new SqlConnection(connStr);
    }

    /// <summary>
    /// Completes the current HTTP request safely after Response.Redirect(..., false).
    /// </summary>
    public static void SafeRedirect(Page page, string url)
    {
        page.Response.Redirect(url, false);
        var ctx = System.Web.HttpContext.Current;
        if (ctx != null && ctx.ApplicationInstance != null)
        {
            ctx.ApplicationInstance.CompleteRequest();
        }
    }

    /// <summary>
    /// Populates a blood group dropdown consistently across search, registration, and request pages.
    /// </summary>
    public static void PopulateBloodGroups(DropDownList list, string defaultText)
    {
        PopulateList(list, defaultText, BloodGroups);
    }

    /// <summary>
    /// Populates a city dropdown consistently across search, registration, and request pages.
    /// </summary>
    public static void PopulateCities(DropDownList list, string defaultText)
    {
        PopulateList(list, defaultText, Cities);
    }

    private static void PopulateList(DropDownList list, string defaultText, string[] items)
    {
        list.Items.Clear();
        list.Items.Add(new ListItem(defaultText, string.Empty));
        foreach (string item in items)
        {
            list.Items.Add(new ListItem(item, item));
        }
    }

    /// <summary>
    /// Displays an inline error or success alert banner inside a Label control.
    /// </summary>
    public static void ShowAlert(Label label, string message, bool isError)
    {
        label.Visible = true;
        label.Text = System.Web.HttpUtility.HtmlEncode(message);
        label.CssClass = isError ? "alert alert-error" : "alert alert-success";
    }

    /// <summary>
    /// Executes a parameterized SELECT query and binds the resulting DataTable to a GridView.
    /// </summary>
    public static void BindQuery(GridView grid, string sql, params SqlParameter[] parameters)
    {
        using (SqlConnection con = CreateConnection())
        using (SqlCommand cmd = new SqlCommand(sql, con))
        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
        {
            if (parameters != null)
            {
                foreach (SqlParameter param in parameters)
                {
                    cmd.Parameters.Add(param);
                }
            }

            DataTable dt = new DataTable();
            da.Fill(dt);
            grid.DataSource = dt;
            grid.DataBind();
        }
    }

    /// <summary>
    /// Validates basic email address syntax.
    /// </summary>
    public static bool IsValidEmail(string email)
    {
        if (string.IsNullOrWhiteSpace(email))
        {
            return false;
        }

        try
        {
            var addr = new MailAddress(email);
            return string.Equals(addr.Address, email, StringComparison.OrdinalIgnoreCase);
        }
        catch
        {
            return false;
        }
    }
}
