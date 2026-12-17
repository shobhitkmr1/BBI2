<%@ Page Title="Register as a Blood Donor" Language="C#" MasterPageFile="~/BBI.master" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="Register1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <section class="card">
        <h1 class="page-title">Register as a Blood Donor</h1>
        <asp:Label ID="lblMessage" runat="server" Visible="false" />

        <fieldset class="form-section">
            <legend>Log In Information</legend>
            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox1.ClientID %>">Full Name *</label>
                    <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" MaxLength="40" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox3.ClientID %>">Email ID *</label>
                    <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" TextMode="Email" MaxLength="40" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox2.ClientID %>">Password *</label>
                    <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" TextMode="Password" MaxLength="30" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox4.ClientID %>">Confirm Password *</label>
                    <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control" TextMode="Password" MaxLength="30" />
                </div>
            </div>
        </fieldset>

        <fieldset class="form-section">
            <legend>Donor Information</legend>
            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox5.ClientID %>">Date of Birth *</label>
                    <asp:TextBox ID="TextBox5" runat="server" CssClass="form-control" TextMode="Date" />
                </div>
                <div class="form-group">
                    <span class="form-label">Gender *</span>
                    <div class="radio-group">
                        <asp:RadioButton ID="Male" runat="server" GroupName="Gender" Text="Male" />
                        <asp:RadioButton ID="Female" runat="server" GroupName="Gender" Text="Female" />
                    </div>
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= DropDownList1.ClientID %>">Your Blood Group *</label>
                    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox6.ClientID %>">Weight (Kg) *</label>
                    <asp:TextBox ID="TextBox6" runat="server" CssClass="form-control" TextMode="Number" />
                </div>
                <div class="form-group full-width">
                    <label class="form-label" for="<%= DropDownList2.ClientID %>">How often do you donate blood? *</label>
                    <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">Select Frequency</asp:ListItem>
                        <asp:ListItem Value="Yet to donate">Yet to donate</asp:ListItem>
                        <asp:ListItem Value="Regular Donor">Regular Donor</asp:ListItem>
                        <asp:ListItem Value="On need basis">On need basis</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
        </fieldset>

        <fieldset class="form-section">
            <legend>Contact Information</legend>
            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox7.ClientID %>">Residence Phone</label>
                    <asp:TextBox ID="TextBox7" runat="server" CssClass="form-control" TextMode="Phone" MaxLength="20" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox9.ClientID %>">Mobile No *</label>
                    <asp:TextBox ID="TextBox9" runat="server" CssClass="form-control" TextMode="Phone" MaxLength="20" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= DropDownList3.ClientID %>">City *</label>
                    <asp:DropDownList ID="DropDownList3" runat="server" CssClass="form-control" />
                </div>
                <div class="form-group full-width">
                    <label class="form-label" for="<%= TextBox10.ClientID %>">Address *</label>
                    <asp:TextBox ID="TextBox10" runat="server" CssClass="form-control" TextMode="MultiLine" />
                </div>
            </div>
        </fieldset>

        <div class="checkbox-row">
            <asp:CheckBox ID="CheckBox1" runat="server" />
            <label for="<%= CheckBox1.ClientID %>">I know the Eligibility Criteria and confirm that I am eligible to donate Blood.</label>
        </div>

        <div class="form-actions">
            <asp:Button ID="btnRegister" runat="server" CssClass="btn btn-primary" Text="Register as Donor" OnClick="btnRegister_Click" />
            <a href="Login.aspx" class="btn btn-secondary">Already registered? Login</a>
        </div>
    </section>
</asp:Content>
