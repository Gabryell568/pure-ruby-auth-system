require_relative '../model/user'

class AuthController
  def menu
    loop do 
      puts "=== MENU PRINCIPAL ==="
      puts "1- Cadastrar novo usuario"
      puts "2 - Realizar login"
      puts "3 - sair do programa"

      print "escolha uma opção"

      opcao = gets.chomp

      case opcao

      when "1"
          realize_sing_up
      when "2"
        realize_sing_in
      when "3"
        puts "Saindo do programa"
        break
      else 
          puts "opcão invalida! tente novamente \n\n"
      end
    end
  end

  def realize_sign_up
    print "digite seu email"

    input_email = gets.chomp

    print "digite sua senha"

    input_password = gets.chomp

    existing_user = User.find_by_email(input_email)

    if existing_user
      puts "erro: usuario já cadastrado"
    else 
      User.create(input_email, input_password)
      puts "usuario registrado com sucesso"
    end
  end  

    def realize_sign_in

      print "digite seu email"

      input_email = gets.chomp

      print "digite sua senha"

      input_password = gets.chomp

      user = User.find_by_email(input_email)

      if user && user.password_valid?(input_password)
        puts "acesso liberado"
      else
        puts "acesso negado"
      end
  end
end


require_relative '../model/user'

class AuthController
  def menu
    loop do
      puts "=== MENU PRINCIPAL ==="
      puts "1 - Cadastrar novo usuario"
      puts "2 - Realizar login"
      puts "3 - sair do programa"
      
      print "escolha uma opção: "
      opcao = gets.chomp

      case opcao
      when "1"
        realize_sign_up
      when "2"
        realize_sign_in
      when "3"
        puts "Saindo do programa"
        break
      else
        puts "opção invalida! tente novamente \n\n"
      end
    end
  end

  def realize_sign_up
    print "digite seu email: "
    input_email = gets.chomp

    print "digite sua senha: "
    input_password = gets.chomp

    existing_user = User.find_by_email(input_email)

    if existing_user
      puts "erro: usuario já cadastrado"
    else
      User.create(input_email, input_password)
      puts "usuario registrado com sucesso"
    end
  end

  def realize_sign_in
    print "digite seu email: "
    input_email = gets.chomp

    print "digite sua senha: "
    input_password = gets.chomp

    user = User.find_by_email(input_email)

    if user && user.password_valid?(input_password)
      puts "acesso liberado"
    else
      puts "acesso negado"
    end
  end
end