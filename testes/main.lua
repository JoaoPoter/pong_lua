texto1 = "I stretched"
texto2 = "myself"
texto3 = "across"
texto4 = "four states"

ball = {}

ball.x = 100
ball.y = 200

textos={
	[1] = {"texto 1" , texto1},
	[2] = {"texto 2" , texto2},
	[3] = {"texto 3" , texto3},
	[4] = {"texto 4" , texto4}
}

for i = 1, #textos do
	print(textos[i][1] .. " = " .. textos[i][2])
end

function love.draw()	
	love.graphics.setColor(1,1,1)
	for i = 1, #textos do
		love.graphics.print(textos[i][1] .. " = " .. tostring(textos[i][2]), 10, 15+i*15)
	end
end
