using MVC_Assignment2.Entities;

namespace MVC_Assignment2.Repositiories.Contract
{
    public interface IMemberRepository
    {
        Task<IEnumerable<Member>> GetAllMembersAsync(CancellationToken ct=default);

        Task<Member?> GetMemberByIdWithCureentOrUpComungMemberShipAysnc(int id,DateTime now, CancellationToken ct = default);
    }
}
