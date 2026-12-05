using Microsoft.AspNetCore.Mvc;
using MVC_Assignment2.Services.Contract;

namespace MVC_Assignment2.Controllers
{
    public class MemberController : Controller
    {
        private readonly IMemberService _memberService;

        public MemberController(IMemberService memberService)
        {
            _memberService = memberService;
        }

       public async Task<IActionResult> Index(CancellationToken ct)
        {
            var members =await _memberService.GetAllMembersAsync(ct);
            return View(members);
        }


        [HttpGet]
        public async Task<IActionResult> Details([FromRoute] int id, CancellationToken ct)
        {
            var memberDetailsToReturn = await _memberService.GetMemberDetailsWithPlan(id, ct);
            if (memberDetailsToReturn is null)
            {
                TempData["ErrorMessage"] = $"Member  not found.";
                return RedirectToAction(nameof(Index));
            }
            return View(memberDetailsToReturn);
        }

    }
}
