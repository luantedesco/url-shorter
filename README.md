# Gerar o arquivo README.md diretamente para download sem depender de conversão

readme_content = """# 🔗 URL Shorter

Um encurtador de URLs simples desenvolvido em **Ruby**, utilizando **Rack/Sinatra** e **SQLite** como banco de dados.  
O objetivo deste projeto foi **aprender e praticar conceitos de Ruby, MVC, serviços e banco de dados**.

---

## 🚀 Funcionalidades

- Encurtar URLs longas em códigos curtos únicos.
- Redirecionar URLs curtas para o endereço original.
- Normalizar URLs (adicionando `http://` quando necessário).
- Interface simples em **HTML + CSS**.
- Persistência de dados usando **SQLite**.

---

## 🛠️ Tecnologias utilizadas

- [Ruby](https://www.ruby-lang.org/)
- [Rack](https://rack.github.io/) / [Sinatra](http://sinatrarb.com/)
- [SQLite3](https://www.sqlite.org/)
- HTML / CSS

---

## 📂 Estrutura do projeto

url-shorter/
├── app/
│ ├── controllers/ # Controladores da aplicação
│ ├── models/ # Modelos (Link)
│ ├── services/ # Serviços (gerador de código, normalizador, etc.)
│ └── views/ # Views em ERB
├── db/ # Banco SQLite e migrações
├── public/ # Arquivos estáticos (CSS)
├── config.ru # Arquivo para inicializar o Rack
├── Gemfile # Dependências
└── README.md # Documentação

---

## ▶️ Como rodar o projeto

### 1. Clonar o repositório

```bash
git clone https://github.com/luantedesco/url-shorter.git
cd url-shorter
```

### 2. Instalar dependências

bundle install

### 3. Criar e popular o banco de dados

ruby db/migrate.rb
ruby db/seed.rb # opcional

### 4. Rodar a aplicação

rackup

A aplicação ficará disponível em:
👉 http://localhost:9292

## 📖 Exemplo de uso

Abra a aplicação.

Insira uma URL longa no formulário.

Receba um link encurtado no formato:

http://localhost:9292/abc123

Ao acessar o link curto, você será redirecionado para a URL original.

## 🎯 Objetivo

Este projeto foi feito como aprendizado, com foco em:

Estrutura MVC em Ruby.

Criação de serviços para separar responsabilidades.

Integração com banco de dados.

Construção de uma aplicação web simples com Rack/Sinatra.

## 📜 Licença

Este projeto foi feito para estudo e aprendizado pessoal.
Sinta-se à vontade para usar como referência ou ponto de partida! 🚀
