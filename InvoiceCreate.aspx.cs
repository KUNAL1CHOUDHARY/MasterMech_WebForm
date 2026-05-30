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
    public partial class InvoiceCreate : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["OracleDb"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadItems();
                LoadCustomers();
                BindEmptyGrid();
                txtInvoiceDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        // ================= GRID INIT =================
        private void BindEmptyGrid()
        {
            DataTable dt = new DataTable();

            dt.Columns.Add("SNo");

            dt.Columns.Add("ItemNo");
            dt.Columns.Add("ItemDesc");

            dt.Columns.Add("ITEMTYPE");
            dt.Columns.Add("ITEMCATG");

            dt.Columns.Add("ITEMPRICE");

            dt.Columns.Add("UOM");

            dt.Columns.Add("Qty");
            dt.Columns.Add("TotalPrice");

            dt.Columns.Add("IGSTRATE");
            dt.Columns.Add("IGSTAMOUNT");

            dt.Columns.Add("DiscountAmount");

            dt.Columns.Add("NetPrice");

            dt.Columns.Add("TotalTax");

            dt.Columns.Add("TotalAmount");
            dt.Columns.Add("CGSTAMOUNT");
            dt.Columns.Add("SGSTAMOUNT");

            ViewState["items"] = dt;

            gvBill.DataSource = dt;
            gvBill.DataBind();
        }

        // ================= ADD LINE =================
        protected void btnAddLine_Click(object sender, EventArgs e)
        {
            DataTable dt = (DataTable)ViewState["items"];
            decimal ITEMPRICE =
                string.IsNullOrEmpty(txtPrice.Text)
                ? 0
                : Convert.ToDecimal(txtPrice.Text);

            decimal qty =
                string.IsNullOrEmpty(txtQty.Text)
                ? 0
                : Convert.ToDecimal(txtQty.Text);

            decimal igst =
                string.IsNullOrEmpty(txtIGST.Text)
                ? 0
                : Convert.ToDecimal(txtIGST.Text);

            decimal DiscountAmount =
                string.IsNullOrEmpty(txtDiscount.Text)
                ? 0
                : Convert.ToDecimal(txtDiscount.Text);

            decimal totalPrice = ITEMPRICE * qty;

            decimal cgst =
                txtCGST.Text == "" ? 0 : Convert.ToDecimal(txtCGST.Text);

            decimal sgst =
                txtSGST.Text == "" ? 0 : Convert.ToDecimal(txtSGST.Text);

            decimal igstAmt =
                totalPrice * igst / 100;

            decimal totalTax =
                totalPrice * cgst / 100 +
                totalPrice * sgst / 100 +
                igstAmt;

            decimal net =
                totalPrice - DiscountAmount;

            decimal totalAmount =
                net + totalTax;

            decimal cgstAmt =
                totalPrice * cgst / 100;

            decimal sgstAmt =
                totalPrice * sgst / 100;

            dt.Rows.Add(

                 dt.Rows.Count + 1,

                 txtItemNo.Text,

                 txtItemDesc.Text,

                 txtItemType.Text,

                 txtItemCatg.Text,

                 ITEMPRICE,

                 txtUOM.Text,

                 qty,

                 totalPrice,

                 igst,

                 igstAmt,

                 DiscountAmount,

                 net,

                 totalTax,

                 totalAmount,

                 cgstAmt,
                 sgstAmt
                );

            ViewState["items"] = dt;

            gvBill.DataSource = dt;
            gvBill.DataBind();

            CalculateBillTotals();

            ClearItemFields();
        }

        // ================= CALCULATION =================
        private void CalculateBillTotals()
        {
            decimal partsTotal = 0;
            decimal partsCGST = 0;
            decimal partsSGST = 0;
            decimal partsIGST = 0;

            decimal labourTotal = 0;
            decimal labourCGST = 0;
            decimal labourSGST = 0;
            decimal labourIGST = 0;

            decimal totalTax = 0;
            decimal grandTotal = 0;

            DataTable dt = (DataTable)ViewState["items"];

            if (dt == null || dt.Rows.Count == 0)
                return;

            foreach (DataRow row in dt.Rows)
            {
                string type = row["ITEMTYPE"].ToString().ToUpper();

                decimal netPrice =
                    row["NetPrice"] == DBNull.Value
                    ? 0
                    : Convert.ToDecimal(row["NetPrice"]);

                decimal igstAmt =
                    row["IGSTAMOUNT"] == DBNull.Value
                    ? 0
                    : Convert.ToDecimal(row["IGSTAMOUNT"]);

                decimal cgst =
                    row.Table.Columns.Contains("CGSTAMOUNT") &&
                    row["CGSTAMOUNT"] != DBNull.Value
                    ? Convert.ToDecimal(row["CGSTAMOUNT"])
                    : 0;

                decimal sgst =
                    row.Table.Columns.Contains("SGSTAMOUNT") &&
                    row["SGSTAMOUNT"] != DBNull.Value
                    ? Convert.ToDecimal(row["SGSTAMOUNT"])
                    : 0;

                if (type == "PARTS")
                {
                    partsTotal += netPrice;
                    partsIGST += igstAmt;
                    partsCGST += cgst;
                    partsSGST += sgst;
                }
                else if (type == "LABOUR")
                {
                    labourTotal += netPrice;
                    labourIGST += igstAmt;
                    labourCGST += cgst;
                    labourSGST += sgst;
                }
            }

            totalTax =
                partsIGST + partsCGST + partsSGST +
                labourIGST + labourCGST + labourSGST;

            grandTotal =
                partsTotal + labourTotal + totalTax;

            // PARTS
            txtPartsTotal.Text = partsTotal.ToString("0.00");
            txtPartsCGST.Text = partsCGST.ToString("0.00");
            txtPartsSGST.Text = partsSGST.ToString("0.00");
            txtPartsIGST.Text = partsIGST.ToString("0.00");

            // LABOUR
            txtLabourTotal.Text = labourTotal.ToString("0.00");
            txtLCGST.Text = labourCGST.ToString("0.00");
            txtLSGST.Text = labourSGST.ToString("0.00");
            txtLIGST.Text = labourIGST.ToString("0.00");

            // TOTALS
            txtTtlTax.Text = totalTax.ToString("0.00");
            txtGrandTotal.Text = grandTotal.ToString("0.00");
            txtInvoiceTotal.Text = grandTotal.ToString("0.00");

            txtTotalAmnt.Text =
                (partsTotal + labourTotal).ToString("0.00");
        }

        // ================= CLEAR ITEM =================
        private void ClearItemFields()
        {
            txtItemNo.Text = "";
            txtItemDesc.Text = "";
            txtPrice.Text = "";
            txtQty.Text = "";
            txtIGST.Text = "";
            txtDiscount.Text = "";
            txtUOM.Text = "";
        }

        protected void btnSearchCustomer_Click(object sender, EventArgs e)
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {

                string q = "SELECT * FROM CUSTOMER WHERE TO_CHAR(CUSTMOBNO) = :mob";

                OracleCommand cmd = new OracleCommand(q, con);

                cmd.Parameters.Add("mob", OracleDbType.Varchar2).Value = txtMobile.Text;

                con.Open();
                OracleDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtCustomerNo.Text = dr["CUSTNO"].ToString();
                    txtFirstName.Text = dr["CUSTFNAME"].ToString();
                    txtLastName.Text = dr["CUSTLNAME"].ToString();
                    txtEmail.Text = dr["CUSTEMAIL"].ToString();

                    txtStreet.Text = dr["CUSTSTADDR"].ToString();
                    txtCity.Text = dr["CUSTCITY"].ToString();
                    txtState.Text = dr["CUSTSTATE"].ToString();
                    txtCountry.Text = dr["CUSTCOUNTRY"].ToString();
                    txtPin.Text = dr["CUSTPINCODE"].ToString();

                    txtCreated.Text = dr["CREATED"].ToString();
                    txtCreatedBy.Text = dr["CREATEDBY"].ToString();
                    txtModified.Text = dr["MODIFIED"].ToString();
                    txtModifiedBy.Text = dr["MODIFIEDBY"].ToString();
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "showCustomerModal();", true);
            }
        }

        protected void btnSearchItem_Click(object sender, EventArgs e)
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {
                string q = "SELECT * FROM ITEMMASTER WHERE ITEMNO = :id";

                OracleCommand cmd = new OracleCommand(q, con);

                // 👇 NUMBER conversion (important)
                cmd.Parameters.Add("id", OracleDbType.Int32).Value =
                    string.IsNullOrEmpty(txtItemNo.Text) ? 0 : Convert.ToInt32(txtItemNo.Text);

                con.Open();
                OracleDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtItemDesc.Text = dr["ITEMDESC"].ToString();
                    txtPrice.Text = dr["ITEMPRICE"].ToString();
                    txtUOM.Text = dr["ITEMUOM"].ToString();
                    txtItemType.Text = dr["ITEMTYPE"].ToString();
                    txtItemCatg.Text = dr["ITEMCATG"].ToString();

                    decimal gstRate = dr["IGSTRATE"] == DBNull.Value
                        ? 0
                        : Convert.ToDecimal(dr["IGSTRATE"]);

                    // SAME STATE GST
                    txtCGST.Text = (gstRate / 2).ToString("0.##");
                    txtSGST.Text = (gstRate / 2).ToString("0.##");

                    // IGST ZERO
                    txtIGST.Text = "0";
                }


                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "showItemModal();", true);
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            int invoiceId = 0;

            using (OracleConnection con = new OracleConnection(conStr))
            {
                con.Open();

                // ================= INSERT INVOICE =================
                string q = @"
         INSERT INTO Invoice2025_2026
         (
          InvoiceSNo,
          CustFName,CustLName,CustMobNo,CustEmail,
          CustStAddr,CustCity,CustState,CustCountry,CustPinCode,
          VehicleRegNo,VehicleModel,ChassisNo,EngineNo,Mileage,
          InvoiceDate,TotalAmount,
          TotalTax,
          GrandTotal,
          InvoiceRemarks,
          PartsTotal,
          LabourTotal,
          PartsCGSTTotal,
          LabourCGSTTotal,
          PartsSGSTTotal,
          LabourSGSTTotal,
          PartsIGSTTotal,
          LabourIGSTTotal,
          TotalCGST,
          TotalSGST,
          TotalIGST,
          DiscountAmount,
          INNVOICENO,
          InvoiceTotal
         )
         VALUES
         (
          INVOICE_SEQ.NEXTVAL,
          :fname,:lname,:mob,:email,
          :addr,:city,:state,:country,:pin,
          :veh,:model,:chassis,:engine,:mile,
          TO_DATE(:invdate,'YYYY-MM-DD'),
          :total,
          :tax,
          :grand,
          :remark,
          :partstotal,
          :labourtotal,
          :pcgst,
          :lcgst,
          :psgst,
          :lsgst,
          :pigst,
          :ligst,
          :totalcgst,
          :totalsgst,
          :totaligst,
          :discountamount,
          :invno,
          :invoicetotal
         )";

                OracleCommand cmd = new OracleCommand(q, con);
                cmd.BindByName = true;

                cmd.Parameters.Add("fname", OracleDbType.Varchar2).Value = txtFirstName.Text;
                cmd.Parameters.Add("lname", OracleDbType.Varchar2).Value = txtLastName.Text;
                cmd.Parameters.Add("mob", OracleDbType.Varchar2).Value = txtMobile.Text;
                cmd.Parameters.Add("email", OracleDbType.Varchar2).Value = txtEmail.Text;

                cmd.Parameters.Add("addr", OracleDbType.Varchar2).Value = txtStreet.Text;
                cmd.Parameters.Add("city", OracleDbType.Varchar2).Value = txtCity.Text;
                cmd.Parameters.Add("state", OracleDbType.Varchar2).Value = txtState.Text;
                cmd.Parameters.Add("country", OracleDbType.Varchar2).Value = txtCountry.Text;
                cmd.Parameters.Add("pin", OracleDbType.Varchar2).Value = txtPin.Text;

                cmd.Parameters.Add("veh", OracleDbType.Varchar2).Value = txtRegNo.Text;
                cmd.Parameters.Add("model", OracleDbType.Varchar2).Value = txtModel.Text;
                cmd.Parameters.Add("chassis", OracleDbType.Varchar2).Value = txtChassis.Text;
                cmd.Parameters.Add("engine", OracleDbType.Varchar2).Value = txtEngine.Text;
                cmd.Parameters.Add("mile", OracleDbType.Varchar2).Value = txtMileage.Text;

                cmd.Parameters.Add("invdate", OracleDbType.Varchar2).Value = txtInvoiceDate.Text;

                cmd.Parameters.Add("total", OracleDbType.Decimal).Value = Convert.ToDecimal(txtTotalAmnt.Text == "" ? "0" : txtTotalAmnt.Text);
                cmd.Parameters.Add("tax", OracleDbType.Decimal).Value = Convert.ToDecimal(txtTtlTax.Text == "" ? "0" : txtTtlTax.Text);
                cmd.Parameters.Add("grand", OracleDbType.Decimal).Value = Convert.ToDecimal(txtGrandTotal.Text == "" ? "0" : txtGrandTotal.Text);
                cmd.Parameters.Add("remark", OracleDbType.Varchar2).Value = txtInvRemarks.Text;
                cmd.Parameters.Add("partstotal", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(txtPartsTotal.Text == "" ? "0" : txtPartsTotal.Text);

                cmd.Parameters.Add("labourtotal", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(txtLabourTotal.Text == "" ? "0" : txtLabourTotal.Text);

                cmd.Parameters.Add("pcgst", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(txtPartsCGST.Text == "" ? "0" : txtPartsCGST.Text);

                cmd.Parameters.Add("lcgst", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(txtLCGST.Text == "" ? "0" : txtLCGST.Text);

                cmd.Parameters.Add("psgst", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(txtPartsSGST.Text == "" ? "0" : txtPartsSGST.Text);

                cmd.Parameters.Add("lsgst", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(txtLSGST.Text == "" ? "0" : txtLSGST.Text);

                cmd.Parameters.Add("pigst", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(txtPartsIGST.Text == "" ? "0" : txtPartsIGST.Text);

                cmd.Parameters.Add("ligst", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(txtLIGST.Text == "" ? "0" : txtLIGST.Text);

                cmd.Parameters.Add("totalcgst", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(
                        (
                            (txtPartsCGST.Text == "" ? "0" : txtPartsCGST.Text)
                        )) +
                    Convert.ToDecimal(
                        (
                            (txtLCGST.Text == "" ? "0" : txtLCGST.Text)
                        ));

                cmd.Parameters.Add("totaligst", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(
                        (txtPartsIGST.Text == "" ? "0" : txtPartsIGST.Text)
                    ) +
                    Convert.ToDecimal(
                        (txtLIGST.Text == "" ? "0" : txtLIGST.Text)
                    );

                cmd.Parameters.Add("totalsgst", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(
                        (
                            (txtPartsSGST.Text == "" ? "0" : txtPartsSGST.Text)
                        )) +
                    Convert.ToDecimal(
                        (
                            (txtLSGST.Text == "" ? "0" : txtLSGST.Text)
                        ));

                cmd.Parameters.Add("discountamount", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(txtBillDiscount.Text == "" ? "0" : txtBillDiscount.Text);

                cmd.Parameters.Add("invno", OracleDbType.Varchar2).Value =
                    "MM/INV/2025-26/" + DateTime.Now.Ticks.ToString().Substring(10);

                cmd.Parameters.Add("invoicetotal", OracleDbType.Decimal).Value =
                    Convert.ToDecimal(txtInvoiceTotal.Text == "" ? "0" : txtInvoiceTotal.Text);

                cmd.ExecuteNonQuery();

                OracleCommand getIdCmd = new OracleCommand(
                    "SELECT MAX(InvoiceSNo) FROM Invoice2025_2026",
                    con
                );

                invoiceId = Convert.ToInt32(getIdCmd.ExecuteScalar());

                if (ViewState["items"] == null)
                {
                    Response.Write("<script>alert('No items added');</script>");
                    return;
                }

                // ================= SAVE ITEMS =================
                DataTable dt = (DataTable)ViewState["items"];

                foreach (DataRow row in dt.Rows)
                {
                    if (row["ItemNo"].ToString() == "") continue;

                    string q2 = @"
             INSERT INTO InvoiceItem2025_2026
             (
             InvoiceSNo,
             ItemNo,
             ItemDesc,
             ItemPrice,
             Qty,
             IGSTAMOUNT,
             CGSTAMOUNT,
             SGSTAMOUNT,
             DiscountAmount,
             TotalAmount,
             ItemType,
             ItemCatg
             )
             VALUES
             (
             :id,
             :no,
             :itemdesc,
             :price,
             :qty,
             :igst,
             :cgst,
             :sgst,
             :discountamount,
             :total,
             :type,
             :catg
             )";

                    OracleCommand cmd2 = new OracleCommand(q2, con);


                    cmd2.Parameters.Add("id", OracleDbType.Int32).Value = invoiceId;

                    cmd2.Parameters.Add("no", OracleDbType.Varchar2).Value =
                        row["ItemNo"].ToString();

                    cmd2.Parameters.Add("itemdesc", OracleDbType.Varchar2).Value =
                        row["ItemDesc"].ToString();

                    cmd2.Parameters.Add("price", OracleDbType.Decimal).Value =
                        Convert.ToDecimal(row["ITEMPRICE"]);

                    cmd2.Parameters.Add("qty", OracleDbType.Decimal).Value =
                        Convert.ToDecimal(row["Qty"]);

                    cmd2.Parameters.Add("igst", OracleDbType.Decimal).Value =
                        Convert.ToDecimal(row["IGSTAMOUNT"]);

                    cmd2.Parameters.Add("cgst", OracleDbType.Decimal).Value =
                        Convert.ToDecimal(row["CGSTAMOUNT"]);

                    cmd2.Parameters.Add("sgst", OracleDbType.Decimal).Value =
                        Convert.ToDecimal(row["SGSTAMOUNT"]);

                    cmd2.Parameters.Add("discountamount", OracleDbType.Decimal).Value =
                        Convert.ToDecimal(row["DiscountAmount"]);

                    cmd2.Parameters.Add("total", OracleDbType.Decimal).Value =
                        Convert.ToDecimal(row["TotalAmount"]);

                    cmd2.Parameters.Add("type", OracleDbType.Varchar2).Value =
                        row["ITEMTYPE"].ToString();

                    cmd2.Parameters.Add("catg", OracleDbType.Varchar2).Value =
                        row["ITEMCATG"].ToString();

                    cmd2.ExecuteNonQuery();
                }
            }

            lblMsg.Visible = true;
            lblMsg.Text = "✅ Invoice Saved Successfully!";
            lblMsg.CssClass = "success-message";
        }

        void LoadCustomers(string search = "")
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {
                string q = @"
             SELECT
             CUSTNO,CUSTFNAME,CUSTLNAME,CUSTMOBNO,CUSTEMAIL,
             CUSTSTS,CUSTTYPE,CUSTARADDR,CUSTCITY,CUSTSTATE,
             CUSTCOUNTRY,CUSTPINCODE,CUSTSTADDR,CUSTREMARKS,
             CREATED,CREATEDBY,MODIFIED,MODIFIEDBY
             FROM CUSTOMER
             WHERE CUSTFNAME LIKE :s
             OR TO_CHAR(CUSTMOBNO) LIKE :s";

                OracleCommand cmd = new OracleCommand(q, con);
                cmd.Parameters.Add("s", "%" + search + "%");

                con.Open();

                gvCustomerPopup.DataSource = cmd.ExecuteReader();
                gvCustomerPopup.DataBind();
            }
        }

        protected void txtSearchCust_TextChanged(object sender, EventArgs e)
        {
            LoadCustomers(txtSearchCust.Text);
        }

        protected void gvCustomerPopup_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Select")
            {
                int index = Convert.ToInt32(e.CommandArgument);

                var data = gvCustomerPopup.DataKeys[index];

                txtCustomerNo.Text = data["CUSTNO"].ToString();
                txtFirstName.Text = data["CUSTFNAME"].ToString();
                txtLastName.Text = data["CUSTLNAME"].ToString();
                txtMobile.Text = data["CUSTMOBNO"].ToString();
                txtEmail.Text = data["CUSTEMAIL"].ToString();
                txtCustStatus.Text = data["CUSTSTS"].ToString();
                txtCustType.Text = data["CUSTTYPE"].ToString();
                txtCustAraddr.Text = data["CUSTARADDR"].ToString();
                txtCity.Text = data["CUSTCITY"].ToString();
                txtState.Text = data["CUSTSTATE"].ToString();
                txtCountry.Text = data["CUSTCOUNTRY"].ToString();
                txtPin.Text = data["CUSTPINCODE"].ToString();
                txtStreet.Text = data["CUSTSTADDR"].ToString();
                txtCustRemarks.Text = data["CUSTREMARKS"].ToString();

                txtCreated.Text = data["CREATED"].ToString();
                txtCreatedBy.Text = data["CREATEDBY"].ToString();
                txtModified.Text = data["MODIFIED"].ToString();
                txtModifiedBy.Text = data["MODIFIEDBY"].ToString();
            }
        }

        void LoadItems(string search = "")
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {
                string q = @"SELECT
                 ITEMNO,
                 ITEMDESC,
                 ITEMTYPE,
                 ITEMCATG,
                 ITEMPRICE,
                 ITEMUOM,
                 CGSTRATE,
                 SGSTRATE,
                 IGSTRATE
                 FROM ITEMMASTER
                 WHERE ITEMDESC LIKE :s";

                OracleCommand cmd = new OracleCommand(q, con);
                cmd.Parameters.Add("s", "%" + search + "%");

                con.Open();

                gvItemPopup.DataSource = cmd.ExecuteReader();
                gvItemPopup.DataBind();
            }
        }

        protected void txtSearchItem_TextChanged(object sender, EventArgs e)
        {
            LoadItems(txtSearchItem.Text);
        }

        protected void gvItemPopup_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Select")
            {
                int index = Convert.ToInt32(e.CommandArgument);

                GridViewRow row = gvItemPopup.Rows[index];

                txtItemNo.Text = row.Cells[0].Text;

                txtItemDesc.Text = row.Cells[1].Text;

                txtItemType.Text = row.Cells[2].Text;

                txtItemCatg.Text = row.Cells[3].Text;

                txtPrice.Text = row.Cells[4].Text;

                txtUOM.Text = row.Cells[5].Text;

                txtCGST.Text =
                    row.Cells[6].Text == "&nbsp;" ? "0" : row.Cells[6].Text;

                txtSGST.Text =
                    row.Cells[7].Text == "&nbsp;" ? "0" : row.Cells[7].Text;

                txtIGST.Text =
                    row.Cells[8].Text == "&nbsp;" ? "0" : row.Cells[8].Text;

                ScriptManager.RegisterStartupScript(
                    this,
                    this.GetType(),
                    "Pop",
                    "$('#itemModal').modal('hide');",
                    true
                );
            }
        }
    }
}