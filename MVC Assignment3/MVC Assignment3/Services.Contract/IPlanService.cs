using MVC_Assignment2.ViewModels.PlanViewModels;

namespace MVC_Assignment2.Services.Contract
{
    public interface IPlanService
    {
        Task<IEnumerable<PlanViewModel>> GetAllPlansAsync(CancellationToken ct=default);
        Task<UpdatePlanViewModel> GetPlanToUpdateAsync(int id, CancellationToken ct=default);
        Task<bool> UpdatePlanAsync(int id, UpdatePlanViewModel planViewModel, CancellationToken ct=default);

        Task<bool> ToggleActivationAsync(int id, CancellationToken ct = default);

    }
}
