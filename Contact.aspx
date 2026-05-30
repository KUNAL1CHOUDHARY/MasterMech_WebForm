<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Contact.aspx.cs"
    Inherits="MyWebForm.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .page-wrapper {
        padding: 25px;
        font-family: "Times New Roman";
    }

    .page-hero {
        background: linear-gradient(135deg,#5212ae, #3e8baa);
        border-radius: 28px;
        padding: 70px 50px;
        color: white;
        margin-bottom: 45px;
    }

    .page-hero h1 {
        font-size: 52px;
        font-weight: 600;
    }

    .feature-card:hover {
        transform: translateY(-6px);
        background: linear-gradient(135deg, #2c33ff, #c2ddda)
    }

    .contact-card {
        background: white;
        border-radius: 24px;
        padding: 40px;
        box-shadow: 0 8px 22px rgba(0,0,0,0.06);
    }

    .form-label {
        font-size: 18px;
        font-weight: 600;
        margin-top: 15px;
    }

    .form-control {
        font-size: 17px;
        padding: 10px;
        border-radius: 8px;
    }

    .submit-btn {
        margin-top: 25px;
        background: white;
        border: 1px solid #1c2c5b;
        padding: 10px 25px;
        border-radius: 8px;
        font-size: 17px;
        cursor: pointer;
        transition: 0.3s ease;
    }

    .submit-btn:hover {
        background: #1c2c5b;
        color: white;
    }
</style>

<main class="page-wrapper">

    <section class="page-hero">
        <h1>Contact Us</h1>
        <p>Have questions about MasterMech? Send us your message.</p>
    </section>

     <div class="feature-row">

            <section class="feature-card">
            <div class="icon-box">📍</div>

            <h2>Office Address</h2>
            <h4>napaSOFT</h4>

            <p>
                Contractors Area, 
                Bistupur - 831001
            </p>

        </section>

         
     <section class="feature-card">
          
         <div class="icon-box">
            ✉️
         </div>

         <h2>Email</h2>

         <p>
             napaSOFT.support@gmail.com
             napaSOFT@jsr.co.in
         </p>
     </section>


     <section class="feature-card">

         <div class="icon-box">📞</div>

         <h2>24/7  Customer Support</h2>

         <p>0657-2345678</p>
         <p>Monday - Saturday</p>

     </section>


     

 </div>

    <section class="contact-card">

        <label class="form-label">Your Name</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>

        <label class="form-label">Email Address</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>

        <label class="form-label">Message</label>
        <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control"
            TextMode="MultiLine" Rows="5"></asp:TextBox>

        <asp:Button ID="btnSubmit" runat="server" Text="Submit"
            CssClass="submit-btn" />

    </section>

</main>

</asp:Content>