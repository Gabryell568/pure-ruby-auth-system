# Pure Ruby Auth System (v1.0.0)

Este é um sistema de autenticação de backend construído inteiramente em **Ruby Puro**, sem a utilização de frameworks (como Rails ou Sinatra). O projeto foi desenvolvido com foco em estudos arquiteturais e segurança de dados.

## 🛠️ Arquitetura e Tecnologias
- **Padrão Arquitetural:** MVC (Model-View-Controller) simplificado para isolamento de responsabilidades.
- **Persistência de Dados:** Arquivo flat estruturado em formato `JSON` (`database/users.json`).
- **Segurança:** Criptografia de mão única de nível profissional utilizando a biblioteca **BCrypt**.

## 🚀 Como Executar o Projeto

1. Certifique-se de ter o Ruby instalado em sua máquina.
2. Instale as dependências do projeto através do gerenciador de pacotes:
   ```bash
   bundle install
   ```
3. Inicie o sistema interativo via terminal:
   ```bash
   ruby app.rb
   ```
