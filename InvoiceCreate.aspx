<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="InvoiceCreate.aspx.cs"
    Inherits="MyWebForm.InvoiceCreate"
    MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body {
        background: #f2f2f2;
    }

    .invoice-card {
        width: 95%;
        max-width: 1400px;
        margin: 30px auto;
        background: #fff;
        border-radius: 15px;
        box-shadow: 0 4px 18px rgba(0,0,0,0.18);
        overflow: hidden;
    }

    .invoice-header {
        background: linear-gradient(90deg, #1e88e5, #42a5f5);
        color: white;
        padding: 16px;
        text-align: center;
        font-size: 25px;
        font-weight: 600;
    }

    .invoice-body {
        padding: 25px;
    }

    .box {
        border: 1px solid #e0e0e0;
        background: #fff;
        padding: 20px;
        border-radius: 10px;
        margin-top: 15px;
    }

    label {
        font-size: 14px;
        font-weight: 600;
        margin-top: 10px;
    }

    .form-control {
        height: 42px;
        font-size: 14px;
        border-radius: 6px;
    }

    textarea.form-control {
        height: 85px;
    }

    .btn {
        border-radius: 6px;
        padding: 9px 18px;
    }

    .nav-tabs .nav-link {
        font-weight: 600;
        font-size: 15px;
    }

    .table {
        margin-top: 20px;
    }

    .search-btn {
        height: 42px;
    }
</style>

<div class="invoice-card">

    <div class="invoice-header">
        🧾 Create New Invoice
    </div>

    <div class="invoice-body">

        <!-- TABS -->
        <ul class="nav nav-tabs">
            <li class="nav-item">
                <a class="nav-link active" data-bs-toggle="tab" href="#main">Main</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" data-bs-toggle="tab" href="#vehicle">Vehicle</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" data-bs-toggle="tab" href="#bill">Bill</a>
            </li>
        </ul>

        <div class="tab-content mt-2">

            <!-- ================= MAIN ================= -->
            <div id="main" class="tab-pane fade show active">
                <div class="box">

                    <div class="row">

                        <div class="col-md-6">

                            <label>Mobile No</label>
                            <div class="input-group">
                                <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" />
                                <asp:Button ID="btnSearchCustomer" runat="server"
                                    Text="🔍"
                                    CssClass="btn btn-success search-btn"
                                    OnClick="btnSearchCustomer_Click" />
                            </div>

                            <label>First Name</label>
                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" />

                            <label>Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" />

                            <label>Customer Type</label>
                            <asp:TextBox ID="txtCustType" runat="server" CssClass="form-control" />

                            <label>Street</label>
                            <asp:TextBox ID="txtStreet" runat="server" CssClass="form-control" />

                            <label>State</label>
                            <asp:TextBox ID="txtState" runat="server" CssClass="form-control" />

                            <label>Country</label>
                            <asp:TextBox ID="txtCountry" runat="server" CssClass="form-control" />

                            <label>Customer Remarks</label>
                            <asp:TextBox ID="txtCustRemarks" runat="server"
                                CssClass="form-control"
                                TextMode="MultiLine" />

                            <label>Invoice Remarks</label>
                            <asp:TextBox ID="txtInvRemarks" runat="server"
                                CssClass="form-control"
                                TextMode="MultiLine" />

                            <label>Created</label>
                            <asp:TextBox ID="txtCreated" runat="server" CssClass="form-control" />

                            <label>Created By</label>
                            <asp:TextBox ID="txtCreatedBy" runat="server" CssClass="form-control" />

                        </div>

                        <div class="col-md-6">

                            <label>Customer No</label>
                            <asp:TextBox ID="txtCustomerNo" runat="server" CssClass="form-control" />

                            <label>Last Name</label>
                            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" />

                            <label>Customer Status</label>
                            <asp:TextBox ID="txtCustStatus" runat="server" CssClass="form-control" />

                            <label>Area</label>
                            <asp:TextBox ID="txtCustAraddr" runat="server" CssClass="form-control" />

                            <label>City</label>
                            <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" />

                            <label>Pin</label>
                            <asp:TextBox ID="txtPin" runat="server" CssClass="form-control" />

                            <label>Last Visit</label>
                            <asp:TextBox ID="txtLastVisit" runat="server" CssClass="form-control" />

                            <label>Invoice No</label>
                            <asp:TextBox ID="txtInvoiceNo" runat="server" CssClass="form-control" />

                            <label>Invoice Date</label>
                            <asp:TextBox ID="txtInvoiceDate" runat="server" CssClass="form-control" />

                            <label>Modified</label>
                            <asp:TextBox ID="txtModified" runat="server" CssClass="form-control" />

                            <label>Modified By</label>
                            <asp:TextBox ID="txtModifiedBy" runat="server" CssClass="form-control" />

                        </div>

                    </div>

                </div>
            </div>

            <!-- ================= VEHICLE ================= -->
            <div id="vehicle" class="tab-pane fade">
                <div class="box">

                    <div class="row">

                        <div class="col-md-6">

                            <label>Vehicle Reg No</label>
                            <asp:TextBox ID="txtRegNo" runat="server" CssClass="form-control" />

                            <label>Chassis</label>
                            <asp:TextBox ID="txtChassis" runat="server" CssClass="form-control" />

                            <label>Mileage</label>
                            <asp:TextBox ID="txtMileage" runat="server" CssClass="form-control" />

                            <label>Service Name</label>
                            <asp:TextBox ID="txtServiceName" runat="server" CssClass="form-control" />

                        </div>

                        <div class="col-md-6">

                            <label>Model</label>
                            <asp:TextBox ID="txtModel" runat="server" CssClass="form-control" />

                            <label>Engine</label>
                            <asp:TextBox ID="txtEngine" runat="server" CssClass="form-control" />

                            <label>Service Type</label>
                            <asp:TextBox ID="txtServiceType" runat="server" CssClass="form-control" />

                            <label>Service Mobile</label>
                            <asp:TextBox ID="txtServiceMobile" runat="server" CssClass="form-control" />

                        </div>

                    </div>

                </div>
            </div>

            <!-- ================= BILL ================= -->
            <div id="bill" class="tab-pane fade">
                <div class="box">

                    <div class="row">

                        <div class="col-md-6">

                            <label>Parts Total</label>
                            <asp:TextBox ID="txtPartsTotal" runat="server" CssClass="form-control" />

                            <label>Parts CGST</label>
                            <asp:TextBox ID="txtPartsCGST" runat="server" CssClass="form-control" />

                            <label>Parts SGST</label>
                            <asp:TextBox ID="txtPartsSGST" runat="server" CssClass="form-control" />

                            <label>Parts IGST</label>
                            <asp:TextBox ID="txtPartsIGST" runat="server" CssClass="form-control" />

                            <label>Total Amount</label>
                            <asp:TextBox ID="txtTotalAmnt" runat="server" CssClass="form-control" />

                            <label>Discount</label>
                            <asp:TextBox ID="txtBillDiscount" runat="server" CssClass="form-control" />

                        </div>

                        <div class="col-md-6">

                            <label>Labour Total</label>
                            <asp:TextBox ID="txtLabourTotal" runat="server" CssClass="form-control" />

                            <label>Labour CGST</label>
                            <asp:TextBox ID="txtLCGST" runat="server" CssClass="form-control" />

                            <label>Labour SGST</label>
                            <asp:TextBox ID="txtLSGST" runat="server" CssClass="form-control" />

                            <label>Labour IGST</label>
                            <asp:TextBox ID="txtLIGST" runat="server" CssClass="form-control" />

                            <label>Total Tax</label>
                            <asp:TextBox ID="txtTtlTax" runat="server" CssClass="form-control" />

                            <label>Grand Total</label>
                            <asp:TextBox ID="txtGrandTotal" runat="server" CssClass="form-control" />

                            <label>Invoice Total</label>
                            <asp:TextBox ID="txtInvoiceTotal" runat="server" CssClass="form-control" />

                        </div>

                    </div>

                </div>
            </div>

        </div>

        <!-- ================= ITEM LINE SECTION ================= -->
        <div class="box mt-3">

            <div class="row">

                <div class="col-md-3">
                    <label>Item No</label>
                    <div class="input-group">
                        <asp:TextBox ID="txtItemNo" runat="server" CssClass="form-control" />
                        <asp:Button ID="btnSearchItem" runat="server"
                            Text="🔍"
                            CssClass="btn btn-success search-btn"
                            OnClick="btnSearchItem_Click" />
                    </div>
                </div>

                <div class="col-md-3">
                    <label>Item Desc</label>
                    <asp:TextBox ID="txtItemDesc" runat="server" CssClass="form-control" />
                </div>

                <asp:TextBox ID="txtItemType" runat="server" Visible="false"></asp:TextBox>
                <asp:TextBox ID="txtItemCatg" runat="server" Visible="false"></asp:TextBox>

                <div class="col-md-3">
                    <label>Item Price</label>
                    <asp:TextBox ID="txtPrice" runat="server"
                        CssClass="form-control"
                        onkeyup="calculateBill()" />
                </div>

                <div class="col-md-3">
                    <label>Item UOM</label>
                    <asp:TextBox ID="txtUOM" runat="server" CssClass="form-control" />
                </div>

                <div class="col-md-3">
                    <label>Qty</label>
                    <asp:TextBox ID="txtQty" runat="server"
                        CssClass="form-control"
                        onkeyup="calculateBill()" />
                </div>

                <div class="col-md-3">
                    <label>Gross Amount</label>
                    <asp:TextBox ID="txtGross" runat="server" CssClass="form-control" />
                </div>

                <div class="col-md-3">
                    <label>CGST %</label>
                    <asp:TextBox ID="txtCGST" runat="server"
                        CssClass="form-control"
                        onkeyup="calculateBill()" />
                </div>

                <div class="col-md-3">
                    <label>SGST %</label>
                    <asp:TextBox ID="txtSGST" runat="server"
                        CssClass="form-control"
                        onkeyup="calculateBill()" />
                </div>

                <div class="col-md-3">
                    <label>IGST %</label>
                    <asp:TextBox ID="txtIGST" runat="server"
                        CssClass="form-control"
                        onkeyup="calculateBill()" />
                </div>

                <div class="col-md-3">
                    <label>Discount</label>
                    <asp:TextBox ID="txtDiscount" runat="server"
                        CssClass="form-control"
                        onkeyup="calculateBill()" />
                </div>

                <div class="col-md-3">
                    <label>Net</label>
                    <asp:TextBox ID="txtNet" runat="server" CssClass="form-control" />
                </div>

                <div class="col-md-3">
                    <label>Total Tax</label>
                    <asp:TextBox ID="txtTotalTax" runat="server" CssClass="form-control" />
                </div>

                <div class="col-md-3">
                    <label>Total Amount</label>
                    <asp:TextBox ID="txtTotalAmount" runat="server" CssClass="form-control" />
                </div>

                <div class="col-md-3 mt-4">
                    <asp:Button ID="btnAddLine" runat="server"
                        Text="➕ Add Line"
                        CssClass="btn btn-success w-100"
                        OnClick="btnAddLine_Click" />
                </div>

            </div>

            <asp:GridView ID="gvBill" runat="server"
                CssClass="table table-bordered table-striped"
                AutoGenerateColumns="false">

                <Columns>
                    <asp:BoundField DataField="SNo" HeaderText="S.No" />
                    <asp:BoundField DataField="ItemNo" HeaderText="Item No" />
                    <asp:BoundField DataField="ItemDesc" HeaderText="Item Desc" />
                    <asp:BoundField DataField="ITEMTYPE" HeaderText="Type" />
                    <asp:BoundField DataField="ITEMCATG" HeaderText="Catg" />
                    <asp:BoundField DataField="ITEMPRICE" HeaderText="Item Price" />
                    <asp:BoundField DataField="UOM" HeaderText="UOM" />
                    <asp:BoundField DataField="Qty" HeaderText="Qty" />
                    <asp:BoundField DataField="IGSTRATE" HeaderText="IGST Rate" />
                    <asp:BoundField DataField="IGSTAMOUNT" HeaderText="IGST Amt" />
                    <asp:BoundField DataField="TotalPrice" HeaderText="Total Price" />
                    <asp:BoundField DataField="DiscountAmount" HeaderText="Discount Amount" />
                    <asp:BoundField DataField="NetPrice" HeaderText="Net Price" />
                    <asp:BoundField DataField="TotalTax" HeaderText="Total Tax" />
                    <asp:BoundField DataField="TotalAmount" HeaderText="Total Amount" />
                </Columns>

            </asp:GridView>

            <div class="text-center mt-4">

                <asp:Button ID="Button2" runat="server"
                    Text="💾 Save Invoice"
                    CssClass="btn btn-success me-2"
                    OnClick="Button2_Click" />

                <asp:Button ID="Button3" runat="server"
                    Text="✔ Finalize"
                    CssClass="btn btn-warning me-2" />

                <asp:Button ID="Button4" runat="server"
                    Text="🖨 Print"
                    CssClass="btn btn-primary" />

            </div>

            <asp:Label ID="lblMsg" runat="server" Visible="false"></asp:Label>

        </div>

    </div>
</div>

<!-- CUSTOMER MODAL -->
<div class="modal fade" id="customerModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">

            <div class="modal-header">
                <h5>Customer</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">

                <asp:TextBox ID="txtSearchCust" runat="server" CssClass="form-control"
                    placeholder="Search customer..." AutoPostBack="true"
                    OnTextChanged="txtSearchCust_TextChanged" />

                <br />

                <asp:GridView ID="gvCustomerPopup" runat="server" AutoGenerateColumns="false"
                    CssClass="table table-bordered table-striped"
                    DataKeyNames="CUSTNO,CUSTFNAME,CUSTLNAME,CUSTMOBNO,CUSTEMAIL,
                                  CUSTSTS,CUSTTYPE,CUSTARADDR,CUSTCITY,CUSTSTATE,
                                  CUSTCOUNTRY,CUSTPINCODE,CUSTSTADDR,CUSTREMARKS,
                                  CREATED,CREATEDBY,MODIFIED,MODIFIEDBY"
                    OnRowCommand="gvCustomerPopup_RowCommand">

                    <Columns>
                        <asp:BoundField DataField="CUSTNO" HeaderText="Cust No" />
                        <asp:BoundField DataField="CUSTFNAME" HeaderText="Name" />
                        <asp:BoundField DataField="CUSTLNAME" HeaderText="Last Name" />
                        <asp:BoundField DataField="CUSTMOBNO" HeaderText="Mobile" />
                        <asp:BoundField DataField="CUSTEMAIL" HeaderText="Email" />
                        <asp:BoundField DataField="CUSTCITY" HeaderText="City" />

                        <asp:ButtonField ButtonType="Button"
                            Text="Select"
                            CommandName="Select"
                            ControlStyle-CssClass="btn btn-success" />
                    </Columns>

                </asp:GridView>

            </div>

        </div>
    </div>
</div>

<script>
    function showCustomerModal() {
        var myModal = new bootstrap.Modal(document.getElementById('customerModal'));
        myModal.show();
    }
</script>

<script>
    function calculateBill() {

        var price =
            parseFloat(document.getElementById('<%= txtPrice.ClientID %>').value) || 0;

        var qty =
            parseFloat(document.getElementById('<%= txtQty.ClientID %>').value) || 0;

        var cgst =
            parseFloat(document.getElementById('<%= txtCGST.ClientID %>').value) || 0;

        var sgst =
            parseFloat(document.getElementById('<%= txtSGST.ClientID %>').value) || 0;

        var igst =
            parseFloat(document.getElementById('<%= txtIGST.ClientID %>').value) || 0;

        var discount =
            parseFloat(document.getElementById('<%= txtDiscount.ClientID %>').value) || 0;

        var gross = price * qty;

        var cgstAmt = gross * cgst / 100;
        var sgstAmt = gross * sgst / 100;
        var igstAmt = gross * igst / 100;

        var totalTax = cgstAmt + sgstAmt + igstAmt;

        var net = gross - discount;

        var totalAmount = net + totalTax;

        document.getElementById('<%= txtGross.ClientID %>').value =
            gross.toFixed(2);

        document.getElementById('<%= txtNet.ClientID %>').value =
            net.toFixed(2);

        document.getElementById('<%= txtTotalTax.ClientID %>').value =
            totalTax.toFixed(2);

        document.getElementById('<%= txtTotalAmount.ClientID %>').value =
            totalAmount.toFixed(2);
    }
</script>

<!-- ITEM MODAL -->
<div class="modal fade" id="itemModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">

            <div class="modal-header">
                <h5>Item Search</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">

                <asp:TextBox ID="txtSearchItem" runat="server"
                    CssClass="form-control"
                    placeholder="Search item..."
                    AutoPostBack="true"
                    OnTextChanged="txtSearchItem_TextChanged" />

                <br />

                <asp:GridView ID="gvItemPopup" runat="server"
                    CssClass="table table-bordered table-striped"
                    AutoGenerateColumns="false"
                    OnRowCommand="gvItemPopup_RowCommand">

                    <Columns>
                        <asp:BoundField DataField="ItemNo" HeaderText="Item No" />
                        <asp:BoundField DataField="ItemDesc" HeaderText="Item Desc" />
                        <asp:BoundField DataField="ITEMTYPE" HeaderText="Type" />
                        <asp:BoundField DataField="ITEMCATG" HeaderText="Catg" />
                        <asp:BoundField DataField="ITEMPRICE" HeaderText="Price" />
                        <asp:BoundField DataField="ITEMUOM" HeaderText="UOM" />
                        <asp:BoundField DataField="CGSTRATE" HeaderText="CGST" />
                        <asp:BoundField DataField="SGSTRATE" HeaderText="SGST" />
                        <asp:BoundField DataField="IGSTRATE" HeaderText="IGST" />

                        <asp:ButtonField ButtonType="Button"
                            Text="Select"
                            CommandName="Select"
                            ControlStyle-CssClass="btn btn-success" />
                    </Columns>

                </asp:GridView>

            </div>

        </div>
    </div>
</div>

<script>
    function showItemModal() {
        var myModal = new bootstrap.Modal(document.getElementById('itemModal'));
        myModal.show();
    }
</script>

</asp:Content>