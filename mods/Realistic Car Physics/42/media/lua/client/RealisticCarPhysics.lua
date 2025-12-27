require "PZAPI/ModOptions"
RealisticCarPhysicsMod = {};
RealisticCarPhysicsMod.javaVersion = "not installed" -- Not installed. 
RealisticCarPhysicsMod.forceGear = 1; 
RealisticCarPhysicsMod.useAnalogThrottle = false;

local keyOptions = PZAPI.ModOptions:create("RealisticCarPhysics",getText("IGUI_RCP_ModOptionsName"))

local Options = PZAPI.ModOptions.Options
function Options:addSmartNumberEntry(id, name, _tooltip, value, min, max)
	
    local option = { type = "textentry", id = id, name = name, value = tostring(value), tooltip = _tooltip .. " <LINE>Min: "..tostring(min) .. " Max: " .. tostring(max) .. " Default: " .. tostring(value), isEnabled = true, defaultvalue = value, min = min, max = max }

    option.getValue = function(self) return self.value end
    option.setValue = function(self, value)
        self.value = value
        if self.element ~= nil then
            self.element:setText(value)
        end
    end
    option.setEnabled = function(self, bool)
        self.isEnabled = bool
        if self.element ~= nil then
            self.element:setEditable(bool)
        end
    end

    table.insert(self.data, option)
    self.dict[id] = option
    return option
end

function validateOption(option)
	local value = tonumber(option:getValue())
	if value == nil then
		option:setValue(tostring(option.defaultvalue));
	elseif value > option.max then
		option:setValue(tostring(option.max))
	elseif value < option.min then
		option:setValue(tostring(option.min))
	end	
	return tonumber(option:getValue());
end

function applyOptions()
-- read options and write LUA table
RealisticCarPhysicsMod.manualShift = keyOptions:getOption("ManualShift"):getValue();
RealisticCarPhysicsMod.autoReverse = keyOptions:getOption("AutomaticReverse"):getValue();
RealisticCarPhysicsMod.skidVolume = keyOptions:getOption("SkidVolume"):getValue();
RealisticCarPhysicsMod.towSkidding = keyOptions:getOption("TowSkidding"):getValue();
RealisticCarPhysicsMod.useAnalogThrottle = keyOptions:getOption("UseAnalogThrottle"):getValue();
RealisticCarPhysicsMod.JoystickThrottle = keyOptions:getOption("JoystickThrottle"):getValue();
RealisticCarPhysicsMod.CustomizableSteering = keyOptions:getOption("CustomizableSteering"):getValue();

RealisticCarPhysicsMod.SteeringFactorLowSpeed = validateOption(keyOptions:getOption("SteeringFactorLowSpeed"));
RealisticCarPhysicsMod.SteeringFactorHighSpeed = validateOption(keyOptions:getOption("SteeringFactorHighSpeed"));
RealisticCarPhysicsMod.SteeringCenteringLowSpeed = validateOption(keyOptions:getOption("SteeringCenteringLowSpeed"));
RealisticCarPhysicsMod.SteeringCenteringHighSpeed = validateOption(keyOptions:getOption("SteeringCenteringHighSpeed"));
RealisticCarPhysicsMod.SteeringSnapback = validateOption(keyOptions:getOption("SteeringSnapback"));
RealisticCarPhysicsMod.SteeringHighSpeed = validateOption(keyOptions:getOption("SteeringHighSpeed"));
end

keyOptions:addSlider("SkidVolume", getText("IGUI_RCP_SkidVolume"), 0, 1, 0.05, 0.6, getText("IGUI_RCP_SkidVolume_Tooltip"))
keyOptions:addTickBox("TowSkidding", getText("IGUI_RCP_TowedSkidding"), false, getText("IGUI_RCP_TowedSkidding_Tooltip") )
keyOptions:addSeparator()

keyOptions:addDescription(getText("IGUI_RCP_ModOptionHeaderTransmission"))
keyOptions:addTickBox("ManualShift", getText("IGUI_RCP_ManualShift"), false, getText("IGUI_RCP_ManualShift_Tooltip") )
keyOptions:addTickBox("AutomaticReverse", getText("IGUI_RCP_AutomaticReverse"), true, getText("IGUI_RCP_AutomaticReverse_Tooltip"))


