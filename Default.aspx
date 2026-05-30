<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Default.aspx.cs"
    Inherits="MyWebForm._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&family=Inter:wght@300;400;500;600&display=swap');

        body {
            background:;
            font-family:Times New Roman;
            color: #1b1b1b;
        }

        .home-page {
            padding: 25px;
        }

        .hero-section {
            background: linear-gradient(135deg,#1c2c5b, #3e8baa);
            border-radius: 28px;
            padding: 80px 55px;
            color: white;
            margin-bottom: 55px;
        }

        .hero-badge {
            display: inline-block;
            background: rgba(255,255,255,0.16);
            padding: 11px 24px;
            border-radius: 25px;
            font-size: 15px;
            font-weight: 500;
            margin-bottom: 28px;
            font-family: Times New Roman;
        }

       #Title {
            font-size: 60px;
            font-weight: 600;
            letter-spacing: 1.5px;
            font-family: Times New Roman;
            margin: 0 0 22px 0;
            color: white;
        }

        .lead {
            font-size: 22px;
            font-weight: 400;
            line-height: 1.7;
            font-family: Times New Roman;
            color: white;
            max-width: 950px;
        }

        .feature-row {
            display: flex;
            gap: 35px;
            justify-content: space-between;
            flex-wrap: wrap;
        }

        .feature-card {
            background: #ffffff;
            border-radius: 24px;
            padding: 40px;
            flex: 1;
            min-width: 280px;
            box-shadow: 0 8px 22px rgba(0,0,0,0.06);
            transition: 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-6px);
            background: linear-gradient(135deg, #5b8fef, #132c66 );
        }

        .icon-box {
            width: 70px;
            height: 70px;
            border-radius: 18px;
            background: #eef4ff;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 25px;
            font-size: 28px;
        }

        .feature-card h2 {
            font-size: 30px;
            font-weight: 700;
            font-family: Times New Roman;
            color: #061b49;
            margin-bottom: 15px;
        }

        .feature-card p {
            font-size: 18px;

            line-height: 1.8;
            color: #080808;
            font-family: Times New Roman;
            margin-bottom: 25px;
        }

        .card-btn {
            background: white;
            border: 1px solid #1c2c5b;
            padding: 10px 20px;
            border-radius: 8px;
            font-size: 17px;
            font-weight: 500;
            font-family: Times New Roman;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .card-btn:hover {
            background: #1c2c5b;
            color: white;
        }

        @media (max-width: 768px) {
            #aspnetTitle {
                font-size: 46px;
            }

            .hero-section {
                padding: 55px 30px;
            }

            .lead {
                font-size: 18px;
            }

            .feature-row {
                flex-direction: column;
            }
        }
    </style>

    <main class="home-page">

        <section class="hero-section">
            <div class="hero-content">

                <span class="hero-badge">
                    Billing & Invoice Management
                </span>

                <h1 id="Title">MASTERMECH</h1>
                

                <p class="lead">
                    Generate automated bills and invoices quickly,
                    professionally, and conveniently.
                </p>

            </div>
        </section>

        <div class="feature-row">

            <section class="feature-card">

                <div class="icon-box">ℹ️</div>

                <h2>About</h2>

                <p>
                    MasterMech simplifies creating bills and invoices for businesses and workshops.
                </p>

                <asp:Button
                    ID="btnAbout"
                    runat="server"
                    Text="Learn More »"
                    CssClass="card-btn"
                    OnClick="btnAbout_Click" />

            </section>

            <section class="feature-card">

                <div class="icon-box">
                    ⚙️
                </div>

                <h2>Smart Billing</h2>

                <p>
                    Create professional invoices faster with an organized billing system.
                </p>

                <asp:Button
                    ID="btnBilling"
                    runat="server"
                    Text="Learn More »"
                    CssClass="card-btn"
                    OnClick="btnBilling_Click" />

            </section>

            <section class="feature-card">

                <div class="icon-box">📦</div>

                <h2>Inventory</h2>

                <p>
                    Keep customer and inventory records managed efficiently in one platform.
                </p>

                <asp:Button
                    ID="btnInventory"
                    runat="server"
                    Text="Learn More »"
                    CssClass="card-btn"
                    OnClick="btnInventory_Click" />

            </section>

        </div>

    </main>

</asp:Content>