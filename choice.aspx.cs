using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class choice : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void withgpa_btn(object sender, EventArgs e)
    {

        Response.Redirect("withgpa.aspx");
    }

    protected void withoutgpa_btn(object sender, EventArgs e)
    {
        Response.Redirect("withoutgpa.aspx");
    }
}