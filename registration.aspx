Here is the cleaned-up code with all the PDF headers and page numbers removed, separated into the two files.

### 1. `WebForm1.aspx`

Paste this into your **`WebForm1.aspx`** file:

```html
<%@ Page Language="C#" AutoEventWireup="true"
 CodeBehind="webform1.aspx.cs"
 Inherits="Lab_4.webform1"
 UnobtrusiveValidationMode="None" %>
<head>
 <style type="text/css">
 .auto-style1 {
 width: 1055px;
 }
 </style>
</head>
<form id="form1" runat="server">
 <table border="1" cellpadding="10" cellspacing="0" align="center"
 style="border-collapse:collapse; width:600px;">
 <tr>
 <td class="auto-style1">
 <center>
 <asp:Label ID="Label11" runat="server"
 Text="Online Event Registration"
 Font-Bold="true" Font-Size="Large">
 </asp:Label>
 </center>
 <br />
 <!-- NAME -->
 <asp:Label ID="Label1" runat="server" Text="NAME"></asp:Label>
 <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator1"
 runat="server"
 ControlToValidate="TextBox1"
 ErrorMessage="Name is required"
 ForeColor="Red">
 </asp:RequiredFieldValidator>
 <asp:RegularExpressionValidator ID="RegularExpressionValidator1"
 runat="server"
 ControlToValidate="TextBox1"
 ValidationExpression="^[A-Za-z ]+$"
 ErrorMessage="Name should contain only letters"
 ForeColor="Red">
 </asp:RegularExpressionValidator>
 <br /><br />
 <!-- EMAIL -->
 <asp:Label ID="Label2" runat="server" Text="Email ID"></asp:Label>
 <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator2"
 runat="server"
 ControlToValidate="TextBox2"
 ErrorMessage="Email is required"
 ForeColor="Red">
 </asp:RequiredFieldValidator>
 <asp:RegularExpressionValidator ID="RegularExpressionValidator2"
 runat="server"
 ControlToValidate="TextBox2"
 ValidationExpression="^[a-zA-Z0-9._%+-]+@gmail\.com$"
 ErrorMessage="Enter a valid Gmail ID"
 ForeColor="Red">
 </asp:RegularExpressionValidator>
 <br /><br />
 <!-- MOBILE -->
 <asp:Label ID="Label3" runat="server" Text="Contact Number"></asp:Label>
 <asp:TextBox ID="TextBox3" runat="server"
 MaxLength="10">
 </asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator3"
 runat="server"
 ControlToValidate="TextBox3"
 ErrorMessage="Mobile number is required"
 ForeColor="Red">
 </asp:RequiredFieldValidator>
 <asp:RegularExpressionValidator ID="RegularExpressionValidator3"
 runat="server"
 ControlToValidate="TextBox3"
 ValidationExpression="^[6-9][0-9]{9}$"
 ErrorMessage="Enter a valid 10-digit mobile number"
 ForeColor="Red">
 </asp:RegularExpressionValidator>
 <br /><br />
 <!-- COLLEGE -->
 <asp:Label ID="Label4" runat="server" Text="College"></asp:Label>
 <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator4"
 runat="server"
 ControlToValidate="TextBox4"
 ErrorMessage="College is required"
 ForeColor="Red">
 </asp:RequiredFieldValidator>
 <br /><br />
 <!-- DEPARTMENT -->
 <asp:Label ID="Label5" runat="server" Text="Department"></asp:Label>
 <asp:DropDownList ID="DropDownList1" runat="server">
 <asp:ListItem Text="-- Select Department --" Value=""></asp:ListItem>
 <asp:ListItem>Computer Science</asp:ListItem>
 <asp:ListItem>Information Technology</asp:ListItem>
 <asp:ListItem>Electrical Engineering</asp:ListItem>
 <asp:ListItem>Mechanical Engineering</asp:ListItem>
 </asp:DropDownList>
 <br /><br />
 <!-- EVENT -->
 <asp:Label ID="Label6" runat="server" Text="Event"></asp:Label>
 <asp:RadioButtonList ID="RadioButtonList1" runat="server">
 <asp:ListItem>Workshop</asp:ListItem>
 <asp:ListItem>Seminar</asp:ListItem>
 <asp:ListItem>Conference</asp:ListItem>
 </asp:RadioButtonList>
 <br />
 <!-- GENDER -->
 <asp:Label ID="Label7" runat="server" Text="Gender"></asp:Label>
 <asp:RadioButton ID="RadioButton1" runat="server"
 GroupName="Gender" Text="Male" />
 <asp:RadioButton ID="RadioButton2" runat="server"
 GroupName="Gender" Text="Female" />
 <br /><br />
 <!-- SKILLS -->
 <asp:Label ID="Label8" runat="server" Text="Skills"></asp:Label>
 <asp:CheckBoxList ID="CheckBoxList1" runat="server">
 <asp:ListItem>C#</asp:ListItem>
 <asp:ListItem>Java</asp:ListItem>
 <asp:ListItem>Python</asp:ListItem>
 </asp:CheckBoxList>
 <br />
 <!-- ADDRESS -->
 <asp:Label ID="Label9" runat="server" Text="Address"></asp:Label>
 <br />
 <asp:TextBox ID="TextBox5" runat="server"
 TextMode="MultiLine"
 Rows="3"
 Columns="30">
 </asp:TextBox>
 <br /><br />
 <!-- TERMS -->
 <asp:Label ID="Label10" runat="server" Text="Terms"></asp:Label>
 <asp:CheckBox ID="CheckBox1" runat="server"
 Text="I accept the terms and conditions" />
 <asp:CustomValidator ID="CustomValidator1"
 runat="server"
 ErrorMessage="Please accept the terms and conditions"
 ForeColor="Red"
 ClientValidationFunction="validateTerms">
 </asp:CustomValidator>
 <br /><br />
 <!-- SUBMIT -->
 <center>
 <asp:Button ID="Button1" runat="server"
 Text="Submit"
 OnClick="Button1_Click" />
 </center>
 <br />
 <!-- OUTPUT -->
 <asp:Panel ID="Panel1" runat="server" Visible="false">
 <hr />
 <h3>Registration Successfull</h3>
 <asp:Label ID="ResultLabel" runat="server"></asp:Label>
 </asp:Panel>
 </td>
 </tr>
 </table>
</form>
<script type="text/javascript">
 function validateTerms(source, args) {
 args.IsValid = document.getElementById('<%= CheckBox1.ClientID %>').checked;
 }
</script>

```

