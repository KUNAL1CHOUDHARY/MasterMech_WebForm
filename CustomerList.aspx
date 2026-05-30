<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="CustomerList.aspx.cs"
    Inherits="MyWebForm.CustomerList"
    MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<h2>Customer List</h2>

<asp:GridView ID="GridView1" runat="server"
    AutoGenerateColumns="false"
    DataKeyNames="CUSTNO"
    Width="100%"
    CssClass="table table-bordered table-striped table-hover"
    HeaderStyle-BackColor= "Orange"
    HeaderStyle-ForeColor="White"
    RowStyle-Height="40px"

    OnRowEditing="GridView1_RowEditing"
    OnRowCancelingEdit="GridView1_RowCancelingEdit"
    OnRowUpdating="GridView1_RowUpdating"
    OnRowDeleting="GridView1_RowDeleting"
    OnRowCommand="GridView1_RowCommand">

    <Columns>

        <asp:BoundField DataField="CUSTNO" HeaderText="ID" ReadOnly="true" />
        <asp:BoundField DataField="CUSTFNAME" HeaderText="First Name" />
        <asp:BoundField DataField="CUSTLNAME" HeaderText="Last Name" />
        <asp:BoundField DataField="CUSTMOBNO" HeaderText="Mobile" />
        <asp:BoundField DataField="CUSTEMAIL" HeaderText="Email" />
        <asp:BoundField DataField="CUSTCITY" HeaderText="City" />

        <asp:CommandField ShowEditButton="true" />

        <asp:TemplateField>
            <ItemTemplate>
                <asp:LinkButton runat="server"
                    CommandName="Delete"
                    Text="Delete"
                    CssClass="btn btn-danger btn-sm"
                    OnClientClick="return confirm('Are you sure to delete this customer?');" />
            </ItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Details">
            <ItemTemplate>
                <asp:LinkButton ID="btnView" runat="server"
                    CommandName="View"
                    CommandArgument='<%# Eval("CUSTNO") %>'
                    Text="View"
                    CssClass="btn btn-info btn-sm" />
            </ItemTemplate>
        </asp:TemplateField>

    </Columns>

</asp:GridView>

</asp:Content>