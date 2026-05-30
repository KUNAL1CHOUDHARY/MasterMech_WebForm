using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Web.UI.WebControls;

namespace MyWebForm
{
    public partial class CustomerList : System.Web.UI.Page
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

                OracleDataAdapter da = new OracleDataAdapter(
                    "SELECT * FROM CUSTOMER WHERE CUSTSTS='ACT'", con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        // 🔥 DELETE (SOFT DELETE)
        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            string id = GridView1.DataKeys[e.RowIndex].Value.ToString();

            using (OracleConnection con = new OracleConnection(conStr))
            {
                con.Open();

                OracleCommand cmd = new OracleCommand(
                    "UPDATE CUSTOMER SET CUSTSTS='INA' WHERE CUSTNO=:id", con);

                cmd.Parameters.Add("id", id);
                cmd.ExecuteNonQuery();
            }

            LoadData();
        }

        // 🔥 EDIT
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

            string fname = ((TextBox)row.Cells[1].Controls[0]).Text;
            string lname = ((TextBox)row.Cells[2].Controls[0]).Text;
            string mob = ((TextBox)row.Cells[3].Controls[0]).Text;
            string email = ((TextBox)row.Cells[4].Controls[0]).Text;
            string city = ((TextBox)row.Cells[5].Controls[0]).Text;

            using (OracleConnection con = new OracleConnection(conStr))
            {
                con.Open();

                OracleCommand cmd = new OracleCommand(
                    "UPDATE CUSTOMER SET CUSTFNAME=:fn, CUSTLNAME=:ln, CUSTMOBNO=:mob, CUSTEMAIL=:em, CUSTCITY=:city WHERE CUSTNO=:id",
                    con);

                cmd.Parameters.Add("fn", fname);
                cmd.Parameters.Add("ln", lname);
                cmd.Parameters.Add("mob", mob);
                cmd.Parameters.Add("em", email);
                cmd.Parameters.Add("city", city);
                cmd.Parameters.Add("id", id);

                cmd.ExecuteNonQuery();
            }

            GridView1.EditIndex = -1;
            LoadData();
        }

        // 🔥 VIEW REDIRECT
        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "View")
            {
                string id = e.CommandArgument.ToString();
                Response.Redirect("CustomerDetails.aspx?id=" + id);
            }
        }
    }
}