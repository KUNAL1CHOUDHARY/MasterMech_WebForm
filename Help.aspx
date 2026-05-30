<%@ Page Title="Help" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Help.aspx.cs"
    Inherits="MyWebForm.Help" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .page-wrapper {
        padding: 25px;
        font-family: "Times New Roman";
    }

    .page-hero {
        background: linear-gradient(135deg,#1c2c5b, #3e8baa);
        border-radius: 28px;
        padding: 70px 50px;
        color: white;
        margin-bottom: 45px;
    }

    .page-hero h1 {
        font-size: 52px;
        font-weight: 600;
    }

    .help-row {
        display: flex;
        gap: 30px;
        flex-wrap: wrap;
    }

    .help-card {
        flex: 1;
        min-width: 260px;
        background: white;
        border-radius: 24px;
        padding: 35px;
        box-shadow: 0 8px 22px rgba(0,0,0,0.06);
        transition: 0.3s ease;
    }

    .help-card:hover {
        transform: translateY(-6px);
        background: linear-gradient(135deg, #5b8fef, #132c66);
    }

    .help-card h2 {
        font-size: 28px;
        color: #061b49;
    }

    .help-card p {
        font-size: 18px;
        line-height: 1.7;
        color: #080808;
    }

    .help-card:hover h2,
    .help-card:hover p {
        color: white;
    }
</style>

<main class="page-wrapper">

    <section class="page-hero">
        <h1>Help & Support</h1>
        <p>Find quick help for using MasterMech billing and inventory features.</p>
    </section>

    <div class="help-row">

        <section class="help-card">
            <h2>How to Create Invoice?</h2>
            <p>
                Login to your account, open the Invoice menu, select New Invoice,
                enter customer and item details, then save the invoice.
            </p>
        </section>

        <section class="help-card">
            <h2>How to Add Customer?</h2>
            <p>
                Go to Customer menu, click New Customer, fill customer information,
                and save the record.
            </p>
        </section>

        <section class="help-card">
            <h2>How to Manage Items?</h2>
            <p>
                Open the Item menu to add, update, or manage product and inventory
                information.
            </p>
        </section>

    </div>

</main>

</asp:Content>