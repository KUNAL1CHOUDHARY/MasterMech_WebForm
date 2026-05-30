using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebForm
{
    public partial class UserManage : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["OracleDb"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }

        void LoadData()
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {
                con.Open();

                string query;

                if (chkDeleted.Checked)
                {
                    query = "SELECT * FROM USERDTL WHERE ISDELETED='True'";
                }
                else
                {
                    query = "SELECT * FROM USERDTL WHERE NVL(ISDELETED,'False')='False'";
                }

                OracleDataAdapter da = new OracleDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            LoadData();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            LoadData();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            string id = GridView1.DataKeys[e.RowIndex].Value.ToString();

            GridViewRow row = GridView1.Rows[e.RowIndex];

            string name = ((TextBox)row.Cells[1].Controls[0]).Text;
            string mob = ((TextBox)row.Cells[2].Controls[0]).Text;
            string email = ((TextBox)row.Cells[3].Controls[0]).Text;
            string type = ((TextBox)row.Cells[4].Controls[0]).Text;

            using (OracleConnection con = new OracleConnection(conStr))
            {
                con.Open();

                string query = @"UPDATE USERDTL SET 
                        USERNAME=:name,
                        MOBNO=:mob,
                        EMAILID=:email,
                        USERTYPE=:type
                        WHERE USERID=:id";

                OracleCommand cmd = new OracleCommand(query, con);

                cmd.Parameters.Add("name", name);
                cmd.Parameters.Add("mob", mob);
                cmd.Parameters.Add("email", email);
                cmd.Parameters.Add("type", type);
                cmd.Parameters.Add("id", id);

                cmd.ExecuteNonQuery();
            }

            GridView1.EditIndex = -1;
            LoadData();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            string id = GridView1.DataKeys[e.RowIndex].Value.ToString();

            using (OracleConnection con = new OracleConnection(conStr))
            {
                con.Open();

                string query = "UPDATE USERDTL SET ISDELETED='True' WHERE USERID=:id";

                OracleCommand cmd = new OracleCommand(query, con);
                cmd.Parameters.Add("id", id);

                cmd.ExecuteNonQuery();
            }

            LoadData();
        }

        //protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        //{
        //    if (e.CommandName == "Details")
        //    {
        //        string id = e.CommandArgument.ToString();

        //        using (OracleConnection con = new OracleConnection(conStr))
        //        {
        //            con.Open();

        //            OracleCommand cmd = new OracleCommand("SELECT * FROM USERDTL WHERE USERID=:id", con);
        //            cmd.Parameters.Add("id", id);

        //            OracleDataReader dr = cmd.ExecuteReader();

        //            if (dr.Read())
        //            {
        //                string msg =
        //                    "Name: " + dr["USERNAME"] + "\\n" +
        //                    "Mobile: " + dr["MOBNO"] + "\\n" +
        //                    "Email: " + dr["EMAILID"] + "\\n" +
        //                    "Type: " + dr["USERTYPE"];

        //                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('" + msg + "');", true);
        //            }
        //        }
        //    }
        //}

        //protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        //{
        //    if (e.CommandName == "Restore")
        //    {
        //        string id = e.CommandArgument.ToString();

        //        using (OracleConnection con = new OracleConnection(conStr))
        //        {
        //            con.Open();

        //            string query = "UPDATE USERDTL SET ISDELETED='False' WHERE USERID=:id";

        //            OracleCommand cmd = new OracleCommand(query, con);
        //            cmd.Parameters.Add("id", id);

        //            cmd.ExecuteNonQuery();
        //        }

        //        LoadData();
        //    }
        //}

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            // 🔥 DETAILS
            if (e.CommandName == "Details")
            {
                string id = e.CommandArgument.ToString();

                using (OracleConnection con = new OracleConnection(conStr))
                {
                    con.Open();

                    OracleCommand cmd = new OracleCommand(
                        "SELECT * FROM USERDTL WHERE USERID=:id", con);

                    cmd.Parameters.Add("id", id);

                    OracleDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        string msg =
                            "Name: " + dr["USERNAME"] + "\\n" +
                            "Mobile: " + dr["MOBNO"] + "\\n" +
                            "Email: " + dr["EMAILID"] + "\\n" +
                            "Type: " + dr["USERTYPE"];

                        ClientScript.RegisterStartupScript(
                            this.GetType(), "alert", "alert('" + msg + "');", true);
                    }
                }
            }

            // 🔥 RESTORE
            else if (e.CommandName == "Restore")
            {
                string id = e.CommandArgument.ToString();

                using (OracleConnection con = new OracleConnection(conStr))
                {
                    con.Open();

                    string query = "UPDATE USERDTL SET ISDELETED='False' WHERE USERID=:id";

                    OracleCommand cmd = new OracleCommand(query, con);
                    cmd.Parameters.Add("id", id);

                    cmd.ExecuteNonQuery();
                }

                LoadData();
            }
        }

        protected void chkDeleted_CheckedChanged(object sender, EventArgs e)
        {
            LoadData();
        }
    }
}