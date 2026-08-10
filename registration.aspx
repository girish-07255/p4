<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="registration.aspx.cs"
    Inherits="p4.registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Online Event Registration</title>

    <style>
        .main {
            width: 500px;
            margin: 40px auto;
            border: 2px solid black;
            padding: 15px;
            font-family: "Times New Roman";
            font-size: 18px;
        }

        .title {
            text-align: center;
            font-size: 28px;
            font-weight: bold;
        }

        .row {
            margin: 8px 0;
        }

        .lbl {
            display: inline-block;
            width: 90px;
        }

        .txt {
            width: 180px;
        }

        .result {
            color: blue;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="main">

            <div class="title">
                ONLINE EVENT REGISTRATION
            </div>

            <br />

            <!-- Full Name -->
            <div class="row">
                <asp:Label ID="lblName" runat="server"
                    Text="Full Name" CssClass="lbl"></asp:Label>

                <asp:TextBox ID="txtName" runat="server"
                    CssClass="txt"></asp:TextBox>
            </div>

            <!-- Email -->
            <div class="row">
                <asp:Label ID="lblEmail" runat="server"
                    Text="Email Id" CssClass="lbl"></asp:Label>

                <asp:TextBox ID="txtEmail" runat="server"
                    CssClass="txt"></asp:TextBox>
            </div>

            <!-- Contact -->
            <div class="row">
                <asp:Label ID="lblContact" runat="server"
                    Text="Contact No." CssClass="lbl"></asp:Label>

                <asp:TextBox ID="txtContact" runat="server"
                    CssClass="txt"></asp:TextBox>
            </div>

            <!-- College -->
            <div class="row">
                <asp:Label ID="lblCollege" runat="server"
                    Text="College" CssClass="lbl"></asp:Label>

                <asp:TextBox ID="txtCollege" runat="server"
                    CssClass="txt"></asp:TextBox>
            </div>

            <!-- Department -->
            <div class="row">
                <asp:Label ID="lblDepartment" runat="server"
                    Text="Department" CssClass="lbl"></asp:Label>

                <asp:RadioButton ID="rbComputer" runat="server"
                    Text="Computer"
                    GroupName="Department" />

                <br />

                <asp:Label ID="lblSpace1" runat="server"
                    CssClass="lbl"></asp:Label>

                <asp:RadioButton ID="rbMechanical" runat="server"
                    Text="Mechanical"
                    GroupName="Department" />

                <br />

                <asp:Label ID="lblSpace2" runat="server"
                    CssClass="lbl"></asp:Label>

                <asp:RadioButton ID="rbChemical" runat="server"
                    Text="Chemical"
                    GroupName="Department" />

                <br />

                <asp:Label ID="lblSpace3" runat="server"
                    CssClass="lbl"></asp:Label>

                <asp:RadioButton ID="rbCivil" runat="server"
                    Text="Civil"
                    GroupName="Department" />
            </div>

            <!-- Event -->
            <div class="row">
                <asp:Label ID="lblEvent" runat="server"
                    Text="Event" CssClass="lbl"></asp:Label>

                <asp:DropDownList ID="ddlEvent" runat="server">
                    <asp:ListItem Text="Select Event" Value=""></asp:ListItem>
                    <asp:ListItem Text="Coding Competition"
                        Value="Coding"></asp:ListItem>
                    <asp:ListItem Text="Web Development"
                        Value="Web"></asp:ListItem>
                    <asp:ListItem Text="AI Workshop"
                        Value="AI"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- Gender -->
            <div class="row">
                <asp:Label ID="lblGender" runat="server"
                    Text="Gender" CssClass="lbl"></asp:Label>

                <asp:RadioButton ID="rbMale" runat="server"
                    Text="Male"
                    GroupName="Gender"></asp:RadioButton>

                <asp:RadioButton ID="rbFemale" runat="server"
                    Text="Female"
                    GroupName="Gender"></asp:RadioButton>
            </div>

            <!-- Skills -->
            <div class="row">
                <asp:Label ID="lblSkills" runat="server"
                    Text="Skills" CssClass="lbl"></asp:Label>

                <asp:CheckBox ID="chkCSharp" runat="server"
                    Text="C#" />

                <asp:CheckBox ID="chkPython" runat="server"
                    Text="Python" />

                <asp:CheckBox ID="chkAI" runat="server"
                    Text="AI" />
            </div>

            <!-- Address -->
            <div class="row">
                <asp:Label ID="lblAddress" runat="server"
                    Text="Address" CssClass="lbl"></asp:Label>

                <asp:TextBox ID="txtAddress" runat="server"
                    TextMode="MultiLine"
                    Rows="4"
                    Width="210px">
                </asp:TextBox>
            </div>

            <!-- Terms -->
            <div class="row">
                <asp:Label ID="lblTerms" runat="server"
                    Text="Terms" CssClass="lbl"></asp:Label>

                <asp:CheckBox ID="chkTerms" runat="server"
                    Text="I accept Terms &amp; Conditions" />
            </div>

            <!-- Submit -->
            <div class="row">
                <asp:Label ID="lblButton" runat="server"
                    CssClass="lbl"></asp:Label>

                <asp:Button ID="btnSubmit" runat="server"
                    Text="Submit"
                    OnClick="btnSubmit_Click" />
            </div>

            <br />

            <!-- Result -->
            <asp:Label ID="lblResult" runat="server"
                CssClass="result">
            </asp:Label>

        </div>

    </form>
</body>
</html>