
using MVC_Assignment2.MemberViewModels;

namespace MVC_Assignment2.Services.Contract
{
    public interface IMemberService
    {
        Task<IEnumerable<MemberViewModel>> GetAllMembersAsync(CancellationToken ct = default);

        Task<MemberDetailsViewModel?> GetMemberDetailsWithPlan(int id, CancellationToken ct = default);
    }
}
