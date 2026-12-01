using MVC_Assignment2.Repositiories.Contract;
using MVC_Assignment2.Repositiories_Conteract;
using MVC_Assignment2.Services.Contract;
using MVC_Assignment2.ViewModels.PlanViewModels;
using System.ComponentModel.DataAnnotations;

namespace MVC_Assignment2.Services
{
    public class PlanService : IPlanService
    {
        private readonly IPlanReposiotry _planReposiotry;
        private readonly IMembershiprepository _membershipRepository;

        public PlanService(IPlanReposiotry planReposiotry, IMembershiprepository membershipRepository)
        {
            _planReposiotry = planReposiotry;
            _membershipRepository = membershipRepository;
        }


        public async Task<IEnumerable<PlanViewModel>> GetAllPlansAsync(CancellationToken ct = default)
        {
            var plans = await _planReposiotry.GetAllAsync();

            var planModels = plans.Select(p => new PlanViewModel()
            {
                Id = p.Id,
                Name = p.Name,
                Price = p.Price,
                Description = p.Description,
                DurationDays = p.DurationDays,
                IsActive = p.IsActive,

            });
            return planModels;
        }




        public async Task<UpdatePlanViewModel> GetPlanToUpdateAsync(int id, CancellationToken ct = default)
        {
            var plan = await _planReposiotry.GetByIdAsync(id, ct);

            if (plan is null || !plan.IsActive)
                return null;

           //var hasActiveMemberships = await _membershipRepository.AnyAsync(m => m.PlanId == id && m.EndDate > DateTime.Now, ct);

            if (await HasCurrentActiveMembership(id, ct))
                return null;

            var PlanToUpdate = new UpdatePlanViewModel()
            {
                PlanName = plan.Name,
                Description = plan.Description,
                DurationDays = plan.DurationDays,
                Price = plan.Price
            };
            return PlanToUpdate; 
        }

       


        public async Task<bool> UpdatePlanAsync(int id, UpdatePlanViewModel planViewModel, CancellationToken ct = default)
        {
            var plan = await _planReposiotry.GetByIdAsync(id, ct);

            if (plan is null || !plan.IsActive)
            return false;

            var hasActiveMemberships = await _membershipRepository.AnyAsync(m => m.PlanId == id && m.EndDate > DateTime.Now, ct);

            if (await HasCurrentActiveMembership(id, ct))
            return false;

            plan.Price = planViewModel.Price;
            plan.Description = planViewModel.Description;
            plan.DurationDays = planViewModel.DurationDays;

            plan.UpdatedAt = DateTime.Now;

            var result = await _planReposiotry.UpdateAysnc(ct) > 0;

            return result;
        }




        private async Task<bool> HasCurrentActiveMembership(int planId, CancellationToken ct)
        {
            var hasActiveMemberships = await _membershipRepository.AnyAsync(m => m.PlanId == planId && m.EndDate > DateTime.Now, ct);

            return hasActiveMemberships;
        }




        public async Task<bool> ToggleActivationAsync(int planId, CancellationToken ct = default)
        {
            var plan =await _planReposiotry.GetByIdAsync(planId, ct);
            if (plan is null || (plan.IsActive && await HasCurrentActiveMembership(planId, ct)))
                return false;

            plan.IsActive = !plan.IsActive;

            plan.UpdatedAt = DateTime.Now;

            return await _planReposiotry.UpdateAysnc(ct)>0;

        }

    }
}
