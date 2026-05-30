<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="CustomerDetails.aspx.cs"
    Inherits="MyWebForm.CustomerDetails"
    MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<div class="container mt-4" style="align-items:center">
    
    <h2 style="color:purple; font-style:italic; font-weight:bold;">
        👤 Customer Details
    </h2>

    <div class="card shadow p-4 mt-3">

        <div class="row mb-3">
            <div class="col-md-4"><b>Customer ID:</b></div>
            <div class="col-md-8"><asp:Label ID="lblId" runat="server" /></div>
        </div>

        <div class="row mb-3">
            <div class="col-md-4"><b>Name:</b></div>
            <div class="col-md-8"><asp:Label ID="lblName" runat="server" /></div>
        </div>

        <div class="row mb-3">
            <div class="col-md-4"><b>Mobile:</b></div>
            <div class="col-md-8"><asp:Label ID="lblMobile" runat="server" /></div>
        </div>

        <div class="row mb-3">
            <div class="col-md-4"><b>Email:</b></div>
            <div class="col-md-8"><asp:Label ID="lblEmail" runat="server" /></div>
        </div>

        <div class="row mb-3">
            <div class="col-md-4"><b>City:</b></div>
            <div class="col-md-8"><asp:Label ID="lblCity" runat="server" /></div>
        </div>

        <div class="row mb-3">
            <div class="col-md-4"><b>Address:</b></div>
            <div class="col-md-8"><asp:Label ID="lblAddress" runat="server" /></div>
        </div>

        <asp:Button ID="btnBack" runat="server"
            Text="⬅ Back"
            CssClass="btn btn-primary mt-3"
            OnClick="btnBack_Click" />

    </div>

</div>

</asp:Content>