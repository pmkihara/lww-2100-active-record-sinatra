require_relative 'config/application'
require 'sinatra'
require 'sinatra/reloader'
require 'sinatra/activerecord'
require 'pry-byebug' # permite debuggar usando o binding.pry

# http://localhost:4567
get '/' do
  @restaurants = Restaurant.all # encontra todos os restaurantes
  erb :index # renderiza o arquivo views/index.erb
end

# http://localhost:4567/restaurant/2
get '/restaurants/:id' do
  id = params['id'] # Pega o :id que está na url
  @restaurant = Restaurant.find(id) # encontra o restaurante pelo id
  erb :show # renderiza o arquivo show.erb
end

# Rota para receber os dados do formulário
post '/restaurants' do
  # params = {"name"=>"Méqui", "city"=>"São Paulo"} (informação que o usuário preencheu)
  restaurant = Restaurant.new(params)
  restaurant.save
  redirect '/' # após salvar, redireciona para o http://localhost:4567
end
