using System;
using System.Web.UI;

namespace p4
{
    public partial class registration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode =
                UnobtrusiveValidationMode.None;
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string name = txtName.Text;
            string email = txtEmail.Text;
            string contact = txtContact.Text;
            string college = txtCollege.Text;

            string department = "";

            if (rbComputer.Checked)
                department = "Computer";
            else if (rbMechanical.Checked)
                department = "Mechanical";
            else if (rbChemical.Checked)
                department = "Chemical";
            else if (rbCivil.Checked)
                department = "Civil";

            string eventName = ddlEvent.SelectedItem.Text;

            string gender = "";

            if (rbMale.Checked)
                gender = "Male";
            else if (rbFemale.Checked)
                gender = "Female";

            string skills = "";

            if (chkCSharp.Checked)
                skills += "C# ";

            if (chkPython.Checked)
                skills += "Python ";

            if (chkAI.Checked)
                skills += "AI ";

            string address = txtAddress.Text;

            if (chkTerms.Checked)
            {
                lblResult.Text =
                    "Registration Successful!<br/>" +
                    "Name: " + name + "<br/>" +
                    "Email: " + email + "<br/>" +
                    "Contact: " + contact + "<br/>" +
                    "College: " + college + "<br/>" +
                    "Department: " + department + "<br/>" +
                    "Event: " + eventName + "<br/>" +
                    "Gender: " + gender + "<br/>" +
                    "Skills: " + skills + "<br/>" +
                    "Address: " + address;
            }
            else
            {
                lblResult.Text =
                    "Please accept Terms & Conditions.";
            }
        }
    }
}