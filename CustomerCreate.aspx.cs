using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Net.NetworkInformation;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebForm
{
    public partial class CustomerCreate : System.Web.UI.Page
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

                string query = @"INSERT INTO CUSTOMER 
                (CUSTNO, CUSTFNAME, CUSTLNAME, CUSTMOBNO, CUSTEMAIL, 
                CUSTGSTNO, CUSTSTS, CUSTTYPE, 
                CUSTARADDR, CUSTCITY, CUSTSTATE, CUSTPINCODE, CUSTCOUNTRY, CUSTREMARKS)
                VALUES
                (:cno, :fn, :ln, :mob, :em, 
                :gst, :sts, :type, 
                :addr, :city, :state, :pin, :country, :remarks)";

                OracleCommand cmd = new OracleCommand(query, con);

                cmd.Parameters.Add(":cno", txtCustNo.Text);
                cmd.Parameters.Add(":fn", txtFirstName.Text);
                cmd.Parameters.Add(":ln", txtLastName.Text);
                cmd.Parameters.Add(":mob", txtMobNo.Text);
                cmd.Parameters.Add(":em", txtEmail.Text);

                cmd.Parameters.Add(":gst", txtGST.Text); // ✅ manual
                cmd.Parameters.Add(":sts", ddlStatus.SelectedValue);
                cmd.Parameters.Add(":type", ddlType.SelectedValue);

                cmd.Parameters.Add(":addr", txtAddress.Text);
                cmd.Parameters.Add(":city", txtCity.Text);
                cmd.Parameters.Add(":state", txtState.Text);
                cmd.Parameters.Add(":pin", txtPin.Text);
                cmd.Parameters.Add(":country", txtCountry.Text);   // manual
                cmd.Parameters.Add(":remarks", txtRemarks.Text);   // manual

                cmd.ExecuteNonQuery();

                lblMsg.Text = "Customer Saved Successfully ✅";
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("CustomerList.aspx");
        }
    }
}