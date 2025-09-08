using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.OleDb; 

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Insert(object sender, EventArgs e)
    {


        string name = TextBox1.Text.Trim();
        Session["Name"] = name;
        string department = TextBox2.Text.Trim();
        string connStr = System.Configuration.ConfigurationManager
                         .ConnectionStrings["CGPAConnectionString"].ConnectionString;

        using (OleDbConnection conn = new OleDbConnection(connStr))
        {
            string query = "INSERT INTO Students_data (Name, Dept ) VALUES (@Name, @Dept)";
            OleDbCommand cmd = new OleDbCommand(query, conn);
            cmd.Parameters.AddWithValue("@Name", name);
            cmd.Parameters.AddWithValue("@Dept", department);

            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
        }

        lblMessage.Text = "Record saved successfully!";
        lblMessage.ForeColor = System.Drawing.Color.Green;

        TextBox1.Text = "";
        TextBox2.Text = "";
        
        Response.Redirect("choice.aspx");

    }
        
    }
