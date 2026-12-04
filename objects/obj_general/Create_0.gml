/// @description Insert description here
// You can write your code in this editor

tp = 0

//Texts
global.gui_draw_mult = view_get_wport(0) / camera_get_view_width(view_camera[0])
global.text_color = make_color_rgb(45, 49, 54)
global.language = 0
/*
	0 -> Português
*/
global.texts = ds_grid_create(40, 1)

global.texts[# 0, 0] = "Tentáculos"
global.texts[# 1, 0] = "Pode ser usado para consumir inimigos e para locomoção."
global.texts[# 2, 0] = "Disparo"
global.texts[# 3, 0] = "Consome um pouco de hp para disparar um pedaço de carne."
global.texts[# 4, 0] = "Casca Grossa"
global.texts[# 5, 0] = "Aumenta os pontos de vida."
global.texts[# 6, 0] = "Pressa"
global.texts[# 7, 0] = "Aumenta a velocidade."
global.texts[# 8, 0] = "Ajudante"
global.texts[# 9, 0] = "Cria um pequeno ajudante que atira em inimigos."
global.texts[# 10, 0] = "Vírus Explosivo"
global.texts[# 11, 0] = "Explode inimigos destruídos."
global.texts[# 12, 0] = "Bomba de Carne"
global.texts[# 13, 0] = "Causa dano em área."
global.texts[# 14, 0] = "Gás venenoso"
global.texts[# 15, 0] = "Libera um gás que danifica naves."
global.texts[# 16, 0] = "de velocidade para consumir."
global.texts[# 17, 0] = "de dano."
global.texts[# 18, 0] = "de saúde."
global.texts[# 19, 0] = "de velocidade."
global.texts[# 20, 0] = "ESCOLHER"
global.texts[# 21, 0] = "APRIMORAR"
global.texts[# 22, 0] = "Aprimore para "
global.texts[# 23, 0] = "Pressione ESC para continuar o jogo."
global.texts[# 24, 0] = "Preço: "
global.texts[# 25, 0] = "Jogar"
global.texts[# 26, 0] = "Reiniciar Progresso"
global.texts[# 27, 0] = "Olá, criatura. Eu sou o Lorde Khilor, e estou perfurando a Terra com o laser gigante atrás de você. O laser deve chegar ao núcleo da Terra e provocar sua explosão antes que minha nave seja destruída. Todo o meu exército de espaçonaves foi derrotado, então você, a criatura mais poderosa já criada em meus laboratórios, deve impedir os inimigos de danificarem minha nave e destruir a Fábrica de Espaçonaves dos humanos, que está situada entre a minha espaçonave e a Terra. Atente-se à sua saúde, que está representada pela barra vermelha, e à saúde da minha espaçonave, representada pela barra verde. Seu potencial está limitado, pois todas as nossas caixas de DNA se perderam pelo espaço depois que nosso armazém de DNA foi destruído, mas você pode encontrá-las pelo caminho."
global.texts[# 28, 0] = "Você acabou de ganhar a primeira habilidade que te permite atacar. Pressione o botão direito do mouse para usá-la, e aperte SHIFT ou use o SCROOL para selecionar outra hablidade que poderá ser desbloqueada depois. Para aprimorar os poderes das próximas caixas de DNA, você vai precisar de CRISTAIS. Mas você pode roubá-los de inimigos derrotados."
global.texts[# 29, 0] = "Parece que o nosso dispositivo de voltar no tempo funcionou! Ele sempre será ativado quando você morrer ou quando minha nave for destruída. Suas habilidades melhoradas e seus CRISTAIS serão mantidos, mas você deverá escolher suas habilidades novamente. Lembre-se de que, se o jogo for fechado antes do fim de uma partida, o progresso não será salvo. Agora vá logo, e nem pense em me desobedecer."
global.texts[# 30, 0] = "Eu não havia pensado na possibilidade de você morrer durante a explosão da Terra e voltarmos no tempo depois disso. Mas continue lutando, os humanos merecem sofrer mesmo se isso se repetir infinitamente!"
global.texts[# 31, 0] = "Pressione ESC para continuar."
global.texts[# 32, 0] = "Créditos"
global.texts[# 33, 0] = "Voltar"
global.texts[# 34, 0] = "Arte visual, programação, roteiro e efeitos sonoros feitos por Dante T. Ferreira"
global.texts[# 35, 0] = "A trilha sonora foi feita por terceiros:"

global.tutorial_texts_qtt = 4
global.next_tutorial = noone
global.showing_tutorial = false
tutorial_scale = 0
tutorial_text_part = 0

global.victory = false
global.first_play = true
global.tutorial = ds_grid_create(global.tutorial_texts_qtt, 2)
/*
	Tutorial text
	Already been used
*/

for (var i = 0; i < global.tutorial_texts_qtt; i ++)
{
	global.tutorial[# i, 0] = global.texts[# 27 + i, 0]
	ini_open("savedata.ini")
	global.tutorial[# i, 1] = ini_read_real("tutorial", "tutorial_text_" + string(i), false)
	ini_close()
}