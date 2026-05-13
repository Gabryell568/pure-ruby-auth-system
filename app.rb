require 'bundler/setup'
require_relative 'controller/auth_controller'

# Inicializa o cérebro do sistema (Controller)
system_auth = AuthController.new

# Executa o menu para o usuário interagir
system_auth.menu
