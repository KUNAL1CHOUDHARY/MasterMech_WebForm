
<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ItemList.aspx.cs"
    Inherits="Simpleaspweb.ItemList"
    MasterPageFile="~/Site.Master" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<h2>Item List</h2>

<asp:CheckBox ID="chkDeleted" runat="server"
    Text="Show Deleted Items"
    AutoPostBack="true"
    OnCheckedChanged="chkDeleted_CheckedChanged" />

<br /><br />

<asp:GridView ID="GridView1" runat="server"
    AutoGenerateColumns="false"
    DataKeyNames="ITEMNO"
    CssClass="table table-bordered table-striped table-hover"
    HeaderStyle-BackColor="#0d83f9"
    HeaderStyle-ForeColor="White"

    OnRowEditing="GridView1_RowEditing"
    OnRowCancelingEdit="GridView1_RowCancelingEdit"
    OnRowUpdating="GridView1_RowUpdating"
    OnRowDeleting="GridView1_RowDeleting"
    OnRowCommand="GridView1_RowCommand">

    <Columns>

        <asp:BoundField DataField="ITEMNO" HeaderText="ID" ReadOnly="true" />
        <asp:BoundField DataField="ITEMDESC" HeaderText="Description" />
        <asp:BoundField DataField="ITEMTYPE" HeaderText="Type" />
        <asp:BoundField DataField="ITEMPRICE" HeaderText="Price" />
        <asp:BoundField DataField="QTYHAND" HeaderText="Qty" />

        <asp:CommandField ShowEditButton="true" />

        <asp:TemplateField>
            <ItemTemplate>
                <asp:LinkButton runat="server"
                    CommandName="Delete"
                    Text="Delete"
                    CssClass="btn btn-danger btn-sm"
                    OnClientClick="return confirm('Delete item?');" />
            </ItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Details">
            <ItemTemplate>
                <asp:LinkButton runat="server"
                    CommandName="View"
                    CommandArgument='<%# Eval("ITEMNO") %>'
                    Text="View"
                    CssClass="btn btn-info btn-sm" />
            </ItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Restore">
            <ItemTemplate>
                <asp:LinkButton runat="server"
                    CommandName="Restore"
                    CommandArgument='<%# Eval("ITEMNO") %>'
                    Text="Restore"
                    CssClass="btn btn-success btn-sm" />
            </ItemTemplate>
        </asp:TemplateField>

    </Columns>

</asp:GridView>

</asp:Content>