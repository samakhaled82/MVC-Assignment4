using Microsoft.EntityFrameworkCore;
using MVC_Assignment2.Context;
using MVC_Assignment2.Entities;
using MVC_Assignment2.Repositiories.Contract;

namespace MVC_Assignment2.Repositiories
{
    public class MemberRepository : IMemberRepository
    {
        private readonly GymDbContext _dbContext;

        public MemberRepository(GymDbContext dbContext)
        {
            _dbContext = dbContext;
        }

        public async Task<IEnumerable<Member>> GetAllMembersAsync(CancellationToken ct = default)
        
            => await _dbContext.Members.AsNoTracking().ToListAsync(ct);

        public async Task<Member?> GetMemberByIdWithCureentOrUpComungMemberShipAysnc(int id,DateTime now, CancellationToken ct = default)
        {
            return await _dbContext.Members.AsNoTracking()
                .Include(m => m.MemberSubscriptions
                .Where(ms => ms.EndDate >= now)
                .OrderBy(ms => ms.StartDate)
                .Take(1) )
                .ThenInclude(ms => ms.Plan)
                .FirstOrDefaultAsync(m => m.Id == id, ct);
        }
    }
}
