<%@ Page Title="Request Blood" Language="C#" MasterPageFile="~/BBI.master" AutoEventWireup="true" CodeFile="Request.aspx.cs" Inherits="Request1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <section class="card">
        <h1 class="page-title">Request Blood</h1>
        <asp:Label ID="lblMessage" runat="server" Visible="false" />

        <fieldset class="form-section">
            <legend>Patient Details</legend>
            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox5.ClientID %>">Patient Name *</label>
                    <asp:TextBox ID="TextBox5" runat="server" CssClass="form-control" MaxLength="100" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= DropDownList1.ClientID %>">Blood Group *</label>
                    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= DropDownList2.ClientID %>">City *</label>
                    <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-control" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox4.ClientID %>">Doctor Name *</label>
                    <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control" MaxLength="100" />
                </div>
                <div class="form-group full-width">
                    <label class="form-label" for="<%= TextBox6.ClientID %>">Hospital Name &amp; Address *</label>
                    <asp:TextBox ID="TextBox6" runat="server" CssClass="form-control" TextMode="MultiLine" MaxLength="500" />
                </div>
            </div>
        </fieldset>

        <fieldset class="form-section">
            <legend>Contact Details</legend>
            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox1.ClientID %>">Contact Name *</label>
                    <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" MaxLength="100" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox2.ClientID %>">Contact Email ID *</label>
                    <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" TextMode="Email" MaxLength="100" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox3.ClientID %>">Contact Number *</label>
                    <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" TextMode="Phone" MaxLength="20" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="<%= TextBox7.ClientID %>">When Required *</label>
                    <asp:TextBox ID="TextBox7" runat="server" CssClass="form-control" TextMode="Date" />
                </div>
            </div>
        </fieldset>

        <div class="checkbox-row">
            <asp:CheckBox ID="CheckBox1" runat="server" />
            <label for="<%= CheckBox1.ClientID %>">I confirm that all the above details are true.</label>
        </div>

        <div class="form-actions">
            <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" Text="Submit Blood Request" OnClick="btnSubmit_Click" />
            <a href="SearchBlood1.aspx" class="btn btn-secondary">Search Donors</a>
        </div>
    </section>
</asp:Content>
