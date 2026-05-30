<%@ Page Title="Invoice List" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="InvoiceList.aspx.cs"
    Inherits="MyWebForm.InvoiceList" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

<style>

.invoice-box{
    background:white;
    padding:30px;
    border-radius:20px;
    box-shadow:0 10px 30px rgba(0,0,0,0.08);
}

.page-title{
    font-size:40px;
    font-weight:800;
    color:#0b1f55;
    margin-bottom:30px;
}

.grid{
    width:100%;
}

.grid th{
    background:#0b1f55;
    color:white;
    padding:15px;
    font-size:18px;
}

.grid td{
    padding:14px;
    border-bottom:1px solid #ddd;
    font-size:17px;
}

.action-btn{
    padding:8px 16px;
    border:none;
    border-radius:8px;
    color:white;
    font-weight:600;
    cursor:pointer;
    margin-right:5px;
}

.edit-btn{
    background:#198754;
}

.delete-btn{
    background:#dc3545;
}

.detail-btn{
    background:#0d6efd;
}

.restore-btn{
    background:#fd7e14;
}

</style>

<div class="invoice-box">

    <div class="page-title">
        📄 Manage Invoice
    </div>

    <asp:CheckBox ID="chkDeleted"
    runat="server"
    Text=" Show Deleted Invoices"
    AutoPostBack="true"
    OnCheckedChanged="chkDeleted_CheckedChanged"
    Font-Bold="true"
    Font-Size="18px" />

    <br /><br />

   <asp:GridView ID="GridView1"
    runat="server"
    AutoGenerateColumns="False"
    CssClass="grid"
    DataKeyNames="INNVOICENO"

    OnRowEditing="GridView1_RowEditing"
    OnRowCancelingEdit="GridView1_RowCancelingEdit"
    OnRowUpdating="GridView1_RowUpdating"
    OnRowDeleting="GridView1_RowDeleting"
    OnRowCommand="GridView1_RowCommand">

    <Columns>

        <asp:BoundField DataField="INNVOICENO"
        HeaderText="Invoice No"
        ReadOnly="true" />

        <asp:BoundField DataField="CUSTNO"
            HeaderText="Customer No" />

        <asp:BoundField DataField="INVOICEDATE"
            HeaderText="Invoice Date" />

        <asp:BoundField DataField="CUSTFNAME"
            HeaderText="First Name" />

        <asp:BoundField DataField="CUSTLNAME"
            HeaderText="Last Name" />

        <asp:BoundField DataField="CUSTEMAIL"
            HeaderText="Email" />

        <asp:BoundField DataField="CUSTSTATE"
            HeaderText="State" />

        <asp:TemplateField HeaderText="Status">

            <ItemTemplate>

                <asp:Label ID="lblStatus"
                    runat="server"
                    Text='<%# Eval("DELETED").ToString()=="Y" ? "Deleted" : "Active" %>'
                    ForeColor='<%# Eval("DELETED").ToString()=="Y" ? System.Drawing.Color.Red : System.Drawing.Color.Green %>'
                    Font-Bold="true">
                </asp:Label>

            </ItemTemplate>

        </asp:TemplateField>


        <asp:TemplateField HeaderText="Details">

            <ItemTemplate>

                <asp:Button ID="btnView"
                    runat="server"
                    Text="Details"
                    CssClass="action-btn detail-btn"
                    CommandName="View"
                    CommandArgument='<%# Eval("INNVOICENO") %>' />

            </ItemTemplate>

        </asp:TemplateField>


        <asp:TemplateField HeaderText="Edit">

            <ItemTemplate>

                <asp:Button ID="btnEdit"
                    runat="server"
                    CommandName="Edit"
                    Text="Edit"
                    CssClass="action-btn edit-btn"

                    Visible='<%# Eval("DELETED").ToString()!="Y" %>'>
                </asp:Button>

            </ItemTemplate>

            <EditItemTemplate>

                <asp:Button ID="btnUpdate"
                    runat="server"
                    CommandName="Update"
                    Text="Update"
                    CssClass="action-btn edit-btn" />

                <asp:Button ID="btnCancel"
                    runat="server"
                    CommandName="Cancel"
                    Text="Cancel"
                    CssClass="action-btn delete-btn" />

            </EditItemTemplate>

        </asp:TemplateField>


<asp:TemplateField HeaderText="Action">

    <ItemTemplate>

        <!-- DELETE BUTTON -->

        <asp:Button ID="btnDelete"
            runat="server"
            CommandName="Delete"
            Text="Delete"
            CssClass="action-btn delete-btn"
            OnClientClick="return confirm('Delete invoice?');"

            Visible='<%# Eval("DELETED").ToString()!="Y" %>'>
        </asp:Button>


        <!-- RESTORE BUTTON -->

        <asp:Button ID="btnRestore"
            runat="server"
            CommandName="Restore"
            CommandArgument='<%# Eval("INNVOICENO") %>'
            Text="Restore"
            CssClass="action-btn restore-btn"

            Visible='<%# Eval("DELETED").ToString()=="Y" %>'>
        </asp:Button>

    </ItemTemplate>

</asp:TemplateField>

    </Columns>

</asp:GridView>

</div>

</asp:Content>
