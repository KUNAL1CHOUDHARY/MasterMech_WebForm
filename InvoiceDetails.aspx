<%@ Page Title="Invoice Details"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="InvoiceDetails.aspx.cs"
    Inherits="MyWebForm.InvoiceDetails" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

<style>

.detail-box{
    background:white;
    padding:40px;
    border-radius:20px;
    box-shadow:0 10px 30px rgba(0,0,0,0.08);
}

.title{
    font-size:40px;
    font-weight:800;
    color:#0b1f55;
    margin-bottom:30px;
}

.row-box{
    display:flex;
    gap:30px;
    margin-bottom:25px;
}

.field{
    flex:1;
}

.label{
    font-size:18px;
    font-weight:700;
    color:#444;
    margin-bottom:8px;
}

.value{
    background:#f4f6fb;
    padding:15px;
    border-radius:10px;
    font-size:18px;
}

.back-btn{
    display:inline-flex;
    align-items:center;
    gap:8px;
    background:linear-gradient(90deg,#0b1f55,#2563eb);
    color:white;
    padding:12px 22px;
    border-radius:12px;
    text-decoration:none;
    font-size:16px;
    font-weight:700;
    transition:.3s;
    box-shadow:0 6px 18px rgba(37,99,235,.25);
    margin-bottom:25px;
}

.back-btn:hover{
    transform:translateY(-2px);
    color:white;
    text-decoration:none;
    box-shadow:0 10px 22px rgba(37,99,235,.35);
}

</style>

<div class="detail-box">

<a href="InvoiceList.aspx" class="back-btn">
    ← Back To Invoice List
</a>

    <div class="title">
        📄 Invoice Details
    </div>

    <div class="row-box">

        <div class="field">

            <div class="label">
                Invoice No
            </div>

            <div class="value">
                <asp:Label ID="lblInvNo"
                    runat="server" />
            </div>

        </div>

        <div class="field">

            <div class="label">
                Invoice Date
            </div>

            <div class="value">
                <asp:Label ID="lblDate"
                    runat="server" />
            </div>

        </div>

    </div>

    <div class="row-box">

        <div class="field">

            <div class="label">
                Customer Name
            </div>

            <div class="value">
                <asp:Label ID="lblName"
                    runat="server" />
            </div>

        </div>

                <div class="field">

            <div class="label">
                Customer Last Name
            </div>

            <div class="value">
                <asp:Label ID="lblCustLName"
                    runat="server" />
            </div>

        </div>

        <div class="field">

            <div class="label">
                Email
            </div>

            <div class="value">
                <asp:Label ID="lblEmail"
                    runat="server" />
            </div>

        </div>

    </div>

    <div class="row-box">

        <div class="field">

            <div class="label">
                Customer State
            </div>

            <div class="value">
                <asp:Label ID="lblState"
                    runat="server" />
            </div>

        </div>

    </div>

</div>

</asp:Content>