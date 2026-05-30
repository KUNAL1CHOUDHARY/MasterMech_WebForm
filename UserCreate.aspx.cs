using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebForm
{
    public partial class UserCreate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        string conStr = ConfigurationManager.ConnectionStrings["OracleDb"].ConnectionString;

        protected void btnSave_Click(object sender, EventArgs e)
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {
                con.Open();

                string query = @"INSERT INTO USERDTL 
        (USERID, USERNAME, PASSWORD, MOBILE, EMAILID, USERTYPE) 
        VALUES 
        (:USERID, :USERNAME, :PASSWORD, :MOBILE, :EMAILID, :USERTYPE)";

                OracleCommand cmd = new OracleCommand(query, con);

                cmd.Parameters.Add(":USERID", txtUserId.Text);
                cmd.Parameters.Add(":USERNAME", txtUsername.Text);
                cmd.Parameters.Add(":PASSWORD", txtPwd.Text);
                cmd.Parameters.Add(":MOBILE", txtMob.Text);
                cmd.Parameters.Add(":EMAILID", txtEmail.Text);
                cmd.Parameters.Add(":USERTYPE", txtType.SelectedValue);

                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "✅ User Saved Successfully";
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserList.aspx");
        }
    }
}