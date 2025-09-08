using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.OleDb;

public partial class withoutgpa : System.Web.UI.Page
{
    // Recreate dynamic controls early in lifecycle so ViewState & posted values are restored
    protected void Page_Init(object sender, EventArgs e)
    {
        if (IsPostBack)
        {
            // Read the posted dropdown value directly from the form (safe before ViewState load)
            string posted = Request.Form[ddlSubjects.UniqueID];
            int num;
            if (int.TryParse(posted, out num) && num > 0)
            {
                GenerateTextBoxes(num);
                btnCalculate.Visible = true;
            }
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            btnCalculate.Visible = false;
    }

    protected void ddlSubjects_SelectedIndexChanged(object sender, EventArgs e)
    {
        int num;
        if (int.TryParse(ddlSubjects.SelectedValue, out num))
        {
            GenerateTextBoxes(num);
            btnCalculate.Visible = (num > 0);
        }
    }
    private void GenerateTextBoxes(int numSubjects)
    {
        phMarks.Controls.Clear();

        for (int i = 1; i <= numSubjects; i++)
        {
            phMarks.Controls.Add(new LiteralControl("<div class='row'>"));
            phMarks.Controls.Add(new LiteralControl(string.Format("<label>Subject {0}:</label>&nbsp;", i)));

            // Credit TextBox FIRST
            TextBox txtCredit = new TextBox();
            txtCredit.ID = "txtCredit" + i;
            txtCredit.Attributes["placeholder"] = "Credit";
            txtCredit.Width = Unit.Pixel(60);
            phMarks.Controls.Add(txtCredit);

            phMarks.Controls.Add(new LiteralControl("&nbsp;"));

            // Grade Point TextBox SECOND
            TextBox txtGrade = new TextBox();
            txtGrade.ID = "txtGrade" + i;
            txtGrade.Attributes["placeholder"] = "Grade Point";
            txtGrade.Width = Unit.Pixel(80);
            phMarks.Controls.Add(txtGrade);

            phMarks.Controls.Add(new LiteralControl("</div>"));
        }
    }
    protected void btnCalculate_Click(object sender, EventArgs e)
    {
        // Defensive: if SelectedValue isn't restored for some reason, fall back to Request.Form
        int subjectCount;
        if (!int.TryParse(ddlSubjects.SelectedValue, out subjectCount) || subjectCount <= 0)
        {
            string posted = Request.Form[ddlSubjects.UniqueID];
            if (!int.TryParse(posted, out subjectCount) || subjectCount <= 0)
            {
                lblResult.Text = "Please select the number of subjects.";
                return;
            }
        }

        double totalWeightedPoints = 0;
        double totalCredits = 0;

        for (int i = 1; i <= subjectCount; i++)
        {
            TextBox txtGrade = phMarks.FindControl("txtGrade" + i) as TextBox;
            TextBox txtCredit = phMarks.FindControl("txtCredit" + i) as TextBox;

            if (txtGrade == null || txtCredit == null)
            {
                lblResult.Text = "Controls missing. Please reselect number of subjects.";
                return;
            }

            double grade;
            if (!double.TryParse(txtGrade.Text.Trim(), out grade))
            {
                lblResult.Text = "Enter a valid numeric Grade Point for subject " + i + ".";
                txtGrade.Focus();
                return;
            }

            double credit;
            if (!double.TryParse(txtCredit.Text.Trim(), out credit))
            {
                lblResult.Text = "Enter a valid numeric Credit for subject " + i + ".";
                txtCredit.Focus();
                return;
            }

            if (credit <= 0)
            {
                lblResult.Text = "Credit must be greater than 0 for subject " + i + ".";
                txtCredit.Focus();
                return;
            }

            totalWeightedPoints += grade * credit;
            totalCredits += credit;
        }

        if (totalCredits <= 0)
        {
            lblResult.Text = "Total credits must be greater than zero.";
            return;
        }

        double gpa = totalWeightedPoints / totalCredits;
        lblResult.Text = "Your GPA: " + gpa.ToString("0.00");
       
        string connString2 = System.Configuration.ConfigurationManager
                          .ConnectionStrings["CGPAConnectionString"].ConnectionString;
        string name = Session["Name"] as string;
        using (var conn = new System.Data.OleDb.OleDbConnection(connString2))
        {
            conn.Open();
            string query = "UPDATE Students_Data SET CGPA = ? WHERE Name = ?";
            using (var cmd = new System.Data.OleDb.OleDbCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("?", Math.Round(gpa,2));
                cmd.Parameters.AddWithValue("?", name);

                int rows = cmd.ExecuteNonQuery();
                if (rows > 0)
                    lblResult.Text += "<br/>GPA saved successfully!";
                else
                    lblResult.Text += "<br/>No matching student found!";
            }

        }
    }
}

        
