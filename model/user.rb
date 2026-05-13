require 'json'
require 'bcrypt'

class User
  attr_accessor :id, :email, :password_hash

  def initialize(id, email, password_hash)
    @id = id
    @email = email
    @password_hash = password_hash
  end

  def self.file_read
    file = File.read('database/users.json')
    JSON.parse(file)
  end

  def self.file_write(users)
    File.write('database/users.json', JSON.pretty_generate(users))
  end

  def self.find_by_email(email)
    users = file_read
    user_hash = users.find {|user| user['email'] == email}

    return nil if user_hash.nil?

    User.new(
      user_hash['id'],
      user_hash['email'],
      user_hash['password_hash']
    )

    end

    def self.create(email, password)
      users = file_read
      id = users.length + 1 
      password_hash = BCrypt::Password.create(password)
      user = User.new(id,email, password_hash)
      users << { 'id' => user.id, 'email' => user.email, 'password_hash' => user.password_hash }
      file_write(users)
      user
    end

    def password_valid?(password)
      BCrypt::Password.new(password_hash) == password
    end



end