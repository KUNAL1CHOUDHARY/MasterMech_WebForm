<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="About.aspx.cs"
    Inherits="MyWebForm.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .page-wrapper {
        padding: 25px;
        font-family: "Times New Roman";
    }

    .page-hero {
        background: linear-gradient(135deg,#4971a2, #2a1a51);
        border-radius: 28px;
        padding: 70px 50px;
        color: white;
        margin-bottom: 45px;
    }

    .page-hero h1 {
        font-size: 52px;
        font-weight: 600;
    }

    .page-hero p {
        font-size: 21px;
        line-height: 1.7;
        max-width: 900px;
    }

    .info-card {
        background: white;
        border-radius: 24px;
        padding: 40px;
        box-shadow: 0 8px 22px rgba(0,0,0,0.06);
        transition: 0.3s ease;
    }

    .info-card:hover {
        transform: translateY(-6px);
        background: linear-gradient(135deg, #5b8fef, #4971a2);
        color: white;
    }

    .info-card h2 {
        color: #061b49;
        font-size: 32px;
    }

    .info-card:hover h2,
    .info-card:hover p {
        color: white;
    }

    .info-card p {
        font-size: 18px;
        line-height: 1.8;
        color: #080808;
    }
</style>

<main class="page-wrapper">

    <section class="page-hero">
        <h1>About MasterMech</h1>
        <p>
            MasterMech is a billing and invoice management web application
            designed to help businesses, workshops, and service centers create
            invoices quickly and manage records efficiently.
        </p>
    </section>

    <section class="info-card">
        <h2>What We Do</h2>
        <p>
            Our system helps users generate professional invoices, maintain
            customer records, manage inventory details, and organize billing
            work in a simple and user-friendly way.
        </p>
        <p>
            MasterMech reduces manual work and makes billing faster, cleaner,
            and more reliable.
        </p>
    </section>

</main>

</asp:Content>