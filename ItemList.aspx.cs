using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Simpleaspweb
{
    public partial class ItemList : System.Web.UI.Page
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

                string query = "";

                if (chkDeleted.Checked)
                {
                    query = "SELECT * FROM ItemMaster WHERE ISDELETED IN ('True','Y')";
                }
                else
                {
                    query = "SELECT * FROM ItemMaster WHERE ISDELETED IN ('False','N') OR ISDELETED IS NULL";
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

            string desc = ((TextBox)row.Cells[1].Controls[0]).Text;
            string type = ((TextBox)row.Cells[2].Controls[0]).Text;
            string price = ((TextBox)row.Cells[3].Controls[0]).Text;
            string qty = ((TextBox)row.Cells[4].Controls[0]).Text;

            using (OracleConnection con = new OracleConnection(conStr))
            {
                con.Open();

                OracleCommand cmd = new OracleCommand(
                    "UPDATE ItemMaster SET ITEMDESC=:d, ITEMTYPE=:t, ITEMPRICE=:p, QTYHAND=:q WHERE ITEMNO=:id",
                    con);

                cmd.Parameters.Add("d", desc);
                cmd.Parameters.Add("t", type);
                cmd.Parameters.Add("p", price);
                cmd.Parameters.Add("q", qty);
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

                OracleCommand cmd = new OracleCommand(
                    "UPDATE ItemMaster SET ISDELETED='True' WHERE ITEMNO=:id", con);

                cmd.Parameters.Add("id", id);
                cmd.ExecuteNonQuery();
            }

            LoadData();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Restore")
            {
                using (OracleConnection con = new OracleConnection(conStr))
                {
                    con.Open();

                    OracleCommand cmd = new OracleCommand(
                        "UPDATE ItemMaster SET ISDELETED='False' WHERE ITEMNO=:id", con);

                    cmd.Parameters.Add("id", e.CommandArgument.ToString());
                    cmd.ExecuteNonQuery();
                }

                LoadData();
            }

            if (e.CommandName == "View")
            {
                Response.Redirect("ItemDetails.aspx?id=" + e.CommandArgument);
            }
        }

        protected void chkDeleted_CheckedChanged(object sender, EventArgs e)
        {
            LoadData();
        }
    }
}