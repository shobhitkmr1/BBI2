<%@ Page Title="My Account & Blood Requests" Language="C#" MasterPageFile="~/BBI.master" AutoEventWireup="true" CodeFile="User Details.aspx.cs" Inherits="Blood_Requests" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <section class="card">
        <div class="page-header-row">
            <h1 class="page-title">Change Password</h1>
            <asp:Button ID="Button2" runat="server" CssClass="btn btn-secondary" OnClick="Button2_Click" Text="Log Out" CausesValidation="false" />
        </div>

        <asp:Label ID="lblMessage" runat="server" Visible="false" />

        <div class="form-grid">
            <div class="form-group">
                <label class="form-label" for="<%= TextBox3.ClientID %>">Your Email</label>
                <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" TextMode="Email" ReadOnly="true" />
            </div>
            <div class="form-group">
                <label class="form-label" for="<%= TextBox4.ClientID %>">Old Password</label>
                <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control" TextMode="Password" MaxLength="30" />
            </div>
            <div class="form-group">
                <label class="form-label" for="<%= TextBox1.ClientID %>">New Password</label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" TextMode="Password" MaxLength="30" />
            </div>
            <div class="form-group">
                <label class="form-label" for="<%= TextBox2.ClientID %>">Confirm New Password</label>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" TextMode="Password" MaxLength="30" />
            </div>
        </div>

        <div class="form-actions" style="margin-top: 16px;">
            <asp:Button ID="Button1" runat="server" CssClass="btn btn-primary" OnClick="Button1_Click" Text="Update Password" />
        </div>
    </section>

    <section class="card">
        <h2 class="page-title">Blood Requests</h2>
        <div class="table-responsive">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="data-table" GridLines="None"
                EmptyDataText="No blood requests submitted yet.">
                <EmptyDataRowStyle CssClass="empty-state" />
                <Columns>
                    <asp:BoundField DataField="pname" HeaderText="Patient Name" />
                    <asp:BoundField DataField="bgroup" HeaderText="Blood Group" />
                    <asp:BoundField DataField="city" HeaderText="City" />
                    <asp:BoundField DataField="dname" HeaderText="Doctor" />
                    <asp:BoundField DataField="haddress" HeaderText="Hospital Address" />
                    <asp:BoundField DataField="cname" HeaderText="Contact Name" />
                    <asp:BoundField DataField="c_id" HeaderText="Contact Email" />
                    <asp:BoundField DataField="c_no" HeaderText="Contact Phone" />
                    <asp:BoundField DataField="req" HeaderText="Required Date" />
                </Columns>
            </asp:GridView>
        </div>
    </section>
</asp:Content>
