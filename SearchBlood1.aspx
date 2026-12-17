<%@ Page Title="Search Blood Donors" Language="C#" MasterPageFile="~/BBI.master" AutoEventWireup="true" CodeFile="SearchBlood1.aspx.cs" Inherits="SearchBlood1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <section class="hero-banner">
        <h1>Search Blood Donors</h1>
        <div class="search-grid">
            <div class="form-group">
                <label class="form-label" for="<%= DropDownList1.ClientID %>">Blood Group</label>
                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group">
                <label class="form-label" for="<%= DropDownList2.ClientID %>">City</label>
                <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group">
                <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-light" Text="Search Donors" OnClick="btnSearch_Click" />
            </div>
        </div>

        <hr class="hero-divider" />

        <div class="hero-actions">
            <p class="hero-actions-title">Want to become a Blood Donor?</p>
            <div class="hero-buttons">
                <a href="Register.aspx" class="btn btn-light">Register as Donor</a>
                <asp:Button ID="btnGoLogin" runat="server" CssClass="btn btn-outline-light" Text="Donor Login" OnClick="btnGoLogin_Click" CausesValidation="false" />
            </div>
        </div>
    </section>

    <section class="card">
        <h2 class="page-title">Search Results</h2>
        <div class="table-responsive">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="data-table" GridLines="None"
                EmptyDataText="No matching blood donors found.">
                <EmptyDataRowStyle CssClass="empty-state" />
                <Columns>
                    <asp:BoundField DataField="fname" HeaderText="Donor Name" />
                    <asp:BoundField DataField="bgroup" HeaderText="Blood Group" />
                    <asp:BoundField DataField="city" HeaderText="City" />
                    <asp:BoundField DataField="how" HeaderText="Availability" />
                    <asp:BoundField DataField="email" HeaderText="Email" />
                    <asp:BoundField DataField="m_num" HeaderText="Mobile" />
                    <asp:BoundField DataField="adress" HeaderText="Address" />
                    <asp:BoundField DataField="dob" HeaderText="Date of Birth" DataFormatString="{0:yyyy-MM-dd}" />
                </Columns>
            </asp:GridView>
        </div>
    </section>
</asp:Content>
