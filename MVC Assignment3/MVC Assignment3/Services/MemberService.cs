using MVC_Assignment2.Context;
using MVC_Assignment2.MemberViewModels;
using MVC_Assignment2.Repositiories.Contract;
using MVC_Assignment2.Services.Contract;

namespace MVC_Assignment2.Services
{
    public class MemberService : IMemberService
    {
        private readonly IMemberRepository _memberRepository;

        public MemberService(IMemberRepository memberRepository)
        {
            _memberRepository = memberRepository;
        }

        public async Task<IEnumerable<MemberViewModel>> GetAllMembersAsync(CancellationToken ct = default)
        {
            var members =await _memberRepository.GetAllMembersAsync(ct);
            return members.Select(m => new MemberViewModel
            {
                Id = m.Id,
                Name = m.Name,
                Email = m.Email,
                Phone = m.Phone,
                Gender = m.Gender.ToString(),
            });
        }

        public async Task<MemberDetailsViewModel?> GetMemberDetailsWithPlan(int id, CancellationToken ct = default)
        {
            var now = DateTime.UtcNow;
            var member = await _memberRepository.GetMemberByIdWithCureentOrUpComungMemberShipAysnc(id, now, ct);
            if (member is null)
                return null;

            var memberDetailsToReturn = new MemberDetailsViewModel
            {
                Name = member.Name,
                Email = member.Email,
                Phone = member.Phone,
                Gender = member.Gender.ToString(),
                DateOfBirth = member.DateOfBirth.ToShortDateString(),
                Address = $"{member.Address.BuildingNumber}-{member.Address.Street}",
                PlanName = member.MemberSubscriptions.FirstOrDefault()?.Plan?.Name ,
                MembershipStartDate = member.MemberSubscriptions.FirstOrDefault()?.StartDate.ToShortDateString(),
                MembershipEndDate = member.MemberSubscriptions.FirstOrDefault()?.EndDate.ToShortDateString(),
                MembershipStatus = member.MemberSubscriptions.FirstOrDefault()?.Status

            };
            return memberDetailsToReturn;
        }
    }
}
