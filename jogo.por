programa
{
		inclua biblioteca Tipos --> t
		inclua biblioteca Util --> u
		inclua biblioteca Texto --> tx
	
		//variaveis globais
		inteiro porcentagem = u.sorteia(0, 100)
		logico selecionado = verdadeiro
		inteiro acao = 0
		inteiro pokemon_selecionado = 0
		inteiro habilidade 
		inteiro vidaTre[6]
		inteiro vidaJog[6]
		inteiro j = 0
		
		
		//vetores globais
		cadeia timeTre[6]
		cadeia meuTime[6] = {"Charizard", "Blastoise", "Venusaur", "Alakazam", "Jolteon", "Beedrill"}
		inteiro timeJogador[6]
		cadeia treinadores[3] = {"Red" , "Gary", "Ash" }
		cadeia frasesVitoria[5] = {"Você ganhou, mas foi cagado.", "Ganhou pelo próprio mérito.", "Se não fosse pelo Neymar...", "A Game Freak deixou você ganhar hoje.", "Essa batalha foi Absolute Cinema."}
	
		//lisa(s) global(is)
	
		inteiro fraqueza_e_resistencia[6][2] = //1 - planta, 2 - fogo, 3 - agua, 4- eletrico, 5 - psiquico, 6 - lutador
		{     //fraquezas   resistencias
				{2,  	     1},//planta
				{3,  	     2},//fogo
				{1,  	     3},//agua
				{0,  	     4},//eletrico
				{0,  	     0},//psiquico
				{5,  	     4} //inseto
		}	
	
		cadeia habTexto	[18][4] = 
		{//lista para definir as habildades dos pokemons, tipagem, vantagem e desvantagem, etc
			{"Pó Sonífero", "Dia Ensolarado", "Raio Solar", "Folha Gilete"},//Venusaur
			{"Folha Gilete", "Tela de Luz", "Semente de Sanguessuga", "Síntese"},//Meganium
			{"Giga Dreno", "Lâmina de Folha", "Poder Oculto", "Substituto"},//Sceptile
			{"Lança-chamas", "Voar", "Garra de Dragão", "Asa de Aço"},//Charizard
			{"Explosão de Fogo", "Poder Oculto", "Terremoto", "Soco Elétrico"},//typhlosion
			{"Chute Flamejante", "Ás dos Ares", "Soco Empoderador", "Superaquecer"},//blaziken
			{"Surfar", "Bomba Hídrica", "Raio Congelante", "Envenenamento"},//blastoise
			{"Retorno", "Mordida", "Cauda de Ferro", "Cascata"},//feraligatr
			{"Quebra-Tijolo", "Surfar", "Terremoto", "Raio Congelante"},//swampert
			{"Relâmpago", "Onda de Choque", "Chute Duplo", "Ataque Rápido"},//jolteon
			{"Esfera Elétrica", "Raio de Confusão", "Pedra Brilho", "Soco Elétrico"},//ampharos
			{"Relâmpago", "Poder Oculto", "Mastigar", "Empurrão"},//Manetric
			{"Cura", "Psiquico", "Psicorrayo", "Mente Calma"},//Alakazam
			{"Psiquico", "Hiper Raio", "Bola Sombria", "Cabeçada"},//Espeon
			{"Psiquico", "Visão do Futuro", "Mente Calma", "Relâmpago"},//Gardevoir
			{"Agulha Dupla", "Giga Dreno", "Hiper Raio", "Ás dos Ares"},//Beedrill	
			{"Esporo", "Pó Paralizante", "Pancada Corporal", "Mega Dreno"},//Parasect
			{"Descançar", "Mega Chifre", "Falar Dormindo", "Arremesso Sísmico"} //Herazcross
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
			{7, 2, 2},//fogo
			{3, 3, 8},//água
			{4, 4, 4},//eletrico
			{5, 5, 5},//psiquico
			{6, 6, 9}//inseto
			
		}// charizard, heracross e swampert possuem numeros diferentes devido à sua dupla tipagem

		cadeia Hab [18][1] = 
		{
			{"Venusaur"},
			{"Meganium"},
			{"Scepitle"},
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
			{"Herazcross"}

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
		nome()
		
		
		
		}

		funcao abertura()
		{
		escreva("       _____      _     __                       \n")
		escreva("      |  __ \\    | |   /_/                       \n")
		escreva("      | |__) |__ | | _____ _ __ ___   ___  _ __  \n")
		escreva("      |  ___/ _ \\| |/ / _ \\ '_ ` _ \\ / _ \\| '_ \\ \n")
		escreva("      | |  | (_) |   <  __/ | | | | | (_) | | | |\n")
		escreva("      |_|   \\___/|_|\\_\\___|_| |_| |_|\\___/|_| |_|\n")
		escreva_devagar("				PORTUGOL VERSION\n\n",35)
		escreva_devagar("	Pressione enter para jogar!",35)
		
		cadeia tecla
		leia(tecla)

		limpa()

		}
		
		funcao escolhas()
		{//nessa funcao, ocorre a montagem do seu time

			escreva_devagar("Hora de montar o seu time!\n\n", 30)
			u.aguarde(1000)
			limpa()
	
	        cadeia tiposTexto[6] = {"Planta" , "Fogo" , "Agua", "Eletrico" , "Psiquico" , "Inseto"}
	        inteiro tipagem[6] = {1, 2, 3, 4, 5, 6}
	
	   
		   inteiro Pokemons 
	        // montagem do time (esolher um pokemon de cada tipo)
		   para (inteiro gen = 0; gen < 6; gen++)
	        {
				escreva_devagar("==== Tipo " +  (tiposTexto[gen])  + " ====\n" + "Pokémons disponíveis:\n", 20)
	            
				// mostra os 3 pokemons de cada tipo
				para (inteiro i = 0; i < 3; i++)
				{
					escreva_devagar("["+ (i + 1) + "] - " + pokemon[gen][i] + "\n",  20)
				}
	
				inteiro Pokemon = 0
				// Loop para garantir que a escolha do usuário é válida (entre 1 e 5).
				faca
				{
					escreva_devagar("=====================\n"+"Escolha o seu Pokémon deste tipo (1-3): ", 20)
					leia(Pokemons)
					
	
					se (Pokemons < 1 ou Pokemons > 3)
					{
						escreva("Escolha inválida. Por favor, tente novamente.\n")
					}
				} enquanto (Pokemons < 1 ou Pokemons > 3)
	
			// Armazena o Pokémon escolhido no vetor 'meuTime'.
			// (escolha - 1) é usado para ajustar o índice, que começa em 0.
			meuTime[gen] = pokemon[gen][Pokemons - 1]
			escreva_devagar("Você escolheu: " + meuTime[gen] + "\n", 5)
			u.aguarde(1000)
			limpa()
			}
			
			escreva("\nParabéns, você montou seu time Pokémon!\n\n")
			limpa()
			

		}

		funcao timeTreinadores()
		{

			para(inteiro i=0; i < 6; i++){
				
				timeTre[i] = pokemon[u.sorteia(0,5)][u.sorteia(0,2)]
			}

		
	
		}
	    
		funcao dialogo_batalha()
		{
	
			cadeia treinador_aleatorio = treinadores[u.sorteia(0,2)]
			
			
	
		 	escreva_devagar("Você irra lutar com o treinador "+treinador_aleatorio+"!\nHora da batalha!\n", 40)
		 	limpa()
		 	batalha()
			
		}
	
		funcao batalha()
		{

			logico pararBatalha = falso
			inteiro dano = 0
			inteiro t = 0


			


			
			logico loop = verdadeiro

			enquanto(pararBatalha == falso){

				
				
				enquanto(loop)
				{
					mochila()
					loop = falso
				}

				se(vidaTre[5] <= 0)
					{
					
						escreva_devagar("Voce derrotou todos os Pokemons do treinador!"+frasesVitoria[u.sorteia(0,4)],35)
						pararBatalha = verdadeiro
						u.aguarde(1000)
						limpa()
						pare
						
					}
				
				
				//escreva("\n================\n1 - Atacar\n2 - Pokémon\n================\nQual ação você gostaria de executar? ")
				//leia(acao)

				
				se(vidaTre[j] <= 0)
					{
						escreva_devagar("Voce derrotou o "+ timeTre[j] +"!",50)
						limpa()
						j++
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
								danoInimigo()
			
								escolha(habilidade)
								{
			
									caso 0: escreva("Você teu um dano de ", dano = u.sorteia(150,200),"!\n")
									vidaTre[j] = vidaTre[j] - dano
									pare
											
									caso 1: escreva("Você teu um dano de ", dano = u.sorteia(15 ,200),"!\n")
									vidaTre[j] = vidaTre[j] - dano
									pare
											
									caso 2: escreva("Você teu um dano de ", dano = u.sorteia(50,200),"!\n")
									vidaTre[j] = vidaTre[j] - dano
									pare
											
									caso 3: escreva("Você teu um dano de ", dano = u.sorteia(50,200),"!\n")
									vidaTre[j] = vidaTre[j] - dano
									pare
											
									caso contrario: escreva("Você não selecionou nenhum movimento existente!")
									pare
											
								}	
							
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
	
		funcao danoInimigo()
		{

			inteiro dano = 0
			inteiro p = 0
			inteiro recebo

			dano = u.sorteia(15, 200)

			recebo = vidaJog[pokemon_selecionado] - dano
			vidaJog[pokemon_selecionado] = recebo
			
			
			se(vidaJog[pokemon_selecionado] <= 0 )
			{

				escreva("O seu pokemon recebeu um dano que acabou com toda a sua vida!\n")
				
			}senao
			{

				escreva("O seu pokemon recebeu um dano",vidaJog[pokemon_selecionado],"!\n")
				
			}

			se(vidaJog[5] <= 0)
				{
					
					escreva_devagar(frasesVitoria[u.sorteia(0,4)],35)
						
				}
			
			se(vidaJog[p] <= 0)
				{
						
					escreva_devagar("Seu pokemon morreu!"+meuTime[pokemon_selecionado]+"\nEscolha outro pokemon!\n", 45)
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

			se(meuTime[pokemon_selecionado] == Hab[j][0])
			{
				se(Hp[j][0] > 0)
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
			logico loop1 = falso

			enquanto(loop == falso){
	
			
				para(inteiro i=0; i < 18; i++){
	
					para(inteiro k=0; k < 6; k++){
	
	
						se(timeTre[k] == Hab[i][0] )
						{

							
							vidaTre[k] = Hp[i][0]

						}se(k == 5)
						{

							loop = verdadeiro
								
						}
	
						
	
					}
	
				}
	
			}

			enquanto(loop1 == falso){
	
			
				para(inteiro i=0; i < 18; i++){
	
					para(inteiro l=0; l < 6; l++){
	
	
						se(meuTime[l] == Hab[i][0] )
						{

							
							vidaJog[l] = Hp[i][0]

						}se(l == 5)
						{

							loop1 = verdadeiro
								
						}
	
						
	
					}
	
				}
	
			}
		}

		funcao nome()
		 {
		        cadeia usuario
		
		            escreva("Digite seu nome de usuário: ")
		            leia(usuario)
		            limpa()
		
		            se (usuario == "")
		            {
		            	
		                escreva("Nome inválido! Digite algo diferente de vazio.")
		
		            }senao
		            {
		            	u.aguarde(1000)
		            	limpa()
		            	historia(1)
		            	
		            	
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
						escreva_devagar(" Carvalho te cumprimentou e começou\na explicar sobre o mundo Pokémon e o que pode-se encontrar nele. Quando você\ninforma seu nome, ele se despede e você sente o mesmo formigamento de novo.\n(Pressione enter para continuar)", 30)
						leia(passar)
						limpa()
						escreva_devagar("Quando acordou, você estava no quarto de Red, o mesmo querto onde o Pokemon Fire Red começa.\nVocê tenrou sair da cidade, como de costume. mas o Profº Carvalho te impede, como sempre.\nQuando chegaram ao laboratório, Profº Carvalho não te deu a opção de escolher 3 iniciais. Ao invés disso,\nele disse que se quisesse sair daquele mundo, teria que vencer a Elite dos 4,\ncomposta pelos maiores treinadores Pokémon de todos os tempos. Mas, para te ajudar,\nProfº Carvalho logou no próprio PC e te deu a oportunidade de escolher 3 pokémon de cada tipo.", 30)
						limpa()
						u.aguarde(500)
						escreva_devagar(". . .", 100)
						limpa()
						u.aguarde(500)
						escolhas()
						timeTreinadores()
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

				caso 2:

					pare

				caso contrario:
			}
		}
			
}
