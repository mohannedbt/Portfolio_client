using Microsoft.AspNetCore.Mvc;

namespace first_pay.Controllers;

public class ProfileController : Controller
{
    public IActionResult Index()
    {
        return View();
    }
}
