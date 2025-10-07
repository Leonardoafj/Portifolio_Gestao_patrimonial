require 'sinatra'
require 'sinatra/reloader' if development?
require 'sass'


set :views, 'views'
set :public_folder, 'public'

get '/css/:name.css' do
  scss :"../assets/stylesheets/#{params[:name]}"
end


get '/' do
  erb :index
end

get '/tela_de_consulta' do
  erb :tela_de_consulta
end

get '/perfil_usuario' do
  erb :perfil_usuario
end

get '/movimentacoes' do
  erb :movimentacoes
end

get '/notas_fiscais' do
  erb :notas_fiscais
end

get '/cadastro_itens' do
  erb :cadastro_itens
end