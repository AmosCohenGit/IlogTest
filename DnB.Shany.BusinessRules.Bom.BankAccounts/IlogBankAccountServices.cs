using System.Linq;
using DnB.Shany.Application.BusinessEntities;

namespace DnB.Shany.BusinessRules.Bom.BankAccounts
{
    public class IlogBankAccountServices
    {
        #region BankAccount
        /// <summary>
        /// Check if BankAccountLimitationHistory has value for the BankAccount 
        /// of the selected companyBankAccount
        /// </summary>
        /// <param name="companyBankAccount">selected companyBankAccount (after entity)</param>
        /// <returns>true if has at least one record of BankAccountLimitationHistory</returns>
        public static bool HasBankAccountLimitation(CompanyBankAccount companyBankAccount)
        {

            if (companyBankAccount.BankAccount == null)
                return false;

            if (companyBankAccount.BankAccount.BankAccountLimitationHistory.Count > 0)
                return true;

            using (ShanyEntities context = new ShanyEntities())
            {
                BankAccount bankAccount = context.BankAccount.Include(typeof(BankAccountLimitationHistory).Name).Where(item => item.ID == companyBankAccount.BankAccount.ID).FirstOrDefault();
                if (bankAccount.BankAccountLimitationHistory.Count > 0)
                    return true;
                else
                    return false;
            }
        }
        #endregion BankAccount
    }
}
