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
    public partial class InvoiceDetails : System.Web.UI.Page
    {
        string conStr =
                    ConfigurationManager
                    .ConnectionStrings["OracleDb"]
                    .ConnectionString;

        protected void Page_Load(object sender,
            EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    LoadInvoice(
                        Request.QueryString["id"]);
                }
            }
        }

        void LoadInvoice(string id)
        {
            using (OracleConnection con =
                new OracleConnection(conStr))
            {
                con.Open();

                string query = @"

                SELECT
                    I.*,
                    C.CUSTFNAME,
                    C.CUSTLNAME,
                    C.CUSTEMAIL,
                    C.CUSTSTATE

                FROM INVOICE2025_2026 1

                INNER JOIN CUSTOMER C
                ON I.CUSTNO = C.CUSTNO

                WHERE I.INNVOICENO=:id";

                OracleCommand cmd =
                    new OracleCommand(query, con);

                cmd.Parameters.Add("id", id);

                OracleDataReader dr =
                    cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblInvNo.Text =
                        dr["INNVOICENO"].ToString();

                    lblDate.Text =
                        dr["INVOICEDATE"].ToString();

                    lblName.Text =
                        dr["CUSTFNAME"].ToString();

                    lblEmail.Text =
                        dr["CUSTEMAIL"].ToString();

                    lblState.Text =
                        dr["CUSTSTATE"].ToString();

                    lblCustLName.Text =
                        dr["CUSTLNAME"].ToString();
                }
            }
        }
    }
}