if defined?(BetterErrors)
  # Permite conexões de qualquer IP (necessário para Docker)
  BetterErrors::Middleware.allow_ip! "0.0.0.0/0"
  
  # Ou especificamente da sua rede Docker
  # BetterErrors::Middleware.allow_ip! "172.16.0.0/12"
end