---

### 2. `WebForm1.aspx.cs`

Paste this into your **`WebForm1.aspx.cs`** file:

```csharp
using System;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab_4
{
    public partial class webform1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                StringBuilder details = new StringBuilder();
                details.Append("<b>Name:</b> " + Server.HtmlEncode(TextBox1.Text) + "<br/><br/>");
                details.Append("<b>Email:</b> " + Server.HtmlEncode(TextBox2.Text) + "<br/><br/>");
                details.Append("<b>Mobile:</b> " + Server.HtmlEncode(TextBox3.Text) + "<br/><br/>");
                details.Append("<b>College:</b> " + Server.HtmlEncode(TextBox4.Text) + "<br/><br/>");
                
                string dept = DropDownList1.SelectedItem != null ? DropDownList1.SelectedItem.Text : "Not Selected";
                details.Append("<b>Department:</b> " + Server.HtmlEncode(dept) + "<br/><br/>");

                string eventName = "Not Selected";
                if (RadioButtonList1.SelectedItem != null)
                {
                    eventName = RadioButtonList1.SelectedItem.Text;
                }
                details.Append("<b>Event:</b> " + Server.HtmlEncode(eventName) + "<br/><br/>");

                string gender = "Not Selected";
                if (RadioButton1.Checked)
                    gender = "Male";
                else if (RadioButton2.Checked)
                    gender = "Female";
                details.Append("<b>Gender:</b> " + gender + "<br/><br/>");

                string skills = "";
                foreach (ListItem item in CheckBoxList1.Items)
                {
                    if (item.Selected)
                        skills += item.Text + ", ";
                }

                if (skills == "")
                    skills = "No skills selected";
                else
                    skills = skills.TrimEnd(',', ' ');

                details.Append("<b>Skills:</b> " + Server.HtmlEncode(skills) + "<br/><br/>");
                details.Append("<b>Address:</b> " + Server.HtmlEncode(TextBox5.Text).Replace("\r\n", "<br/>").Replace("\n", "<br/>") + "<br/><br/>");
                details.Append("<b>Terms:</b> Accepted");

                ResultLabel.Text = details.ToString();
                Panel1.Visible = true;
            }
        }
    }
}

```