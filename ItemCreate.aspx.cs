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
    public partial class ItemCreate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string conStr = ConfigurationManager.ConnectionStrings["OracleDb"].ConnectionString;

            using (OracleConnection con = new OracleConnection(conStr))
            {
                con.Open();

                string query = @"INSERT INTO ITEMMASTER
        (ITEMNO, ITEMDESC, ITEMTYPE, ITEMCATG, ITEMPRICE, ITEMUOM, QTYHAND,
         CGSTRATE, SGSTRATE, IGSTRATE, ITEMREMARKS,
         CREATED, CREATEDBY, DELETED)

        VALUES
        (:no, :desc, :type, :cat, :price, :uom, :qty,
         :cgst, :sgst, :igst, :remarks,
         SYSDATE, 'Admin', 'N')";

                OracleCommand cmd = new OracleCommand(query, con);

                cmd.Parameters.Add("no", txtItemNo.Text);
                cmd.Parameters.Add("desc", txtDesc.Text);
                cmd.Parameters.Add("type", ddlType.SelectedValue);
                cmd.Parameters.Add("cat", ddlCat.SelectedValue);
                cmd.Parameters.Add("price", txtPrice.Text);
                cmd.Parameters.Add("uom", txtUOM.Text);
                cmd.Parameters.Add("qty", txtQty.Text);
                cmd.Parameters.Add("cgst", txtCGST.Text);
                cmd.Parameters.Add("sgst", txtSGST.Text);
                cmd.Parameters.Add("igst", txtIGST.Text);
                cmd.Parameters.Add("remarks", txtRemarks.Text);

                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "✅ Item Saved Successfully";

            // Optional: Clear form
            ClearForm();
        }

        void ClearForm()
        {
            txtItemNo.Text = "";
            txtDesc.Text = "";
            ddlType.Text = "";
            ddlCat.Text = "";
            txtPrice.Text = "";
            txtUOM.Text = "";
            txtQty.Text = "";
            txtCGST.Text = "";
            txtSGST.Text = "";
            txtIGST.Text = "";
            txtRemarks.Text = "";
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("ItemList.aspx");
        }
    }
}