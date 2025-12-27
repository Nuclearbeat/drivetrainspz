-- Use this file by requiring it and adding to the returned table. 


-- Engine Volume = engineSoundBias + Throttle * engineSoundMultipler

RCP_EngineValues = {
["Engine1"] = {engineSound = "RCP_Engine1", engineSoundRPM = 3000, engineSoundBias = 0.4, engineSoundMultipler = 0.5, 
					exhaustSound = "RCP_Exhaust1", exhaustSoundBias = 0.2, exhaustSoundMultipler = 0.8},
["Engine2"] = {engineSound = "RCP_Engine2", engineSoundRPM = 2000, engineSoundBias = 0.4, engineSoundMultipler = 0.5, 
					exhaustSound = "RCP_Exhaust2", exhaustSoundBias = 0.2, exhaustSoundMultipler = 0.8},
["Engine3"] = {engineSound = "RCP_Engine3", engineSoundRPM = 2000, engineSoundBias = 0.4, engineSoundMultipler = 0.5, 
					exhaustSound = "RCP_Exhaust3", exhaustSoundBias = 0.2, exhaustSoundMultipler = 0.8},
}

RCP_VehicleValues = {    
-- Todo: add estimated CD? maybe base it off frontal width/height? 
-- Need to support some kind of postfix system?
--[[
["Base.StepVan"] = {horsePower = 157, weight = 3175, cargo = 1360}, 
["Base.ModernCar"] = {horsePower = 101, weight = 1264, cargo = 200, engineSound = "Engine1"}, -- Dodge spirit 1993. 3 speed auto, FWD. 101 hp @ 4,400 rpm
["Base.ModernCar02"] = {horsePower = 140, weight = 1312, cargo = 200, engineSound = "Engine2"}, -- Chevrolet Celebrity, 140 hp (104 kW) at 4800 rpm
["Base.PickUpTruck"] = {horsePower = 171, weight = 2267, cargo = 680}, -- Chevrolet C/K (third generation), 4x4 or RWD

["Base.93fordF150"] = {horsePower = 171, weight = 2267, cargo = 680, engineSound = "Engine1"}, -- Placeholder numbers. 
["Base.93fordF150S"] = {horsePower = 171, weight = 2267, cargo = 680, engineSound = "Engine1"}, -- Placeholder numbers. 
-- todo: add rest of 93fordFxxx 

["Base.69camaroRS"] = {horsePower = 201, weight = 1267, cargo = 180, engineSound = "Engine2"}, -- Placeholder numbers. 
["Base.69camaroSS"] = {horsePower = 201, weight = 1267, cargo = 180, engineSound = "Engine2"}, -- Placeholder numbers. 
--]]
}

local VehicleValues = {EngineValues = RCP_engineValues, vehicleValues = RCP_VehicleValues}
return VehicleValues