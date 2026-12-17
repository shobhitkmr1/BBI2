<%@ Page Title="Donor Directory" Language="C#" MasterPageFile="~/BBI.master" AutoEventWireup="true" CodeFile="ContactUs1.aspx.cs" Inherits="ContactUs1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <section class="card">
        <h1 class="page-title">Registered Donors</h1>
        <div class="table-responsive">
            <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" CssClass="data-table" GridLines="None"
                EmptyDataText="No registered donors found.">
                <EmptyDataRowStyle CssClass="empty-state" />
                <Columns>
                    <asp:BoundField DataField="fname" HeaderText="Donor Name" />
                    <asp:BoundField DataField="bgroup" HeaderText="Blood Group" />
                    <asp:BoundField DataField="how" HeaderText="Availability" />
                    <asp:BoundField DataField="city" HeaderText="City" />
                </Columns>
            </asp:GridView>
        </div>
    </section>
</asp:Content>
