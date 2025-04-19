class Bank < ApplicationRecord
    has_many:accounts

    def calculate_total_balance
        total_balance = 0
        accounts.each do |account|
            total_balance += account.balance
        end
        self.total_balance = total_balance
        save
    end
    
end
