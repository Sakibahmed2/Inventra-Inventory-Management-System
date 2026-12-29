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
<body class="inv-auth-body">
    <form id="form1" runat="server" class="inv-auth-form">
        <div class="inv-auth-card">
            <!-- Left Panel: Sign In Form -->
            <div class="inv-auth-left">
                <a href="Login.aspx" class="inv-auth-brand">
                    <span class="inv-auth-brand-icon"><i class="bi bi-boxes"></i></span>
                    <span class="inv-auth-brand-text">INVENTRA</span>
                </a>

                <div class="inv-auth-form-inner">
                    <h2 class="inv-auth-title">Sign in to your account</h2>
                    <p class="inv-auth-subtitle">Enter your credentials to access the inventory workspace.</p>

                    <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger d-block py-2 small rounded-3 mb-3" Visible="false"></asp:Label>

                    <div class="mb-3">
                        <label class="inv-auth-label" for="txtUsername">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control inv-auth-input"
                            placeholder="Enter your username" autocomplete="username"></asp:TextBox>
                    </div>

                    <div class="mb-4">
                        <label class="inv-auth-label" for="txtPassword">Password</label>
                        <div class="inv-auth-password-wrap">
                            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"
                                CssClass="form-control inv-auth-input inv-auth-pw-input"
                                placeholder="Enter your password" autocomplete="current-password"></asp:TextBox>
                            <button type="button" class="inv-auth-eye-btn" onclick="togglePassword(this)" aria-label="Toggle password visibility">
                                <i class="bi bi-eye"></i>
                            </button>
                        </div>
                    </div>

                    <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn inv-auth-submit w-100" OnClick="btnLogin_Click" />

                    <div class="inv-auth-divider">
                        <span>Demo access</span>
                    </div>

                    <div class="row g-2">
                        <div class="col-6">
                            <button type="button" class="inv-auth-demo-btn" onclick="fillDemo('admin', 'Admin@123')">
                                <i class="bi bi-shield-lock text-primary"></i>
                                <div>
                                    <div class="inv-demo-role">Admin</div>
                                    <div class="inv-demo-cred">admin / Admin@123</div>
                                </div>
                            </button>
                        </div>
                        <div class="col-6">
                            <button type="button" class="inv-auth-demo-btn" onclick="fillDemo('staff', 'Staff@123')">
                                <i class="bi bi-person-badge text-success"></i>
                                <div>
                                    <div class="inv-demo-role">Staff</div>
                                    <div class="inv-demo-cred">staff / Staff@123</div>
                                </div>
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Panel: Obsidian Showcase -->
            <div class="inv-auth-right">
                <!-- Decorative translucent squares -->
                <div class="inv-geo-grid inv-geo-top" aria-hidden="true">
                    <span class="sq sq-lg"></span>
                    <span class="sq sq-md"></span>
                    <span class="sq sq-sm"></span>
                    <span class="sq sq-md"></span>
                    <span class="sq sq-sm"></span>
                    <span class="sq sq-xs"></span>
                </div>
                <div class="inv-geo-grid inv-geo-bottom" aria-hidden="true">
                    <span class="sq sq-sm"></span>
                    <span class="sq sq-lg"></span>
                    <span class="sq sq-xs"></span>
                    <span class="sq sq-md"></span>
                    <span class="sq sq-sm"></span>
                </div>

                <!-- Floating Analytics & Donut Preview -->
                <div class="inv-preview-stage" aria-hidden="true">
                    <div class="inv-preview-chart-card">
                        <div class="inv-preview-header">
                            <span class="inv-preview-title">Analytics</span>
                            <div class="inv-preview-pills">
                                <span>Weekly</span>
                                <span class="active">Monthly</span>
                                <span>Yearly</span>
                            </div>
                        </div>
                        <svg viewBox="0 0 320 120" class="inv-preview-svg" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <defs>
                                <linearGradient id="invIndigoFill" x1="0" y1="0" x2="0" y2="1">
                                    <stop offset="0%" stop-color="#4F46E5" stop-opacity="0.22" />
                                    <stop offset="100%" stop-color="#4F46E5" stop-opacity="0" />
                                </linearGradient>
                                <linearGradient id="invSlateFill" x1="0" y1="0" x2="0" y2="1">
                                    <stop offset="0%" stop-color="#64748B" stop-opacity="0.16" />
                                    <stop offset="100%" stop-color="#64748B" stop-opacity="0" />
                                </linearGradient>
                            </defs>
                            <!-- Horizontal grid lines -->
                            <line x1="10" y1="20" x2="310" y2="20" stroke="#E2E8F0" stroke-width="1" />
                            <line x1="10" y1="48" x2="310" y2="48" stroke="#E2E8F0" stroke-width="1" />
                            <line x1="10" y1="76" x2="310" y2="76" stroke="#E2E8F0" stroke-width="1" />
                            <line x1="10" y1="100" x2="310" y2="100" stroke="#E2E8F0" stroke-width="1" />

                            <!-- Secondary area -->
                            <path d="M10 92 L65 36 L125 70 L185 52 L245 34 L310 66 L310 100 L10 100 Z" fill="url(#invSlateFill)" />
                            <path d="M10 92 L65 36 L125 70 L185 52 L245 34 L310 66" stroke="#64748B" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" />

                            <!-- Primary Indigo area -->
                            <path d="M10 78 L70 58 L130 42 L190 66 L250 54 L310 38 L310 100 L10 100 Z" fill="url(#invIndigoFill)" />
                            <path d="M10 78 L70 58 L130 42 L190 66 L250 54 L310 38" stroke="#4F46E5" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />

                            <!-- Axis labels -->
                            <text x="14" y="116" fill="#94A3B8" font-size="9" font-family="Inter, sans-serif">MON</text>
                            <text x="72" y="116" fill="#94A3B8" font-size="9" font-family="Inter, sans-serif">TUE</text>
                            <text x="130" y="116" fill="#94A3B8" font-size="9" font-family="Inter, sans-serif">WED</text>
                            <text x="190" y="116" fill="#94A3B8" font-size="9" font-family="Inter, sans-serif">THU</text>
                        </svg>
                    </div>

                    <div class="inv-preview-donut-card">
                        <svg viewBox="0 0 110 110" width="108" height="108">
                            <circle cx="55" cy="55" r="40" fill="none" stroke="#E2E8F0" stroke-width="15" />
                            <circle cx="55" cy="55" r="40" fill="none" stroke="#4F46E5" stroke-width="15"
                                stroke-dasharray="116 251" stroke-linecap="round"
                                transform="rotate(-90 55 55)" />
                        </svg>
                        <div class="inv-donut-center">
                            <div class="inv-donut-label">In Stock</div>
                            <div class="inv-donut-value">46%</div>
                        </div>
                    </div>
                </div>

                <div class="inv-auth-right-copy">
                    <h3>Track every unit with clarity</h3>
                    <p>Welcome to Inventra Inventory Management System. Monitor stock movements, manage SKUs, and control warehouse workflows in one place.</p>
                </div>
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

        function fillDemo(user, pass) {
            document.getElementById('<%= txtUsername.ClientID %>').value = user;
            document.getElementById('<%= txtPassword.ClientID %>').value = pass;
        }
    </script>
</body>
</html>