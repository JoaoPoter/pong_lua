function love.load()
	width, height = 800, 600
	math.randomseed(os.time())
	p1 = {x = 20, y = height/2-50, w = 20, h = 100, dy = 0, move = 0}
	p2 = {x = width-40, y = height/2-50, w = 20, h = 100, dy = 0, move = 0}
	debugmode = false
	spaw_ball()
end

function f(str, vars)
	return (str:gsub("{(.-)}", vars))
end

function debug()
	if debugmode then
		debug_lines = {
		[1] = f("player 1: x/y/dy = {x} / {y} / {dy}", {x = math.floor(p1.x), y = math.floor(p1.y), dy = math.floor(p1.dy)}),
		[2] = f("player 2: x/y/dy = {x} / {y} / {dy}",{x = math.floor(p2.x), y = math.floor(p2.y), dy = math.floor(p2.dy)}),
		[3] = f("ball : x/y = {x} / {y}",{ x = math.floor(ball.x), y = math.floor(ball.y)})
		}
		love.graphics.setColor(1,1,1)
		for line = 1, #debug_lines do
			love.graphics.print(debug_lines[line], 15, 15+line*15)
		end
	end
end

function spaw_ball()
	angle = math.rad(math.random(30, 150))
	spd = 300
	ball = {x = width/2, y = height/2, dx = math.cos(angle) * spd, dy = math.sin(angle) * spd, size = 20, r = 10}
end

function set_ball_angle(newangle, newspd)
	if ball then
		local a =
		math.rad(newangle)
		local s = newspd or math.sqrt(ball.dx^2 + ball.dy^2)
		ball.dx = math.cos(a) * s
		ball.dy = math.sin(a) * s
	end
end

function love.update(dt)
	
	if p1.move == 1 or p1.move == -1 then p1.dy = p1.move else p1.dy = 0 end
	if p2.move == 1 or p2.move == -1 then p2.dy = p2.move else p2.dy = 0 end	

	p1.y = p1.y + p1.dy * dt * 500
	p2.y = p2.y + p2.dy * dt * 500

	ball.x = ball.x + ball.dx * dt
	ball.y = ball.y + ball.dy * dt
	
	if ball.y <= 0 or ball.y >= height - ball.size then
		ball.dy = -ball.dy
	end
	if ball.x <= 0 or ball.x >= width - ball.size then
		ball.x = width/2 ; ball.y = height/2
		ball.dx = spd * (math.random(0,1) == 0 and -1 or 1)
	end

	if ball.x < p1.x+p1.w and ball.y > p1.y and ball.y < p1.y+p1.h 
		then
			ball.dx = -ball.dx
			bump_angle = ball.y - p1.y
			print("By = " .. ball.y)
			print("p1y = " .. p1.y)
			print("bump  " .. bump_angle)
			print("angle  " .. angle)
			set_ball_angle(bump_angle)
			print("angle novo  " .. angle)
		end
	if ball.x+ball.size > p2.x and ball.y > p2.y and ball.y < p2.y+p2.h
		then
			ball.dx = -ball.dx
			bump_angle = ball.x - p2.x
			set_ball_angle(bump_angle)
		end
end

function love.draw()
	love.graphics.rectangle("fill", p1.x, p1.y, p1.w, p1.h)
	love.graphics.rectangle("fill", p2.x, p2.y, p2.w, p2.h)
	love.graphics.rectangle("fill", ball.x, ball.y, ball.size, ball.size)
	debug()
end

function love.keypressed(key)
	if key == "w" then p1.move = -1 elseif key == "s" then p1.move = 1 end
	if key == "up" then p2.move = -1 elseif key == "down" then p2.move = 1 end	

	if key == "n" then debugmode = not debugmode end
end

function love.keyreleased(key)
	if key == "w" or key == "s" then p1.move = 0 end
	if key == "up" or key =="down" then p2.move = 0 end
end
