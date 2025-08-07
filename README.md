# Sinatra with Active Record

## Jornadas do usuário
- Eu como usuário posso listar todos os restaurantes
- Eu como usuário posso ver os detalhes de um restaurante
- Eu como usuário posso criar um restaurante

## Instalação
1. Rode o comando `bundle install` para instalar as dependências
2. Rode o comando `rake db:create` para criar o banco de dados
3. Rode o comando `rake db:migrate` para rodar as migrations
4. Rode o comando `rake db:seed` para popular o banco de dados com dados iniciais
5. Rode o comando `ruby app.rb` para iniciar o servidor
6. Acesse `http://localhost:4567` no seu navegador

## Schema do banco de dados:
- Tabela `restaurants`
  - `id`
  - `name`
  - `city`
  - `created_at`
  - `updated_at`

## Pseudocódigo para o livecode
1. Estruturar o banco de dados
2. Criar o model
3. Popular o banco de dados
4. Acessar a rota `GET /`
5. Substituir a string por uma view erb
6. Listar todos os restaurantes
  - Configurar a rota (por exempplo `GET /`)
  - Pegar todos os restaurantes e guardar numa variável para enviar à view
  - Fazer a view em erb
7. Mostrar os detalhes de um restaurante
  - Configurar a rota (por exemplo `GET restaurants/3`)
  - Achar o restaurante com id que está na url (dentro dos parâmetros da requisição)
  - Fazer a view
8. Criar um restaurante novo
  - Configurar a rota para enviar o formulário (por exemplo `POST restaurants`)
  - Adicionar um formulário na página de index, por exemplo:
    ```html
    <form action="/restaurants" method="post">
      <label for="name">Name</label>
      <input type="text" name="name" id="name">
      <label for="city">City</label>
      <input type="text" name="city" id="city">
      <input type="submit">
    </form>
    ```
  - Receber o formulário e criar o restaurante com os dados do formulário
  - Ao terminar de salvar, redirecionar para o index com todos os restaurantes
