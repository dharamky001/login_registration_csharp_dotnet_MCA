using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace myreq
{
    public partial class Search : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("firstpage.aspx"); // redirect to home page
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                // Use CAST for Phone if it's numeric
                string query = @"
                    SELECT FullName, Gender, Phone, Email, Username
                    FROM Users
                    WHERE FullName LIKE @Search
                       OR CAST(Phone AS VARCHAR) LIKE @Search
                       OR Email LIKE @Search
                       OR Username LIKE @Search";

                SqlCommand cmd = new SqlCommand(query, con);

                string searchText = "%" + txtSearch.Text.Trim() + "%";
                cmd.Parameters.AddWithValue("@Search", searchText);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvUsers.DataSource = dt;
                gvUsers.DataBind();
            }
        }
    }
}