keyOptions:addSeparator()
keyOptions:addDescription(getText("IGUI_RCP_ModOptionHeaderKeybinds"))
keyOptions:addTickBox("UseAnalogThrottle", getText("IGUI_RCP_AnalogThrottle"), false, getText("IGUI_RCP_AnalogThrottle_Tooltip") )
keyOptions:addTickBox("JoystickThrottle", getText("IGUI_RCP_JoystickThrottle"), false, getText("IGUI_RCP_JoystickThrottle_Tooltip"))
--keyOptions:addTextEntry("ThrottleAxis", "Trottle Axis", "5", "throttle Axis here, 5 is typical")


local shiftup = keyOptions:addKeyBind("ShiftUp", getText("IGUI_RCP_ShiftUp") , Keyboard.KEY_UP, getText("IGUI_RCP_ShiftUp_Tooltip"))
local shiftdown = keyOptions:addKeyBind("ShiftDown", getText("IGUI_RCP_ShiftDown") , Keyboard.KEY_DOWN, getText("IGUI_RCP_ShiftDown_Tooltip"))
keyOptions.apply = applyOptions;

keyOptions:addTickBox("CustomizableSteering", getText("IGUI_RCP_CustomizableSteering"), true, getText("IGUI_RCP_CustomizableSteering_Tooltip"))

keyOptions:addSmartNumberEntry("SteeringFactorLowSpeed", getText("Sandbox_RCP_SteeringFactorLowSpeed"), getText("Sandbox_RCP_SteeringFactorLowSpeed_tooltip"),1,0,10)
keyOptions:addSmartNumberEntry("SteeringFactorHighSpeed", getText("Sandbox_RCP_SteeringFactorHighSpeed"), getText("Sandbox_RCP_SteeringFactorHighSpeed_tooltip"),0.1,0,10)
keyOptions:addSmartNumberEntry("SteeringCenteringLowSpeed", getText("Sandbox_RCP_SteeringCenteringLowSpeed"), getText("Sandbox_RCP_SteeringCenteringLowSpeed_tooltip"),1,0,10)
keyOptions:addSmartNumberEntry("SteeringCenteringHighSpeed", getText("Sandbox_RCP_SteeringCenteringHighSpeed"), getText("Sandbox_RCP_SteeringCenteringHighSpeed_tooltip"),0.1,0,10)
keyOptions:addSmartNumberEntry("SteeringSnapback", getText("Sandbox_RCP_SteeringSnapback"), getText("Sandbox_RCP_SteeringSnapback_tooltip"),3,0,10)
keyOptions:addSmartNumberEntry("SteeringHighSpeed", getText("Sandbox_RCP_SteeringHighSpeed"), getText("Sandbox_RCP_SteeringHighSpeed_tooltip"),75,10,120)

function ShiftDetect(key)
	if key == shiftup:getValue() then
		RealisticCarPhysicsMod.forceGear = RealisticCarPhysicsMod.forceGear + 1
	end
	if key == shiftdown:getValue() then
		RealisticCarPhysicsMod.forceGear = RealisticCarPhysicsMod.forceGear - 1
	end
end

-- Todo: Consider using https://projectzomboid.com/chat_colours.txt to make error message fancier. 
local VersionCheckConfirmed = false;
local function onConfirm()
	UIManager.getSpeedControls():SetCurrentGameSpeed(1);
end

function RealisticCarPhysicsVersionCheck()
	if RealisticCarPhysicsMod.javaVersion == "not installed" and not VersionCheckConfirmed then
		--getPlayer():Say(getText("IGUI_RCP_NotProperlyInstalled"));
		VersionCheckConfirmed = true;
		local width = 400;
		local modal = ISModalDialog:new((getCore():getScreenWidth() - width) / 2,getCore():getScreenHeight() / 4, width, 150, getText("IGUI_RCP_NotProperlyInstalled"), false, nil, onConfirm, 0)
		modal:initialise()
		modal:addToUIManager()
		UIManager.getSpeedControls():SetCurrentGameSpeed(0);
	elseif RealisticCarPhysicsMod.javaVersion ~= "2.0" and not VersionCheckConfirmed then
		--getPlayer():Say(getText("IGUI_RCP_Outdated") );
		VersionCheckConfirmed = true;
		local width = 400;
		local modal = ISModalDialog:new((getCore():getScreenWidth() - width) / 2,getCore():getScreenHeight() / 4, width, 150, getText("IGUI_RCP_Outdated"),false, nil, onConfirm, 0)
		modal:initialise()
		modal:addToUIManager()
		UIManager.getSpeedControls():SetCurrentGameSpeed(0);
	end
end



Events.OnInitGlobalModData.Add(applyOptions)
Events.OnKeyStartPressed.Add(ShiftDetect);
Events.OnSpawnVehicleEnd.Add(RealisticCarPhysicsVersionCheck)

