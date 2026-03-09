using System;
using System.Configuration;
using System.Data.SqlClient;

namespace myreg
{
    public partial class Dashboard : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                LoadUserDetails();
            }
        }

        void LoadUserDetails()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM Users WHERE Username=@u OR Email=@u";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@u", Session["user"].ToString());

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblName.Text = dr["FullName"].ToString();
                    lblGender.Text = dr["Gender"].ToString();
                    lblPhone.Text = dr["Phone"].ToString();
                    lblEmail.Text = dr["Email"].ToString();
                    lblUsername.Text = dr["Username"].ToString();
                }
            }
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            txtName.Text = lblName.Text;
            txtPhone.Text = lblPhone.Text;
            txtEmail.Text = lblEmail.Text;
            ddlGender.SelectedValue = lblGender.Text;

            ToggleEdit(true);
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"UPDATE Users SET 
                                FullName=@n,
                                Gender=@g,
                                Phone=@p,
                                Email=@e
                                WHERE Username=@u";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@g", ddlGender.SelectedValue);
                cmd.Parameters.AddWithValue("@p", txtPhone.Text);
                cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                cmd.Parameters.AddWithValue("@u", Session["user"].ToString());

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "Profile Updated Successfully!";
            ToggleEdit(false);
            LoadUserDetails();
        }

        void ToggleEdit(bool edit)
        {
            lblName.Visible = !edit;
            lblGender.Visible = !edit;
            lblPhone.Visible = !edit;
            lblEmail.Visible = !edit;

            txtName.Visible = edit;
            ddlGender.Visible = edit;
            txtPhone.Visible = edit;
            txtEmail.Visible = edit;

            btnEdit.Visible = !edit;
            btnSave.Visible = edit;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
