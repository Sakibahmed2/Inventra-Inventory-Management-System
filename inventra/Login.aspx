<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="inventra.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login — Inventra</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light d-flex align-items-center" style="min-height: 100vh;">
    <form id="form1" runat="server" class="w-100">
        <div class="container">
            <div class="card shadow-sm mx-auto" style="max-width: 400px;">
                <div class="card-body p-4">
                    <h3 class="fw-bold text-center mb-1">Inventra</h3>
                    <p class="text-muted text-center small mb-4">Sign in to manage inventory</p>

                    <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger d-block py-2 small" Visible="false"></asp:Label>

                    <div class="mb-3">
                        <label class="form-label">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="admin or staff"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn btn-primary w-100" OnClick="btnLogin_Click" />

                    <div class="mt-3 p-2 bg-light rounded small text-muted">
                        <strong>Demo Accounts:</strong><br />
                        Admin: <code>admin</code> / <code>Admin@123</code><br />
                        Staff: <code>staff</code> / <code>Staff@123</code>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>