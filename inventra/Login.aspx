<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="inventra.Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sign In — Inventra ERP</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link href="~/Content/inventra.css" rel="stylesheet" runat="server" />
</head>
<body class="inv-login-body">
    <form id="form1" runat="server" class="w-100 d-flex justify-content-center">
        <div class="inv-login-card">
            <div class="text-center mb-4">
                <div class="inv-brand-icon mx-auto mb-3" style="width: 46px; height: 46px; font-size: 1.4rem;">
                    <i class="bi bi-boxes"></i>
                </div>
                <h4 class="fw-bold mb-1" style="letter-spacing: -0.02em;">Sign in to Inventra</h4>
                <p class="text-muted small mb-0">Enterprise Inventory Management System</p>
            </div>

            <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger d-block py-2 small rounded-3" Visible="false"></asp:Label>

            <div class="mb-3">
                <label class="form-label small fw-semibold">Username</label>
                <div class="input-group">
                    <span class="input-group-text bg-white text-muted"><i class="bi bi-person"></i></span>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username" autocomplete="username"></asp:TextBox>
                </div>
            </div>

            <div class="mb-4">
                <label class="form-label small fw-semibold">Password</label>
                <div class="input-group">
                    <span class="input-group-text bg-white text-muted"><i class="bi bi-lock"></i></span>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password" autocomplete="current-password"></asp:TextBox>
                    <button type="button" class="btn btn-outline-secondary" onclick="togglePassword(this)" title="Show/Hide password">
                        <i class="bi bi-eye"></i>
                    </button>
                </div>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn btn-inv-primary w-100 py-2" OnClick="btnLogin_Click" />

            <div class="mt-4 p-3 rounded-3 border bg-light small">
                <div class="fw-semibold text-dark mb-1"><i class="bi bi-key me-1"></i>Demo Credentials</div>
                <div class="text-muted">Admin: <code>admin</code> / <code>Admin@123</code></div>
                <div class="text-muted">Staff: <code>staff</code> / <code>Staff@123</code></div>
            </div>
        </div>
    </form>

    <script>
        function togglePassword(btn) {
         var input = document.getElementById('<%= txtPassword.ClientID %>');
         var icon = btn.querySelector('i');
      if (input.type === 'password') {
        input.type = 'text';
        icon.className = 'bi bi-eye-slash';
    } else {
        input.type = 'password';
        icon.className = 'bi bi-eye';
    }
}
</script>
</body>
</html>