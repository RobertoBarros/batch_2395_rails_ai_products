# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
if Rails.env.development?
  Product.destroy_all
  User.destroy_all
end

products = [
  {
    name: "Sofá de 3 Lugares",
    description: "Sofá confortável de três lugares com estrutura reforçada, assento macio e revestimento em tecido resistente. Ideal para compor salas de estar e ambientes de convivência.",
    price: 1899.90
  },
  {
    name: "Poltrona de Leitura",
    description: "Poltrona estofada com encosto confortável e braços largos, indicada para criar um espaço agradável de leitura ou descanso na sala, escritório ou quarto.",
    price: 749.90
  },
  {
    name: "Mesa de Jantar",
    description: "Mesa de jantar com tampo de madeira e estrutura resistente, oferecendo espaço confortável para até seis pessoas. Combina com ambientes modernos e tradicionais.",
    price: 1299.90
  },
  {
    name: "Cadeira de Jantar",
    description: "Cadeira com estrutura de madeira e assento estofado, desenvolvida para proporcionar conforto durante refeições e encontros ao redor da mesa.",
    price: 249.90
  },
  {
    name: "Mesa de Centro",
    description: "Mesa de centro compacta com acabamento amadeirado e design minimalista, ideal para apoiar livros, controles, bebidas e objetos decorativos na sala.",
    price: 399.90
  },
  {
    name: "Mesa Lateral",
    description: "Mesa lateral pequena e versátil para ser posicionada ao lado do sofá, poltrona ou cama, oferecendo uma superfície prática para objetos de uso diário.",
    price: 219.90
  },
  {
    name: "Rack para TV",
    description: "Rack para televisão com nichos e compartimentos para organizar aparelhos eletrônicos, controles, livros e objetos decorativos de maneira prática.",
    price: 699.90
  },
  {
    name: "Estante de Madeira",
    description: "Estante com cinco prateleiras espaçosas para organizar livros, plantas, caixas e objetos decorativos em salas, quartos ou escritórios.",
    price: 549.90
  },
  {
    name: "Escrivaninha",
    description: "Escrivaninha compacta com amplo espaço para notebook, monitor e acessórios, adequada para escritórios domésticos e ambientes de estudo.",
    price: 599.90
  },
  {
    name: "Cadeira de Escritório",
    description: "Cadeira giratória com regulagem de altura, encosto ergonômico e base com rodízios, indicada para longos períodos de trabalho ou estudo.",
    price: 649.90
  },
  {
    name: "Cama de Casal",
    description: "Cama de casal com estrutura reforçada e acabamento moderno, projetada para oferecer estabilidade e conforto para o uso diário.",
    price: 1099.90
  },
  {
    name: "Criado-Mudo",
    description: "Mesa de cabeceira compacta com gaveta e nicho inferior, oferecendo espaço para luminária, livros, celular e pequenos objetos pessoais.",
    price: 299.90
  },
  {
    name: "Guarda-Roupa",
    description: "Guarda-roupa espaçoso com portas, gavetas e divisões internas para organizar roupas, calçados, acessórios e itens pessoais.",
    price: 1799.90
  },
  {
    name: "Cômoda com Gavetas",
    description: "Cômoda com cinco gavetas amplas para armazenar roupas e objetos pessoais, combinando organização, praticidade e acabamento discreto.",
    price: 749.90
  },
  {
    name: "Sapateira",
    description: "Sapateira compacta com diferentes divisórias para manter calçados organizados e protegidos, ocupando pouco espaço no quarto ou corredor.",
    price: 349.90
  },
  {
    name: "Banco de Madeira",
    description: "Banco produzido em madeira resistente com acabamento natural, adequado para cozinhas, varandas, áreas de lazer ou ambientes internos.",
    price: 289.90
  },
  {
    name: "Espelho de Parede",
    description: "Espelho decorativo de tamanho médio com moldura minimalista, indicado para quartos, corredores, banheiros e áreas de entrada.",
    price: 279.90
  },
  {
    name: "Luminária de Mesa",
    description: "Luminária compacta com haste ajustável, proporcionando iluminação direcionada para leitura, estudo ou trabalho em mesas e escrivaninhas.",
    price: 149.90
  },
  {
    name: "Abajur",
    description: "Abajur com base decorativa e cúpula de tecido que proporciona iluminação suave e aconchegante para quartos e salas.",
    price: 189.90
  },
  {
    name: "Tapete para Sala",
    description: "Tapete macio de tamanho médio com acabamento resistente, desenvolvido para trazer conforto e complementar a decoração de salas e quartos.",
    price: 449.90
  },
  {
    name: "Cortina Blackout",
    description: "Cortina com tecido blackout que reduz significativamente a entrada de luz externa, proporcionando maior privacidade e conforto ao ambiente.",
    price: 229.90
  },
  {
    name: "Almofada Decorativa",
    description: "Almofada macia com capa removível e acabamento moderno, ideal para complementar sofás, poltronas, camas e outros espaços de descanso.",
    price: 59.90
  },
  {
    name: "Jogo de Cama",
    description: "Jogo de cama de casal composto por lençol, sobrelençol e fronhas em tecido macio, proporcionando conforto para o uso diário.",
    price: 199.90
  },
  {
    name: "Edredom de Casal",
    description: "Edredom de casal com enchimento macio e tecido agradável ao toque, indicado para manter a cama confortável durante noites mais frias.",
    price: 299.90
  },
  {
    name: "Jogo de Toalhas",
    description: "Conjunto de toalhas de banho e rosto confeccionadas em tecido absorvente e macio, adequado para o uso diário no banheiro.",
    price: 139.90
  },
  {
    name: "Panela de Pressão",
    description: "Panela de pressão resistente com sistema seguro de fechamento, indicada para preparar feijão, carnes, legumes e diversas receitas com maior rapidez.",
    price: 219.90
  },
  {
    name: "Jogo de Panelas",
    description: "Conjunto de panelas de diferentes tamanhos com tampas e cabos resistentes, oferecendo opções para o preparo das principais refeições do dia.",
    price: 499.90
  },
  {
    name: "Frigideira Antiaderente",
    description: "Frigideira com revestimento antiaderente e cabo ergonômico, ideal para preparar ovos, carnes, legumes e refeições rápidas utilizando menos óleo.",
    price: 119.90
  },
  {
    name: "Assadeira Retangular",
    description: "Assadeira retangular resistente a altas temperaturas, indicada para preparar bolos, massas, carnes, legumes e diversas receitas no forno.",
    price: 79.90
  },
  {
    name: "Jogo de Talheres",
    description: "Conjunto de talheres em aço inoxidável composto por garfos, facas e colheres para atender refeições do dia a dia e ocasiões especiais.",
    price: 169.90
  },
  {
    name: "Jogo de Pratos",
    description: "Conjunto de pratos rasos, fundos e de sobremesa com acabamento neutro, adequado para servir diferentes tipos de refeições.",
    price: 249.90
  },
  {
    name: "Conjunto de Copos",
    description: "Conjunto de copos de vidro transparente com formato clássico, adequado para servir água, sucos, refrigerantes e outras bebidas.",
    price: 89.90
  },
  {
    name: "Conjunto de Taças",
    description: "Conjunto de taças de vidro com design elegante e formato versátil, indicado para servir diferentes bebidas durante refeições e encontros.",
    price: 149.90
  },
  {
    name: "Tábua de Corte",
    description: "Tábua resistente com superfície ampla para cortar carnes, legumes, frutas e outros alimentos durante o preparo das refeições.",
    price: 69.90
  },
  {
    name: "Jogo de Facas",
    description: "Conjunto de facas de cozinha com lâminas afiadas em diferentes tamanhos, indicado para cortar, fatiar e preparar diversos tipos de alimentos.",
    price: 189.90
  },
  {
    name: "Escorredor de Louças",
    description: "Escorredor compacto com divisórias para pratos, copos e talheres, facilitando a organização das louças após a lavagem.",
    price: 99.90
  },
  {
    name: "Pote Hermético",
    description: "Pote transparente com fechamento hermético que ajuda a conservar alimentos secos e mantém armários e despensas organizados.",
    price: 39.90
  },
  {
    name: "Garrafa Térmica",
    description: "Garrafa térmica com sistema de conservação de temperatura, adequada para manter café, chá e outras bebidas quentes por várias horas.",
    price: 129.90
  },
  {
    name: "Cesto de Roupa",
    description: "Cesto espaçoso e leve para armazenar e transportar roupas, ajudando a manter quartos, banheiros e lavanderias organizados.",
    price: 89.90
  },
  {
    name: "Varal de Chão",
    description: "Varal dobrável com estrutura resistente e espaço para diversas peças de roupa, podendo ser guardado facilmente quando não estiver em uso.",
    price: 159.90
  },
  {
    name: "Vassoura",
    description: "Vassoura de uso doméstico com cerdas resistentes e cabo longo, indicada para limpeza diária de pisos em diferentes ambientes da casa.",
    price: 34.90
  },
  {
    name: "Balde Multiuso",
    description: "Balde plástico resistente com alça para transporte, adequado para tarefas de limpeza, lavagem de áreas externas e outras atividades domésticas.",
    price: 29.90
  },
  {
    name: "Organizador Multiuso",
    description: "Caixa organizadora com tampa e espaço interno amplo para armazenar documentos, brinquedos, roupas, ferramentas e diversos objetos domésticos.",
    price: 79.90
  },
  {
    name: "Camiseta Básica",
    description: "Camiseta de algodão com corte tradicional e tecido confortável, desenvolvida para o uso diário e fácil combinação com diferentes peças.",
    price: 69.90
  },
  {
    name: "Camisa Social",
    description: "Camisa social de manga longa com modelagem clássica e acabamento discreto, indicada para trabalho, reuniões e ocasiões mais formais.",
    price: 159.90
  },
  {
    name: "Calça Jeans",
    description: "Calça jeans de corte reto confeccionada em tecido resistente e confortável, adequada para diferentes combinações e situações do dia a dia.",
    price: 189.90
  },
  {
    name: "Bermuda de Sarja",
    description: "Bermuda confeccionada em sarja leve e resistente, com modelagem confortável para passeios, viagens e atividades casuais.",
    price: 129.90
  },
  {
    name: "Moletom com Capuz",
    description: "Moletom de manga longa com capuz e bolso frontal, confeccionado em tecido macio para proporcionar conforto em dias de temperatura mais baixa.",
    price: 199.90
  },
  {
    name: "Jaqueta Corta-Vento",
    description: "Jaqueta leve com tecido resistente ao vento e fechamento frontal, indicada para atividades externas e dias de clima ameno.",
    price: 249.90
  },
  {
    name: "Tênis Casual",
    description: "Tênis de estilo casual com solado confortável e acabamento versátil, adequado para caminhadas leves e atividades do cotidiano.",
    price: 299.90
  }
]

products.each do |attributes|
  Product.create!(attributes)
end

User.create(email: "admin@admin.com", password: "123123123")
