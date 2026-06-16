extends Control

var dialog := false
var multiple_choice := false

signal answer_selected(answer)
signal finished
signal weiter_trigger

var tween : Tween
var multiple_choice_tween : Tween
var dialog_tween : Tween

var dialog_position := Vector2(-160.0, 24.0)

var answer_1_pos := Vector2(8.0, 200.0)
var answer_2_pos := Vector2(168.0, 200.0)

func type_write(write : String):
		$Background/Dialog.visible_ratio = 0
		$Background/Dialog.text = write
		tween = create_tween()
		tween.tween_property($Background/Dialog, "visible_ratio", 1.0, 3.5 )
		await tween.finished
		finished.emit()
		
func dialog_show():
	if not dialog:
		dialog = true
		dialog_tween = create_tween()
		dialog_tween.tween_property($Background, "position", Vector2(-160.0, -104.0), 0.5).set_trans(Tween.TRANS_BOUNCE)
		
func hide_dialog():
	if dialog:
		dialog = false
		dialog_tween = create_tween()
		dialog_tween.tween_property($Background, "position", dialog_position, 0.5).set_trans(Tween.TRANS_QUART)

func show_multiple_choice(_answer1 : String, _answer2 : String):
	if not multiple_choice:
		multiple_choice = true
		$Background/Answer1.text = _answer1
		$Background/Answer2.text = _answer2
		multiple_choice_tween = create_tween()
		multiple_choice_tween.tween_property($Background/Answer1, "position", Vector2(8.0, 76.0), 1.0).set_trans(Tween.TRANS_BOUNCE)
		multiple_choice_tween.tween_property($Background/Answer2, "position", Vector2(168.0, 76.0), 1.0).set_trans(Tween.TRANS_BOUNCE)

func hide_multiple_choice():
	if multiple_choice:
		multiple_choice = false
		multiple_choice_tween = create_tween()
		multiple_choice_tween.tween_property($Background/Answer1, "position", answer_1_pos, 0.5).set_trans(Tween.TRANS_QUAD)
		multiple_choice_tween.parallel().tween_property($Background/Answer2, "position", answer_2_pos, 0.5).set_trans(Tween.TRANS_QUAD)

func weiter(nexxtable : bool):
	if nexxtable == true:
		$Background/Weiter.visible = true
	elif nexxtable == false:
		$Background/Weiter.visible = false
		
func name(_name : String):
	$Background/Name.text = _name

func _on_weiter_pressed() -> void:
	weiter_trigger.emit()
	
func _on_answer_1_pressed() -> void:
	answer_selected.emit(1)

func _on_answer_2_pressed() -> void:
	answer_selected.emit(2)

func _on_area_3d_body_entered(_body: CharacterBody3D) -> void:
	if not dialog:
		name("Juptier")
		dialog_show()
		type_write("Sisyphus, der König der Korinther, soll einer der klügsten und listigsten, zugleich aber auch einer der ruchlosesten aller Sterblichen gewesen sein; denn aus Hochmut heraus reizte er sogar die Götter. Als nämlich der Tod, die Tochter des Erebus und der Nacht, den Auftrag erhalten hatte, Sisyphus in den Tartarus zu bringen, gelang es ihm, den Tod zu besiegen und in Ketten zu legen.")
		await finished
		weiter(true)
		await weiter_trigger
		weiter(false)
		type_write("Wurde der folgende Text richtig übersetzt ?")
		await finished
		weiter(true)
		await weiter_trigger
		weiter(false)
		type_write("Latain:
		Quo factum est, ut nemo mori posset, priusquam Mars Mortem e catenis liberavisset. 
		
		Deutsch:
		Dadurch kam es, dass niemand sterben konnte, bis Mars den Tod aus den Ketten befreit hatte.")
		show_multiple_choice("Ja", "Nein")
		
		var _answer = await answer_selected
		
		if _answer == 1:
			hide_multiple_choice()
			type_write("Korrekt !")
			Global.points += 1
		elif _answer == 2:
			hide_multiple_choice()
			type_write("Leider falsch !")
		await get_tree().create_timer(5.0).timeout
		hide_dialog()


func _on_dialog_body_2_body_entered(_body: CharacterBody3D) -> void:
	if not dialog:
		name("Juptier")
		dialog_show()
		type_write("Sisyphus aber, dem selbst der Tod bevorstand, missachtete die Macht der Notwendigkeit und setzte sich in den Kopf, länger das Licht zu genießen. Deshalb befahl er seiner Frau listig, ihm keine Totenopfer darzubringen. Als er sich dann im Tartarus aufhielt, bat er Pluto flehentlich, ihm zu erlauben, in die obere Welt zurückzukehren, um seine Frau wegen der Totenopfer zu ermahnen. Er fürchte sehr, dass sie diese aus dem Gedächtnis verloren habe. Pluto gewährte schließlich seinen Bitten.")
		await finished
		weiter(true)
		await weiter_trigger
		weiter(false)
		type_write("Wurde der folgende Text richtig übersetzt ?")
		await finished
		weiter(true)
		await weiter_trigger
		weiter(false)
		type_write("Latain:
		Sisyphus vero in terram reversus rursus ad tatarus descendere noluit; sed multos annos cum coniuge Corinthi vitam beatam agebat. 
		
		Deutsch:
		Sisyphus kehrte in die Unterwelt zurück anstatt an der ober fläche zu bleiben.")
		show_multiple_choice("Ja", "Nein")
		
		var _answer = await answer_selected
		
		if _answer == 1:
			hide_multiple_choice()
			type_write("Leider falsch !")
		elif _answer == 2:
			hide_multiple_choice()
			type_write("Korrekt !")
			Global.points += 1
		await get_tree().create_timer(5.0).timeout
		hide_dialog()


func _on_dialog_body_3_body_entered(_body: CharacterBody3D) -> void:
	if not dialog:
		name("Juptier")
		dialog_show()
		type_write("Auch damit machte er seiner Gottlosigkeit kein Ende; denn als ein gewisser Asopus sich bei Sisyphus darüber beklagte, dass Zeus seine Tochter geraubt habe, versprach er, da er von dem Raub wusste, alles zu verraten, wenn jener dem Burgberg von Korinth Wasser zuführen würde. Dieser Verrat soll der Grund für seine Verurteilung gewesen sein.")
		await finished
		weiter(true)
		await weiter_trigger
		weiter(false)
		type_write("Wurde der folgende Text richtig übersetzt ?")
		await finished
		weiter(true)
		await weiter_trigger
		weiter(false)
		type_write("Latain:
		inTartarum deportato I ei laborem imposuit talem, ut omnibus viribus summaque contentione saxum in cacumen collis volveret, quod cum ad summum verticem produxisset, rursus deorsum post se revolveretur.
		
		Deutsch:
		Nachdem er in den Tartarus gebracht worden war, legte ich ihm eine solche Arbeit auf, dass er mit aller Kraft und größter Anstrengung einen Stein auf den Gipfel eines Hügels wälzen sollte; sobald er ihn bis zum höchsten Scheitelpunkt hinaufgebracht hatte, rollte er wieder hinter ihm hinab.")
		show_multiple_choice("Ja", "Nein")
		
		var _answer = await answer_selected
		
		if _answer == 1:
			hide_multiple_choice()
			type_write("Korrekt !")
			Global.points += 1
			print(Global.points)
		elif _answer == 2:
			hide_multiple_choice()
			type_write("Leider falsch !")
		await get_tree().create_timer(5.0).timeout
		hide_dialog()
