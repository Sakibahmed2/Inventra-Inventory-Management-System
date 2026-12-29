using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace inventra
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CheckDatabaseConnection();
            }
        }

        private void CheckDatabaseConnection()
        {
            string connStr = ConfigurationManager.ConnectionStrings["InventraDb"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                using (SqlCommand cmd = new SqlCommand("dbo.sp_PingDatabase", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    conn.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblDbStatus.Text = "DB Connected — Setup Complete";
                            lblDbStatus.CssClass = "badge bg-success fs-6 p-2";
                            lblDbDetails.Text = $"Database: {reader["DatabaseName"]} | Categories: {reader["CategoryCount"]} | Products: {reader["ProductCount"]} | Server UTC: {reader["ServerTimeUtc"]}";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblDbStatus.Text = "DB Connection Failed";
                lblDbStatus.CssClass = "badge bg-danger fs-6 p-2";
                lblDbDetails.Text = ex.Message;
            }
        }
    }
}