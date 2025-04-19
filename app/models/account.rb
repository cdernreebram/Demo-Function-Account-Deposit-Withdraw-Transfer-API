class Account < ApplicationRecord
  belongs_to :customer
  belongs_to :bank
  
  def deposit(amount)
    self.balance += amount
    save
  end

  def withdraw(amount)
    self.balance -= amount
    save
  end

  def transfer(amount, other_account)
    self.withdraw(amount)
    other_account.deposit(amount)
  end

end
