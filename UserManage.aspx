<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="UserManage.aspx.cs"
    Inherits="MyWebForm.UserManage"
    MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2>User List</h2>

    
    <asp:CheckBox ID="chkDeleted" runat="server"
        Text="Show Deleted Users"
        AutoPostBack="true"
        OnCheckedChanged="chkDeleted_CheckedChanged" style="width:auto !important"/>

    <asp:GridView ID="GridView1" runat="server"
    AutoGenerateColumns="false"
    DataKeyNames="USERID"
    Width="100%"
    CssClass="table table-bordered table-striped table-hover"
    HeaderStyle-BackColor="#0d83f9"
    HeaderStyle-ForeColor="White"
    RowStyle-Height="40px"
    OnRowEditing="GridView1_RowEditing"
    OnRowCancelingEdit="GridView1_RowCancelingEdit"
    OnRowUpdating="GridView1_RowUpdating"
    OnRowDeleting="GridView1_RowDeleting"
    OnRowCommand="GridView1_RowCommand">

        <Columns>

            <asp:BoundField DataField="USERID" HeaderText="USERID" ReadOnly="true" />

            <asp:BoundField DataField="USERNAME" HeaderText="Name" />
            <asp:BoundField DataField="MOBNO" HeaderText="Mobile" />
            <asp:BoundField DataField="EMAILID" HeaderText="Email" />
            <asp:BoundField DataField="USERTYPE" HeaderText="Type" />

            <asp:CommandField ShowEditButton="true" />
            <asp:CommandField ShowDeleteButton="true" />

             <asp:TemplateField HeaderText="Details">
                <ItemTemplate>
                    <asp:LinkButton ID="btnDetails" runat="server"
                        CommandName="Details"
                        CommandArgument='<%# Eval("USERID") %>'
                        Text="View" CssClass="btn btn-info btn-sm" />
                </ItemTemplate>
            </asp:TemplateField>

<asp:TemplateField HeaderText="Restore">
    <ItemTemplate>
        <asp:LinkButton runat="server"
            CommandName="Restore"
            CommandArgument='<%# Eval("USERID") %>'
            Text="Restore"
            CssClass="btn btn-success btn-sm" />
    </ItemTemplate>
</asp:TemplateField>

        </Columns>

    </asp:GridView>

</asp:Content>