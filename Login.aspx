<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="MyWebForm.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
      
        body {
    margin: 0;
    background: url('/Login BG Image/bg image 2.png') no-repeat center center fixed;
    background-size: cover;
}



.login-card {
    width: 360px;
    padding: 35px 30px;
    border-radius: 22px;

    background: rgba(0, 0, 0, 0.35);
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);

    border: 1px solid rgba(255, 255, 255, 0.18);
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.35);

    text-align: center;
}

.login-title {
    color: #ffffff;
    font-size: 28px;
    font-weight: 700;
    margin-bottom: 25px;
}

.login-card .form-control {
    height: 48px;
    border-radius: 12px;
    border: none;
    padding: 12px 15px;
    font-size: 16px;
}

.login-card .form-control:focus {
    box-shadow: 0 0 0 3px rgba(45, 145, 255, 0.35);
}

.btn-login {
    height: 48px;
    border-radius: 12px;
    border: none;
    background: linear-gradient(135deg, #0d8cff, #0057b8);
    color: white;
    font-weight: 700;
}

.btn-login:hover {
    background: linear-gradient(135deg, #2499ff, #0066d6);
    color: white;
}

#lblMessage {
    color: white;
    font-weight: 600;
}

    </style>
</head>

<body>
    <form runat="server">
        <div class="d-flex justify-content-center align-items-center vh-100">

            <div class="login-card">

                <h2 class="login-title">🔐 Login</h2>

                <asp:TextBox ID="txtUsername" runat="server"
                    CssClass="form-control mb-3"
                    placeholder="Enter Username"></asp:TextBox>

                <asp:TextBox ID="txtPassword" runat="server"
                    CssClass="form-control mb-3"
                    TextMode="Password"
                    placeholder="Enter Password"></asp:TextBox>

                <asp:Button ID="btnLogin" runat="server"
                    Text="Login"
                    CssClass="btn btn-login w-100"
                    OnClick="btnLogin_Click" />

                <br /><br />

                <asp:Label ID="lblMessage" runat="server"
                    CssClass="text-center d-block"></asp:Label>

            </div>

        </div>
    </form>
</body>
</html>