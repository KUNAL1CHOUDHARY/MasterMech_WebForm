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
    public partial class ItemDetails : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["OracleDb"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];

                using (OracleConnection con = new OracleConnection(conStr))
                {
                    con.Open();

                    OracleCommand cmd = new OracleCommand(
                        "SELECT * FROM ITEMMASTER WHERE ITEMNO= :id", con);

                    cmd.Parameters.Add("id", id);

                    OracleDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        lblId.Text = dr["ItemNo"].ToString();
                        lblDesc.Text = dr["ItemDesc"].ToString();
                        lblType.Text = dr["ItemType"].ToString();
                        lblPrice.Text = dr["ItemPrice"].ToString();
                        lblQty.Text = dr["QtyHand"].ToString();
                        lblCGST.Text = dr["CGSTRate"].ToString();
                        lblSGST.Text = dr["SGSTRate"].ToString();
                        lblIGST.Text = dr["IGSTRate"].ToString();
                        lblRemarks.Text = dr["ItemRemarks"].ToString();
                    }
                }
            }
        }
    }
}