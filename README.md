## Dino :


### ABOUT:
This is a simple game which i built for entertainment.In this game you play as dino character, you main 
role is the jump from the obstacles, if you touch the obstacles then you die and the game restarts automatically
There are two obstacles in this game from which you have to jump in order to be alive and survive in the game>



### How to play:
This game is simple you only have to press spacebar in order to jump>



### Screenshots:

<img width="602" height="342" alt="Screenshot 2026-12-08 at 1 38 49 PM" src="https://github.com/user-attachments/assets/cbcc9e8c-1d06-414e-b296-4adfbf4e6a04" />



### My inspiration:
 i was bored playing colourless offline dino game in the chrome so i decided to make one with beautiful colours.





 ### AI discloser:
 I have used claude in some places to fix the code, i surely confirm that Ai is used withthin the limit of 30%. I used only once for and this is only part created
 by claude 



   "func generate_obs():
	if obstacles.is_empty() or last_obs.position.x < $Camera2D.position.x + 200:
		var obs_type = obstacles_types[randi() % obstacles_types.size()]
		var obs = obs_type.instantiate()
		var sprite = obs.get_node("Sprite2D")
		var obs_height = sprite.texture.get_height()
		var obs_x = $Camera2D.position.x + 700
		var obs_y = screen_size.y - ground_height - obs_height * sprite.scale.y / 2
		obs.position = Vector2(obs_x, obs_y)
		last_obs = obs
		add_child(obs)
		obstacles.append(obs)"


  by the way don't think this was fully created by claude, i had error in this func so i gave this to claude and said to fix it 
  and i copy pasted it.
