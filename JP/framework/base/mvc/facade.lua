local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = pg
slot0_0.MVC = slot0_0.MVC or {}
slot0_0.MVC.Facade = singletonClass("MVC.Facade")
slot0_0.MVC.Facade.__name = "MVC.Facade"

slot0_0.MVC.Facade.Ctor = function(slot0)
	slot0:Initialize()
end

slot0_0.MVC.Facade.AddDataProxy = function(slot0, slot1)
	assert(slot1.__name ~= nil and type(slot1.__name) == "string", slot0.__name .. ".AddDataProxy: dataProxy.__name expected a string value")
	assert(slot0._proxyList[slot1.__name] == nil, slot0.__name .. ".AddDataProxy: same dataProxy exist")

	slot1._state = slot0

	slot1:ActiveProxy()

	slot0._proxyList[slot1.__name] = slot1

	return slot1
end

slot0_0.MVC.Facade.AddMediator = function(slot0, slot1)
	if slot1.__name == nil or type(slot1.__name) ~= "string" then
		assert(false, slot0.__name .. ".AddMediator: mediator.__name expected a string value")
	end

	assert(slot0._mediatorList[slot1.__name] == nil, slot0.__name .. ".AddMediator: same mediator exist")

	slot0._mediatorList[slot1.__name] = slot1
	slot1._state = slot0

	slot1:Initialize()

	return slot1
end

slot0_0.MVC.Facade.AddCommand = function(slot0, slot1)
	if slot1.__name == nil or type(slot1.__name) ~= "string" then
		assert(false, slot0.__name .. ".AddCommand: command.__name expected a string value")
	end

	assert(slot0._commandList[slot1.__name] == nil, slot0.__name .. ".AddCommand: same command exist")

	slot0._commandList[slot1.__name] = slot1
	slot1._state = slot0

	slot1:Initialize()

	return slot1
end

slot0_0.MVC.Facade.GetProxyByName = function(slot0, slot1)
	assert(type(slot1) == "string", slot0.__name .. ".GetProxyByName: expect a string value")

	return slot0._proxyList[slot1]
end

slot0_0.MVC.Facade.GetMediatorByName = function(slot0, slot1)
	assert(type(slot1) == "string", slot0.__name .. ".GetMediatorByName: expect a string value")

	return slot0._mediatorList[slot1]
end

slot0_0.MVC.Facade.GetCommandByName = function(slot0, slot1)
	assert(type(slot1) == "string", slot0.__name .. ".GetCommandByName: expect a string value")

	return slot0._commandList[slot1]
end

slot0_0.MVC.Facade.RemoveMediator = function(slot0, slot1)
	if type(slot1) == "string" then
		slot1 = slot0._mediatorList[slot1]
	end

	assert(slot1 ~= nil, slot0.__name .. ".RemoveMediator: try to remove a nil mediator")
	slot1:Dispose()

	slot0._mediatorList[slot1.__name] = nil
end

slot0_0.MVC.Facade.RemoveCommand = function(slot0, slot1)
	if type(slot1) == "string" then
		slot1 = slot0._commandList[slot1]
	end

	assert(slot1 ~= nil, slot0.__name .. ".RemoveCommand: try to remove a nil command")
	slot1:Dispose()

	slot0._commandList[slot1.__name] = nil
end

slot0_0.MVC.Facade.RemoveProxy = function(slot0, slot1)
	if type(slot1) == "string" then
		slot1 = slot0._proxyList[slot1]
	end

	assert(slot1 ~= nil, slot0.__name .. ".RemoveProxy: try to remove a nil proxy")
	slot1:DeactiveProxy()

	slot0._proxyList[slot1.__name] = nil
end

slot0_0.MVC.Facade.Initialize = function(slot0)
	slot0._proxyList = {}
	slot0._commandList = {}
	slot0._mediatorList = {}
end

slot0_0.MVC.Facade.Active = function(slot0)
	if not slot0._isPause then
		return
	end

	slot0._isPause = false

	slot1_0.TimeMgr.GetInstance():ResumeBattleTimer()
end

slot0_0.MVC.Facade.Deactive = function(slot0)
	if slot0._isPause then
		return
	end

	slot0._isPause = true

	slot1_0.TimeMgr.GetInstance():PauseBattleTimer()
end

slot0_0.MVC.Facade.ActiveEscape = function(slot0_1)
	slot0_1._escapeAITimer = slot1_0.TimeMgr.GetInstance():AddTimer("escapeTimer", 0, slot0_0.Battle.BattleConfig.viewInterval, function ()
		slot0_1:escapeUpdate()
	end)
end

slot0_0.MVC.Facade.DeactiveEscape = function(slot0)
	slot1_0.TimeMgr.GetInstance():RemoveTimer(slot0._escapeAITimer)
end

slot0_0.MVC.Facade.RemoveAllTimer = function(slot0)
	slot1_0.TimeMgr.GetInstance():RemoveAllBattleTimer()

	slot0._calcTimer = nil
	slot0._AITimer = nil
end

slot0_0.MVC.Facade.ResetTimer = function(slot0_1)
	local slot1
	slot1 = slot1_0.TimeMgr.GetInstance()

	slot1:ResetCombatTime()
	slot1:RemoveBattleTimer(slot0_1._calcTimer)
	slot1:RemoveBattleTimer(slot0_1._AITimer)

	slot0_1._calcTimer = slot1:AddBattleTimer("calcTimer", -1, slot0_0.Battle.BattleConfig.calcInterval, function ()
		slot0_1:calcUpdate()
	end)
end

slot0_0.MVC.Facade.ActiveAutoComponentTimer = function(slot0_1)
	slot0_1._AITimer = slot1_0.TimeMgr.GetInstance():AddBattleTimer("aiTimer", -1, slot0_0.Battle.BattleConfig.AIInterval, function ()
		slot0_1:aiUpdate()
	end)
end

slot0_0.MVC.Facade.calcUpdate = function(slot0)
	local slot1
	slot1 = slot1_0.TimeMgr.GetInstance():GetCombatTime()

	for slot5, slot6 in pairs(slot0._proxyList) do
		slot6:Update(slot1)
	end

	for slot5, slot6 in pairs(slot0._commandList) do
		slot6:Update(slot1)
	end
end

slot0_0.MVC.Facade.aiUpdate = function(slot0)
	slot0:GetProxyByName(slot0_0.Battle.BattleDataProxy.__name):UpdateAutoComponent(slot1_0.TimeMgr.GetInstance():GetCombatTime())
end

slot0_0.MVC.Facade.escapeUpdate = function(slot0)
	local slot2
	slot2 = slot1_0.TimeMgr.GetInstance():GetCombatTime()

	slot0:GetProxyByName(slot0_0.Battle.BattleDataProxy.__name):UpdateEscapeOnly(slot2)
	slot0:GetMediatorByName(slot0_0.Battle.BattleSceneMediator.__name):UpdateEscapeOnly(slot2)
end
