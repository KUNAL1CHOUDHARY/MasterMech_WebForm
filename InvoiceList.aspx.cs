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
    public partial class InvoiceList : System.Web.UI.Page
    {
        string conStr =
           ConfigurationManager.ConnectionStrings["OracleDb"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }

        void LoadData()
        {
            using (OracleConnection con =
                new OracleConnection(conStr))
            {
                con.Open();

                string query = "";

                if (chkDeleted.Checked)
                {
                    query = @"
                    SELECT
                        I.INNVOICENO,
                        I.CUSTNO,
                        I.INVOICEDATE,
                        C.CUSTFNAME,
                        C.CUSTLNAME,
                        C.CUSTEMAIL,
                        C.CUSTSTATE,
                        NVL(I.DELETED,'N') AS DELETED
                    FROM INVOICE2025_2026 I
                    LEFT JOIN CUSTOMER C
                    ON I.CUSTNO = C.CUSTNO
                    WHERE NVL(I.DELETED,'N')='Y'
                    ORDER BY I.INNVOICENO DESC";
                }
                else
                {
                    query = @"
                    SELECT
                        I.INNVOICENO,
                        I.CUSTNO,
                        I.INVOICEDATE,
                        C.CUSTFNAME,
                        C.CUSTLNAME,
                        C.CUSTEMAIL,
                        C.CUSTSTATE,
                        NVL(I.DELETED,'N') AS DELETED
                    FROM INVOICE2025_2026 I
                    LEFT JOIN CUSTOMER C
                    ON I.CUSTNO = C.CUSTNO
                    WHERE NVL(I.DELETED,'N')='N'
                    ORDER BY I.INNVOICENO DESC";
                }
                OracleDataAdapter da =
                    new OracleDataAdapter(query, con);

                DataTable dt = new DataTable();

                da.Fill(dt);

                GridView1.DataSource = dt;

                GridView1.DataBind();
            }
        }


        protected void chkDeleted_CheckedChanged(
    object sender,
    EventArgs e)
        {
            LoadData();
        }

        // DELETE

        protected void GridView1_RowDeleting(
            object sender,
            GridViewDeleteEventArgs e)
        {
            string id =
                GridView1.DataKeys[e.RowIndex]
                .Value.ToString();

            using (OracleConnection con =
                new OracleConnection(conStr))
            {
                con.Open();

                OracleCommand cmd =
                    new OracleCommand(

                    @"UPDATE INVOICE2025_2026

              SET DELETED='Y',
                  DELETEDON=SYSDATE,
                  DELETEDBY='ADMIN'

              WHERE INNVOICENO=:id",

                    con);

                cmd.Parameters.Add("id", id);

                cmd.ExecuteNonQuery();
            }

            LoadData();
        }

        // EDIT

        protected void GridView1_RowEditing(object sender,
            GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;

            LoadData();
        }

        protected void GridView1_RowCancelingEdit(object sender,
            GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;

            LoadData();
        }

        protected void GridView1_RowUpdating(
    object sender,
    GridViewUpdateEventArgs e)
        {
            string invoiceid =
                GridView1.DataKeys[e.RowIndex]
                .Value.ToString();

            GridViewRow row =
                GridView1.Rows[e.RowIndex];

            string custno =
                ((TextBox)row.Cells[1].Controls[0]).Text;

            string invoicedate =
                ((TextBox)row.Cells[2].Controls[0]).Text;

            string fname =
                ((TextBox)row.Cells[3].Controls[0]).Text;

            string lname =
                ((TextBox)row.Cells[4].Controls[0]).Text;

            string email =
                ((TextBox)row.Cells[5].Controls[0]).Text;

            string state =
                ((TextBox)row.Cells[6].Controls[0]).Text;

            using (OracleConnection con =
                new OracleConnection(conStr))
            {
                con.Open();

                // UPDATE INVOICE

                OracleCommand cmd1 =
                    new OracleCommand(

                    @"UPDATE INVOICE2025_2026

              SET CUSTNO=:cust,
                  INVOICEDATE=
                  TO_DATE(:dt,'YYYY-MM-DD')

              WHERE INNVOICENO=:id",

                    con);

                cmd1.Parameters.Add("cust", custno);

                cmd1.Parameters.Add("dt",
                    Convert.ToDateTime(invoicedate)
                    .ToString("yyyy-MM-dd"));

                cmd1.Parameters.Add("id", invoiceid);

                cmd1.ExecuteNonQuery();

                // UPDATE CUSTOMER

                OracleCommand cmd2 =
                    new OracleCommand(

                    @"UPDATE CUSTOMER

              SET CUSTFNAME=:fn,
                  CUSTLNAME=:ln,
                  CUSTEMAIL=:em,
                  CUSTSTATE=:st

              WHERE CUSTNO=:cust",

                    con);

                cmd2.Parameters.Add("fn", fname);

                cmd2.Parameters.Add("ln", lname);

                cmd2.Parameters.Add("em", email);

                cmd2.Parameters.Add("st", state);

                cmd2.Parameters.Add("cust", custno);

                cmd2.ExecuteNonQuery();
            }

            GridView1.EditIndex = -1;

            LoadData();
        }

        // DETAILS PAGE and RESTORE button

        protected void GridView1_RowCommand(
    object sender,
    GridViewCommandEventArgs e)
        {
            if (e.CommandName == "View")
            {
                Response.Redirect(
                    "InvoiceDetails.aspx?id="
                    + e.CommandArgument);
            }

            if (e.CommandName == "Restore")
            {
                using (OracleConnection con =
                    new OracleConnection(conStr))
                {
                    con.Open();

                    OracleCommand cmd =
                        new OracleCommand(

                        @"UPDATE INVOICE2025_2026

                  SET DELETED='N',
                      DELETEDON=NULL,
                      DELETEDBY=NULL

                  WHERE INNVOICENO=:id",

                        con);

                    cmd.Parameters.Add(
                        "id",
                        e.CommandArgument.ToString());

                    cmd.ExecuteNonQuery();
                }

                LoadData();
            }
        }
    }
}