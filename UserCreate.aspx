<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="UserCreate.aspx.cs"
    Inherits="MyWebForm.UserCreate"
    MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .form-wrapper {
            display: flex;
            justify-content: center;
            margin-top: 40px;
        }

        .form-card {
            width: 700px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            overflow: hidden;
        }

        .form-header {
            background: #6d95e6;
            color: #fff;
            padding: 15px;
            font-size: 22px;
            font-style: normal;
            font-weight: bold;
            text-align: center;
        }

        .form-body {
            padding: 25px;
        }

        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 15px;
        }

        .form-group {
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            font-weight: 600;
            margin-bottom: 5px;
        }

        .form-wrapper select {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            text-align: center;
        }

        .form-wrapper input {
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            text-align: center;
            margin-left: 10px;
        }


        .form-actions {
            text-align: right;
            margin-top: 20px;
        }

        .save-btn { background:#497922 !important; color: navajowhite !important; width:100% !important;}
        .cancel-btn { background: #ff0000; color: navajowhite; width:100% !important;}

        .btn-save {
            width: 100px !important;
            height: 40px !important;
        }

        .btn-cancel {
            width: 100px;
            height: 40px;
        }

        #MainContent_lblMsg {
            display: block;
            margin-top: 10px;
            text-align: center;
            color: green;
            font-weight: bold;
        }

    </style>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-wrapper">
        <div class="form-card">

            <div class="form-header">👤 Create New User</div>

            <div class="form-body">

                <div class="form-row">
                    <div class="form-group">
                        <label>User ID</label>
                        <asp:TextBox ID="txtUserId" runat="server" />
                    </div>

                    <div class="form-group">
                        <label>Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" />
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Password</label>
                        <asp:TextBox ID="txtPwd" runat="server" TextMode="Password" />
                    </div>

                    <div class="form-group">
                        <label>Mobile</label>
                        <asp:TextBox ID="txtMob" runat="server" />
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" />
                    </div>

                    <div class="form-group">
                        <label>User Type</label>
                        <asp:DropDownList ID="txtType" runat="server">
                            <asp:ListItem Text="Admin" Value="Admin" />
                            <asp:ListItem Text="Regular" Value="Regular" />
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-actions">
                    <asp:Button ID="btnSave" runat="server"
                        Text="💾 Save"
                        CssClass="btn save-btn"
                        OnClick="btnSave_Click" />

                    <asp:Button ID="btnCancel" runat="server"
                        Text="Cancel"
                        CssClass="cancel-btn"
                        OnClick="btnCancel_Click" />
                </div>

                <asp:Label ID="lblMsg" runat="server" />

            </div>
        </div>
    </div>

</asp:Content>