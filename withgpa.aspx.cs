using System;
using System.Web.UI;
using System.Data.OleDb;

public partial class withgpa : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnCalc_Click(object sender, EventArgs e)
    {
        try
        {
            // Parse GPAs
            double[] gpas = {
                double.Parse(txtG1.Text),
                double.Parse(txtG2.Text),
                double.Parse(txtG3.Text),
                double.Parse(txtG4.Text),
                double.Parse(txtG5.Text),
                double.Parse(txtG6.Text)
            };

            // Calculate CGPA
            double cgpa = 0;
            foreach (double g in gpas)
                cgpa += g;
            cgpa /= gpas.Length;

            lblResult.Text = "Your CGPA: " + cgpa.ToString("0.00");

            // Get student name from Session
            string name = Session["Name"] as string;
            if (string.IsNullOrEmpty(name))
            {
                lblResult.Text += "<br/>Student name not found.";
                return;
            }

            // Save CGPA in database
            string connString = System.Configuration.ConfigurationManager
                           .ConnectionStrings["CGPAConnectionString"].ConnectionString;
            using (OleDbConnection conn = new OleDbConnection(connString))
            {
                conn.Open();
                string query = "UPDATE Students_data SET CGPA = ? WHERE Name = ?";
                using (OleDbCommand cmd = new OleDbCommand(query, conn))
                {
                    cmd.Parameters.Add("CGPA", OleDbType.Double).Value = cgpa;
                    cmd.Parameters.Add("Name", OleDbType.VarChar).Value = name;

                    int rows = cmd.ExecuteNonQuery();
                    if (rows > 0)
                        lblResult.Text += "<br/>CGPA saved successfully!";
                    else
                        lblResult.Text += "<br/>No matching student found!";
                }
            }
        }
        catch (FormatException)
        {
            lblResult.Text = "Please enter valid numeric GPA values.";
        }
        catch (Exception ex)
        {
            lblResult.Text = "Error: " + ex.Message;
        }
    }
}
