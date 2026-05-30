using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;

namespace MyWebForm

{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string conStr = ConfigurationManager.ConnectionStrings["OracleDb"].ConnectionString;

            using (OracleConnection con = new OracleConnection(conStr))
            {
                con.Open();

                string query = "SELECT COUNT(*) FROM UserDtl WHERE UserName=:uname AND Pwd=:pwd";

                OracleCommand cmd = new OracleCommand(query, con);
                cmd.Parameters.Add("uname", txtUsername.Text);
                cmd.Parameters.Add("pwd", txtPassword.Text);

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                if (count > 0)
                {
                    // ✅ only on success
                    Session["UserName"] = txtUsername.Text;

                    lblMessage.Text = "Login Successful 🎉";
                    lblMessage.ForeColor = System.Drawing.Color.Green;

                    Response.Redirect("Default.aspx");
                }
                else
                {
                    lblMessage.Text = "Invalid Username ❌";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }
}