programa
{
		inclua biblioteca Tipos --> t
		inclua biblioteca Util --> u
		inclua biblioteca Texto --> tx

		//constantes globais
		const inteiro TIPO_PLANTA = 1
		const inteiro TIPO_FOGO = 2
		const inteiro TIPO_AGUA = 3
		const inteiro TIPO_ELETRICO = 4
		const inteiro TIPO_PSIQUICO = 5
		const inteiro TIPO_INSETO = 6
	
		//variaveis globais
		inteiro porcentagem = u.sorteia(0, 100)
		logico selecionado = verdadeiro
		inteiro acao = 0
		inteiro pokemon_selecionado = 0
		inteiro habilidade 
		inteiro vidaTreinador[6]
		inteiro vidaJog[6]
		inteiro pokemonAtualDoInimigo = 0
		
		//vetores globais
		cadeia timeTreinador[6]
		cadeia meuTime[6] = {"Charizard", "Blastoise", "Venusaur", "Alakazam", "Jolteon", "Beedrill"}
		inteiro timeJogador[6]
		cadeia treinadores[3] = {"Red" , "Gary", "Ash" }
	
		//lista(s) global(is)
		cadeia habTexto[18][4] = 
		{//lista para definir as habildades dos pokemons, tipagem, vantagem e desvantagem, etc
			{"Pó Sonífero"     , "Dia Ensolarado"  , "Raio Solar"            , "Folha Gilete"},//Venusaur
			{"Folha Gilete"    , "Tela de Luz"     , "Semente de Sanguessuga", "Síntese"},//Meganium
			{"Giga Dreno"      , "Lâmina de Folha" , "Poder Oculto"          , "Substituto"},//Sceptile
			
			{"Lança-chamas"    , "Voar"            , "Garra de Dragão"       , "Asa de Aço"},//Charizard
			{"Explosão de Fogo", "Poder Oculto"    , "Terremoto"             , "Soco Elétrico"},//typhlosion
			{"Chute Flamejante", "Ás dos Ares"     , "Soco Empoderador"      , "Superaquecer"},//blaziken
			
			{"Surfar"          , "Bomba Hídrica"   , "Raio Congelante"       , "Envenenamento"},//blastoise
			{"Retorno"         , "Mordida"         , "Cauda de Ferro"        , "Cascata"},//feraligatr
			{"Quebra-Tijolo"   , "Surfar"          , "Terremoto"             , "Raio Congelante"},//swampert
			
			{"Relâmpago"       , "Onda de Choque"  , "Chute Duplo"           , "Ataque Rápido"},//jolteon
			{"Esfera Elétrica" , "Raio de Confusão", "Pedra Brilho"          , "Soco Elétrico"},//ampharos
			{"Relâmpago"       , "Poder Oculto"    , "Mastigar"              , "Empurrão"},//Manetric
			
			{"Cura"            , "Psiquico"        , "Psico-raio"            , "Mente Calma"},//Alakazam
			{"Psiquico"        , "Hiper Raio"      , "Bola Sombria"          , "Cabeçada"},//Espeon
			{"Psiquico"        , "Visão do Futuro" , "Mente Calma"           , "Relâmpago"},//Gardevoir
			
			{"Agulha Dupla"    , "Giga Dreno"      , "Hiper Raio"            , "Ás dos Ares"},//Beedrill	
			{"Esporo"          , "Pó Paralizante"  , "Pancada Corporal"      , "Mega Dreno"},//Parasect
			{"Descançar"       , "Mega Chifre"     , "Falar Dormindo"        , "Arremesso Sísmico"} //Herazcross
		}

		inteiro habDano[18][4] =
		{
			{0, 0, 120, 90},
			{90, 0, 75, 0},
			{75, 90, 60, 0},
			{90, 90, 80, 70},
			{0, 60 ,100 ,75 },//o primeiro atk deixa o pokemon do cara com metade do hp
			{75, 90, 75, 150},
			{90, 110, 65, 0},
			{100, 60, 100, 80},
			{75, 90, 100, 65},
			{90, 40, 60, 40},
			{80, 65, 60, 75},
			{90, 60, 70, 80},
			{0, 90, 65, 0},
			{90, 150, 80, 70},
			{90, 120, 0, 90},
			{50, 75, 150, 90},
			{0, 0, 85, 75},
			{0, 120, 0, 90}
		}

		cadeia pokemon[6][3] = 
		{
			{"Venusaur", "Meganium","Sceptile"},
			{"Charizard", "Typhlosion", "Blaziken"},
			{"Blastoise", "Feraligatr", "Swampert"},
			{"Jolteon", "Ampharos", "Manetric"},
			{"Alakazam", "Espeon",  "Gardevoir"},
			{"Beedrill", "Parasect",  "Heracross"}
		}

		inteiro tiposPokemon[6][3] = 
		{
			{1, 1, 1},//planta
			{2, 2, 2},//fogo
			{3, 3, 3},//água
			{4, 4, 4},//eletrico
			{5, 5, 5},//psiquico
			{6, 6, 6}//inseto
			
		}// charizard, heracross e swampert possuem numeros diferentes devido à sua dupla tipagem

		cadeia Hab [18][1] = 
		{
			{"Venusaur"},
			{"Meganium"},
			{"Sceptile"},
			{"Charizard"},
			{"Typhlosion"},
			{"Blaziken"},
			{"Blastoise"},
			{"Feraligatr"},
			{"Swampert"},
			{"Jolteon"},
			{"Ampharos"},
			{"Manetric"},
			{"Alakazam"},
			{"Espeon"},
			{"Gardevoir"},
			{"Beedrill"},
			{"Parasect"},
			{"Heracross"}

		}

		inteiro Hp[18][1] = 
		{
			{364},
			{364},
			{344},
			{360},
			{360},
			{364},
			{362},
			{374},
			{404},
			{334},
			{384},
			{344},
			{314},
			{334},
			{340},
			{334},
			{324},
			{364}
		}
	
		funcao inicio()
		{//função inicio (o famoso arroz com feijão)
			abertura()
			historia(1)
			nome()
			timeTreinadorinadores()
			vida()
			batalha()
		}

		funcao abertura()
		{
			escreva("                                                                                          ██                                                                           \n")
			escreva("                                                                                       █████                                                                          \n")
			escreva("                                                                                      ████  ██                                                                         \n")
			escreva("                                                                                     ███      ██                                                                       \n")
			escreva("                                                                                   ████     ████                                                                       \n")
			escreva("                                                                ██████████        ████   ███                █████████                                                  \n")
			escreva("                          ████████████████                ██████████████████    ██████████        █████████████     ██                                                \n ")
			escreva("                      ██████             ████         █████       █████    ███   ██████████████  █████      ███     ██        ███████████                              \n")
			escreva("                  █████                     ███       ████         ███       ██████           ███████        █      ██        ████      █████ ███                     \n")
			escreva("               ████                         ███      ███████      █          ███               █████        █      ██        ██████       ██████████████              \n")
			escreva("              ██████                          ██      ███████               ████     ██████    ██████        █       ██       ██████        ████       ██              \n")
			escreva("               ██████              █████      ██         ████              ████     █   █    ███████                 ██ ████████████        ███       ██              \n")
			escreva("                 █████             ██  ██     ██  ███████████            ███ ██    ██ ██   █████████                 ████         ███       ███       ██               \n")
			escreva("                  ████████          █   █     ████          ██         ███   ██     ██    ██    ████                ███   █         ██       ██      ██                \n")
			escreva("                   ████████         ██ ██    ███    █        ██          ██████                   ████             ███   ███        ██       █      ███                \n")
			escreva("                   ██ █████         ██    ████    ██     █   ██              ██                 ███      █        ██    ████████   ██              ██                \n")
			escreva("                        █████             ████     ███████    ██               ███            █████      ██    █   █       ████     ██             ██                  \n")
			escreva("                        ██████          █████       █████     ██    ████         ██████████████████      ███  ██   █                ██  █          ██                  \n")
			escreva("                         █████         ██████                ██     ███████           ██████  ████       ████████  ██             ██    █         ██                   \n")
			escreva("                          █████        ███████              ███     ███████████       ███     ███████████████████   ███         ███     █        ███                   \n")
			escreva("                           █████        ███████            ███      ██   ██████████   ███      ██████████████████     ████████████      █        ██                    \n")
			escreva("                            █████       █████████       ███████     ██       ████████████                 ██ ██████     ██████████     ██       ██                     \n")
			escreva("                            ██████       ██  ████████████ ████████████           ████████                    █████████████    ███████████       ██                    \n")
			escreva("                             ██████      ██    ███████     ██████                    ███                          ████████    ███████████      ██                      \n")
			escreva("                              █████      ███                                                                                         █████    ███                      \n")
			escreva("                               █████ ███████                                   PORTUGOL VERSION                                       ███████████                       \n")
			escreva("                                █████████                                                                                               ███████                        \n")
			escreva("                                ███")                         
			escreva_devagar("\n\n          	                        				  PRESSIONE ENTER PARA JOGAR!",35)
		
			cadeia tecla
			leia(tecla)
			limpa()
		}
		
		funcao escolhas()
		{//Aqui é onde a brincadeira começa. Nessa funcao, ocorre a montagem do seu time
			escreva_devagar("Hora de montar o seu time!\n\n", 30)
			u.aguarde(1000)
			limpa()
	
			cadeia tiposTexto[6] = {"Planta" , "Fogo" , "Agua", "Eletrico" , "Psiquico" , "Inseto"}
			inteiro tipagem[6] = {1, 2, 3, 4, 5, 6}
	
	   
			inteiro Pokemons 
			para (inteiro gen = 0; gen < 6; gen++)
			{
			escreva_devagar("==== Tipo " +  (tiposTexto[gen])  + " ====\n" + "Pokémons disponíveis:\n", 20)
			
				para (inteiro i = 0; i < 3; i++)
				{
					escreva_devagar("["+ (i + 1) + "] - " + pokemon[gen][i] + "\n",  20)
				}
	
				inteiro Pokemon = 0
				faca
				{
					escreva_devagar("=====================\n"+"Escolha o seu Pokémon deste tipo (1-3): ", 20)
					leia(Pokemons)
					
	
					se (Pokemons < 1 ou Pokemons > 3)
					{
						escreva("Escolha inválida. Por favor, tente novamente.\n")
					}
				} enquanto (Pokemons < 1 ou Pokemons > 3)

			meuTime[gen] = pokemon[gen][Pokemons - 1]
			escreva_devagar("Você escolheu: " + meuTime[gen] + "\n", 5)
			u.aguarde(1000)
			limpa()
			}
			
			escreva("\nParabéns, você montou seu time Pokémon!\n\n")
			limpa()
		}

		funcao timeTreinadorinadores()
		{//essa função simplesmente sorteia o time dos oponentes
			para(inteiro i=0; i < 6; i++){
				
				timeTreinador[i] = pokemon[u.sorteia(0,5)][u.sorteia(0,2)]
			}
		}
	    
		funcao dialogo_batalha()
		{
			cadeia treinador_aleatorio = treinadores[u.sorteia(0,2)]
	
		 	escreva_devagar("Você lutará com o treinador "+treinador_aleatorio+"!\nHora de batalhar!\n", 40)
		 	limpa()
		 	escreva("Você lutará contra o Pokemon" + timeTreinador[0],40)
		 	batalha()
		}
	
		funcao batalha()
		{

			logico pararBatalha = falso
			real dano = 0
			inteiro t = 0
			
			logico loop = verdadeiro

			enquanto(pararBatalha == falso){

				enquanto(loop)
				{
					mochila()
					loop = falso
				}

				se(vidaTreinador[5] <= 0)
				{
					escreva_devagar("Você derrotou todos os Pokemons do treinador!",35)
					pararBatalha = verdadeiro
					u.aguarde(1000)
					limpa()
					pare		
				}
				
				se(vidaTreinador[pokemonAtualDoInimigo] <= 0)
					{
						escreva_devagar("Você derrotou o "+ timeTreinador[pokemonAtualDoInimigo] +"!",50)
						limpa()
						escreva_devagar("Você ira lutar contra o Pokemon" + timeTreinador[0],40)
						u.aguarde(1000)
						pokemonAtualDoInimigo++
					}

				escreva("\n================\n1 - Atacar\n2 - Pokémon\n================\nQual ação você gostaria de executar? ")
				leia(acao)

				se(acao == 1)
				{
					para(inteiro i=0; i < 18; i++)
					{
						se(vidaJog[pokemon_selecionado] > 0 ){
							se(meuTime[pokemon_selecionado] == Hab[i][0])
							{
								para(inteiro k=0; k < 4; k++)
								{
									escreva("[ ", k ," ] ",habTexto[i][k],"\n")			
								}
										
								leia(habilidade)

								//1° qual o tipo do pokemon inimigo
								cadeia nomePokemonInimigo = timeTreinador[pokemonAtualDoInimigo]
								inteiro tipoPokemonInimigo = qualTipoDestePokemon(nomePokemonInimigo)

								cadeia nomeMeuPokemon = Hab[i][0]
								inteiro tipoMeuPokemon = qualTipoDestePokemon(nomeMeuPokemon)
																
								dano = habDano[i][habilidade]

								dano = dano * potencializadorDeDanos(tipoMeuPokemon, tipoPokemonInimigo)						
			
								escolha(habilidade)
								{
									caso 0: escreva("Você deu um dano de ", dano ,"!\n")
									vidaTreinador[pokemonAtualDoInimigo] -= dano
									pare
											
									caso 1: escreva("Você deu um dano de ", dano ,"!\n")
									vidaTreinador[pokemonAtualDoInimigo] -= dano
									pare
											
									caso 2: escreva("Você deu um dano de ", dano ,"!\n")
									vidaTreinador[pokemonAtualDoInimigo] -= dano
									pare
											
									caso 3: escreva("Você deu um dano de ", dano ,"!\n")
									vidaTreinador[pokemonAtualDoInimigo] -= dano
									pare
											
									caso contrario: escreva("Você não selecionou nenhum movimento existente!")
									pare	
								}	
								
								danoInimigo()
							}		
						}senao
						{
							danoInimigo()	
						}
					}
				}
				se(acao ==2)
				{
					mochila()
				}

			}			
	}

	funcao inteiro qualTipoDestePokemon(cadeia nomePokemon){
		
		inteiro tipoPokemonAtual = 0

		para(inteiro k=0; k < 6; k++){
			para(inteiro l=0; l < 3; l++){

				se(pokemon[k][l] == nomePokemon){

					tipoPokemonAtual = tiposPokemon[k][l]

					se(tipoPokemonAtual == 1)
					{
						tipoPokemonAtual = TIPO_PLANTA
					} senao se(tipoPokemonAtual == 2)
							{
							tipoPokemonAtual = TIPO_FOGO
					} senao se(tipoPokemonAtual == 3)
							{
							tipoPokemonAtual = TIPO_AGUA
					} senao se(tipoPokemonAtual == 4)
							{
							tipoPokemonAtual = TIPO_ELETRICO
					} senao se(tipoPokemonAtual == 5)
							{
							tipoPokemonAtual = TIPO_PSIQUICO
					} senao se(tipoPokemonAtual == 6)
							{
							tipoPokemonAtual = TIPO_INSETO
					}
					
				}

			}
		}

		retorne tipoPokemonAtual
	}

	//SISTEMA DE FRAQUEZAS
	
	funcao real potencializadorDeDanos(inteiro tipoMeuPokemon, inteiro tipoPokemonInimigo)
	{
		real multiplicadorDano = 1
		
		//Essas condicões potencializam os dados de acordo com os tipos
		se(tipoMeuPokemon == TIPO_INSETO e tipoPokemonInimigo == TIPO_PSIQUICO ){
			
			multiplicadorDano = 1.5
			
		} senao se(tipoMeuPokemon == TIPO_AGUA e tipoPokemonInimigo == TIPO_FOGO ){
			
			multiplicadorDano = 1.5

		}senao se(tipoMeuPokemon == TIPO_FOGO e tipoPokemonInimigo == TIPO_PLANTA ou tipoMeuPokemon == TIPO_FOGO e tipoPokemonInimigo == TIPO_INSETO ){
			
			multiplicadorDano = 1.5

		} senao se(tipoMeuPokemon == TIPO_PLANTA e tipoPokemonInimigo == TIPO_AGUA ){
			
			multiplicadorDano = 1.5

		} senao se(tipoMeuPokemon == TIPO_ELETRICO e tipoPokemonInimigo == TIPO_AGUA ){
			
			multiplicadorDano = 1.5

		} senao se(tipoMeuPokemon == TIPO_PSIQUICO e tipoPokemonInimigo == TIPO_PLANTA){//nossa vantagem acaba aqui
			
			multiplicadorDano = 1.5
		}senao se(tipoPokemonInimigo == TIPO_AGUA e tipoMeuPokemon == TIPO_FOGO ){
			
			multiplicadorDano = 0.5

		}senao se(tipoPokemonInimigo == TIPO_FOGO e tipoMeuPokemon == TIPO_PLANTA ou tipoPokemonInimigo == TIPO_FOGO e tipoMeuPokemon == TIPO_INSETO ){
			
			multiplicadorDano = 0.5

		} senao se(tipoPokemonInimigo == TIPO_PLANTA e tipoMeuPokemon == TIPO_AGUA ){
			
			multiplicadorDano = 1.5

		} senao se(tipoPokemonInimigo == TIPO_ELETRICO e tipoMeuPokemon == TIPO_AGUA ){
			
			multiplicadorDano = 0.5

		} senao se(tipoPokemonInimigo == TIPO_PSIQUICO e tipoMeuPokemon == TIPO_PLANTA){
			
			multiplicadorDano = 0.5
			
		} senao se(tipoPokemonInimigo == TIPO_INSETO e tipoPokemonInimigo == TIPO_PSIQUICO){
			
			multiplicadorDano = 0.5
		}
		
		retorne multiplicadorDano
	}
	
		funcao danoInimigo()
		{

			inteiro dano = 0
			inteiro p = 0
			inteiro j = 0

			//1° qual o tipo do pokemon inimigo
			cadeia nomePokemonInimigo = timeTreinador[pokemonAtualDoInimigo]
			inteiro tipoPokemonInimigo = qualTipoDestePokemon(nomePokemonInimigo)

			cadeia nomeMeuPokemon
			
			para(inteiro i=0; i < 18; i++)
			{
				se(timeTreinador[j] == Hab[i][0])
				{
					nomeMeuPokemon = Hab[i][0]
					
					dano = habDano[i][u.sorteia(0,3)]
					dano = dano * potencializadorDeDanos(qualTipoDestePokemon(nomeMeuPokemon), tipoPokemonInimigo)												
				}
			}

			vidaJog[pokemon_selecionado] -= dano
			
			se(vidaJog[pokemon_selecionado] <= 0 )
			{
				escreva("O seu pokemon recebeu um dano que acabou com toda a sua vida!\n")
			}senao
			{
				escreva_devagar("O seu pokemon recebeu um dano de "+dano+"!\n", 40)
			}
			se(vidaJog[p] <= 0)
			{			
				escreva_devagar(meuTime[pokemon_selecionado] + " morreu!\nEscolha outro pokemon!\n", 45)
				mochila()
				p++
			}
		}
	
		funcao escreva_devagar(cadeia texto, inteiro velocidade)
		{ //uma espécie de "escreva()" porém pausadamente. 
								
				caracter letra
	
				para(inteiro i = 0 ; i < tx.numero_caracteres(texto) ; i++){ //repete enquanto a frase inteiro não for escrita.
		
				
					letra = tx.obter_caracter(texto, i) //obtem o caracter da frase.
					escreva(letra)
				
					se(letra == ' ')
					{
						u.aguarde(0)
						}senao 
						se (letra == ',' ou letra == ':' ou letra == ';')
						{
							u.aguarde(velocidade * 3)
						}senao 
						se (letra == '.' ou letra == '!' ou letra == '?')
						{
							u.aguarde(velocidade * 5)
						}senao
					{
						u.aguarde(velocidade)
				}
			}
		}
		
		funcao mochila()
		{
	
			escreva("================\n")
			escreva("-   Seu Time   -\n")
			escreva("================\n")

			
			para(inteiro i=0; i < 6; i++)
			{
				escreva("[", i	 ,"] - ",meuTime[i] , "\n" )
			}
			
	
			escreva("================\nQue Pokémon você deseja utilizar? ")
			leia(pokemon_selecionado)

			se(meuTime[pokemon_selecionado] == Hab[pokemonAtualDoInimigo][0])
			{
				se(Hp[pokemonAtualDoInimigo][0] > 0)
				{
					
	
					enquanto(selecionado ==  verdadeiro )
					{
				     	escolha(pokemon_selecionado)
				     	{
			
							caso 0: 
								escreva("Você selecionou: ", meuTime[pokemon_selecionado])
								selecionado = falso
								pare
								
							caso 1: 
								escreva("Você selecionou: ", meuTime[pokemon_selecionado])
								selecionado = falso
								pare
								
							caso 2:
								escreva("Você selecionou: ", meuTime[pokemon_selecionado])
								selecionado = falso
								pare
								
							caso 3: 
								escreva("Você selecionou: ", meuTime[pokemon_selecionado])
								selecionado = falso
								pare
								
							caso 4: 
								escreva("Você selecionou: ", meuTime[pokemon_selecionado])
								selecionado = falso
								pare
		
							caso 5: 
								escreva("Você selecionou: ", meuTime[pokemon_selecionado])
								selecionado = falso
								pare
								
							caso contrario: 
								
				     			escreva("Pokémon inválido! Tente novamente.")
				     			limpa()
				     			batalha()
								pare
				     	}			
					}
				}
				senao
				{
					escreva("Digite novamente!")
				}
			}
	
		}

		funcao vida()
		{
			logico loop = falso
			
			para(inteiro k=0; k < 6; k++)
			{
				para(inteiro i=0; i < 18; i++)
				{
					se(timeTreinador[k] == Hab[i][0] )
					{
						vidaTreinador[k] = Hp[i][0]
						pare
					}
				}
			}
			
			enquanto(loop == falso)
			{
				para(inteiro i=0; i < 18; i++)
				{
					para(inteiro l=0; l < 6; l++)
					{
						se(meuTime[l] == Hab[i][0] )
						{
							vidaJog[l] = Hp[i][0]
						}se(l == 5)
						{
							loop = verdadeiro	
						}
					}
				}
			}
		}

		funcao nome()
		 {
		        cadeia usuario
		
		            escreva("Qual o seu nome? ")
		            leia(usuario)
		            limpa()
		
		            se (usuario == "")
		            {
		                escreva("Nome inválido! Digite algo diferente de vazio.")
		            }senao
		            {
		            	limpa()
		            }
		            se(usuario == "Ney" ou usuario == "Neymar" ou usuario == "ney" ou usuario == "neymar"){
		
		               escreva("Professor Carvalho chama você pra um x1 contra um Cinderace. Boa sorte, mano. Foi um prazer te conhecer.")
		            }
		        }

		funcao historia(inteiro parte )
		{
			inteiro primeiraOpcao
			cadeia passar
			escolha(parte)
			{		
				caso 1:
					escreva_devagar("Você estava a jogar Pokémon no seu GameBoy, quando viu algo diferente no Centro Pokémon:\numa porta do lado do PC. “O que é isso?”, perguntou silenciosamente a si mesmo. “Será que\ncomprei o cartucho certo? O cara do camelô disse que era original...” A dúvida dividiu\nsua mente em duas: entro na porta ou pego o outro cartucho?", 35)
					escreva_devagar("\nO que você vai fazer?\n[ 1 ] - entrar na sala\n[ 2 ] - usar um cartucho diferente\n ", 35)
					leia(primeiraOpcao)

					se(primeiraOpcao == 1)
					{
						escreva_devagar("Ok, lá vamos nós. ", 35)
						limpa()
						u.aguarde(500)
						escreva_devagar(". . .", 100)
						limpa()
						u.aguarde(500)
						escreva_devagar("Ao entrar na porta, você sente um formigamento não muito legal e desmaiou.\nAlguns momentos depois, você acorda numa sala esbranquiçada. Nessa sala,\num silêncio ensurdecedor, que é repentinamente cerrado por um som de passos\nse aproximando. Era o Professor Carvalho!", 30)
						escreva_devagar(" Carvalho te cumprimentou e começou\na explicar sobre o mundo Pokémon e o que pode-se encontrar nele. Até que ele te pergunta:\n", 40)
						nome()
						limpa()
						u.aguarde(500)
						escreva_devagar(". . .", 100)
						u.aguarde(500)
						limpa()
						escreva_devagar("Depois de você informar seu nome, ele se despede e você sente o mesmo formigamento de novo.\nQuando acordou, você estava no quarto de Red, o mesmo querto onde o Pokemon Fire Red começa.\nVocê tenrou sair da cidade, como de costume. mas o Profº Carvalho te impede, como sempre.\nQuando chegaram ao laboratório, Profº Carvalho não te deu a opção de escolher 3 iniciais.\nAo invêés disso, ele disse que se quisesse sair daquele mundo, teria que derrrotar o campeão da ,\nElite dos 4, Gary (seu neto). Mas, como sabia que seu tempo era curto, para te ajudar,\nProfº Carvalho logou no próprio PC e te deu a oportunidade de escolher 3 pokémon de cada tipo\n(Pressione enter para continuar).", 30)
						leia(passar)
						limpa()
						u.aguarde(500)
						escreva_devagar(". . .", 100)
						limpa()
						u.aguarde(500)
						escolhas()	
						timeTreinadorinadores()
						vida()
						dialogo_batalha()	
						batalha()
						
					}senao
					{
						se(primeiraOpcao == 2)
						{
							escreva_devagar("Ok então... o jogo acabou... o que você esperava?", 40)
						}
					}
					pare
				caso contrario:
			}
		}
			
}
