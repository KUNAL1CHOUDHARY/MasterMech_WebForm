using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.EnterpriseServices;

namespace MyWebForm
{
    public partial class CustomerDetails : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["OracleDb"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    string id = Request.QueryString["id"];
                    LoadCustomer(id);
                }
            }
        }

        void LoadCustomer(string id)
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {
                con.Open();

                OracleCommand cmd = new OracleCommand(
                    "SELECT * FROM CUSTOMER WHERE CUSTNO=:id", con);

                cmd.Parameters.Add("id", id);

                OracleDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblId.Text = dr["CUSTNO"].ToString();
                    lblName.Text = dr["CUSTFNAME"] + " " + dr["CUSTLNAME"];
                    lblMobile.Text = dr["CUSTMOBNO"].ToString();
                    lblEmail.Text = dr["CUSTEMAIL"].ToString();
                    lblCity.Text = dr["CUSTCITY"].ToString();
                    lblAddress.Text = dr["CUSTARADDR"].ToString();
                }
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("CustomerList.aspx");
        }
    }
}