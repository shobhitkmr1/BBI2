<%@ Page Title="Login" Language="C#" MasterPageFile="~/BBI.master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <section class="card">
        <h1 class="page-title">Login</h1>
        <asp:Label ID="lblMessage" runat="server" Visible="false" />

        <div class="form-grid">
            <div class="form-group">
                <label class="form-label" for="<%= TextBox1.ClientID %>">Email</label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" TextMode="Email" MaxLength="40" />
            </div>
            <div class="form-group">
                <label class="form-label" for="<%= TextBox2.ClientID %>">Password</label>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" TextMode="Password" MaxLength="30" />
            </div>
        </div>

        <div class="form-actions" style="margin-top: 16px;">
            <asp:Button ID="btnLogin" runat="server" CssClass="btn btn-primary" Text="Login" OnClick="btnLogin_Click" />
            <a href="Register.aspx" class="btn btn-secondary">Register as Donor</a>
        </div>
    </section>

    <section class="card prose">
        <h2 class="page-title">Blood Tips</h2>
        <p>
            Donating blood is safe and simple. It takes approximately 10-15 minutes to complete the blood donation process.
            Any healthy adult between 18 years and 60 years of age can donate blood. This is what you can expect when you are ready to donate blood:
        </p>
        <ul>
            <li>You walk into a reputed and safe blood donation centre or a mobile camp organized by a reputed institution.</li>
            <li>A few questions will be asked to determine your health status (general questions on health, donation history etc). Usually you will be asked to fill out a short form.</li>
            <li>Then a quick physical check will be done to check temperature, blood pressure, pulse and hemoglobin content in blood to ensure you are a healthy donor.</li>
            <li>If found fit to donate, then you will be asked to lie down on a resting chair or a bed. Your arm will be thoroughly cleaned. Then using sterile equipment blood will be collected in a special plastic bag. Approximately 350 ml of blood will be collected in one donation. Those who weigh more than 60 Kg can donate 450 ml of blood.</li>
            <li>Then you must rest and relax for a few minutes with a light snack and something refreshing to drink. Some snacks and juice will be provided.</li>
            <li>Blood will be separated into components within eight hours of donation.</li>
            <li>The blood will then be taken to the laboratory for testing.</li>
            <li>Once found safe, it will be kept in special storage and released when required.</li>
            <li>The blood is now ready to be taken to the hospital, to save lives.</li>
        </ul>
    </section>
</asp:Content>
