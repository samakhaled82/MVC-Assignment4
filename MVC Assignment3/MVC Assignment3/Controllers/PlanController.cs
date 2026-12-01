using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using MVC_Assignment2.Context;
using MVC_Assignment2.Repositiories;
using MVC_Assignment2.Repositiories.Contract;
using MVC_Assignment2.Repositiories_Conteract;
using MVC_Assignment2.Entities;
using System.ComponentModel.DataAnnotations;
using MVC_Assignment2.ViewModels.PlanViewModels;
using MVC_Assignment2.Services.Contract;
using MVC_Assignment2.Services;

namespace MVC_Assignment2.Controllers
{
    public class PlanController : Controller
    {


        #region Old ways before (DI)

        //private GymDbContext dbContext = new GymDbContext(); 
        //private PlanReposiotry planRepository = new PlanReposiotry(CancellationToken ct);
        //private IPlanReposiotry planRepository = new PlanReposiotrycc; 
        #endregion

       
        private readonly IPlanService _planService;

        public PlanController(IPlanService planService)
        {
            
            _planService = planService;
        }


        public async Task<IActionResult> Index()
        {
            //var plans = await dbContext.Plans.ToListAsync();
            var planModels = await _planService.GetAllPlansAsync(CancellationToken.None);

            return View(planModels);
        }



        public IActionResult IndexTest()
        {
            return View();
        }


        [HttpGet]
        public async Task<IActionResult> Edit(int id, CancellationToken ca)
        {
            var PlanToUpdate = await _planService.GetPlanToUpdateAsync(id, ca);
            if (PlanToUpdate is null)
            {
                TempData["ErrorMessage"] = "This plan cannot be updated.";
                return RedirectToAction(nameof(Index));
            }

            return View(PlanToUpdate);

        }




        [HttpPost]
        public async Task<IActionResult> Edit([FromRoute] int id, UpdatePlanViewModel UpdatedPlan, CancellationToken ct)
        {
            if (!ModelState.IsValid)
            {
                return View(UpdatedPlan);
            }

            var result = await _planService.UpdatePlanAsync(id, UpdatedPlan, ct);

            if (result)
            {
                TempData["SuccessMessage"] = "Plan updated successfully.";
                return RedirectToAction(nameof(Index));
            }
            else
            {
                ModelState.AddModelError("", "plan update failed. Please try again.");
                return View(UpdatedPlan);
            }


        }


        [ValidateAntiForgeryToken]
        [HttpPost]

        public async Task<IActionResult>ToggleStatus(int id,CancellationToken ct)
        {
            var result = await _planService.ToggleActivationAsync(id);
            
            if(result)
            
                TempData["SuccessMessage"] = "Plan Activty Changed";
            
            else
            
                TempData["ErrorMessage"] = "Faild TO Change Activity Of Plan";

            return RedirectToAction(nameof(Index));
        }








    }
}
