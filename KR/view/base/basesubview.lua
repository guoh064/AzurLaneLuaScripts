local slot0_0, slot1_0, slot2_0
slot0_0 = class("BaseSubView", import("view.base.BaseEventLogic"))
slot0_0.STATES = {
	LOADED = 3,
	DESTROY = 5,
	LOADING = 2,
	INITED = 4,
	NONE = 1
}

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot2)

	slot0.contextData = slot3
	slot0._parentTf = slot1
	slot0.event = slot2
	slot0._go = nil
	slot0._tf = nil
	slot0._state = slot0_0.STATES.NONE
	slot0._funcQueue = {}
end

slot0_0.InheritFuncs = {
	"getGroupName",
	"Add2Overlay",
	"DelFromOverlay",
	"OverlayPanel",
	"UnOverlayPanel",
	"BlurPanel",
	"TempOverlayPanelPB",
	"TempUnOverlayPanelPB"
}

slot1_0 = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = nil

	if slot0_1 and slot0_1.getUIName then
		slot2, slot3 = pcall(function ()
			return slot0_1:getUIName()
		end)

		if slot2 then
			slot1 = slot3
		end
	end

	slot3 = slot1

	if not noEmptyStr(slot3) and slot0_1 then
		slot1 = slot0_1.__cname
	end

	return tostring(slot1 or "Unknown")
end

slot2_0 = function(slot0)
	local slot2, slot3, slot1_1
	slot1_1 = string.format("进入界面: BaseSubView - %s", slot1_0(slot0))

	print(slot1_1)

	slot2, slot3 = pcall(function ()
		local slot1
		slot1 = typeof(ResourceMgr)

		ReflectionHelp.RefCallMethod(slot1, "WriteMarkedShortPathLog", ResourceMgr.Inst, {
			typeof("System.String")
		}, {
			slot1_1
		})
	end)

	if not slot2 then
		warning(string.format("Write base sub view load log failed: %s", tostring(slot3)))
	end
end

slot0_0.RegisterView = function(slot0, slot1)
	slot0.viewComponent = slot1

	for slot5, slot6_1 in ipairs(slot0_0.InheritFuncs) do
		slot0[slot6_1] = slot0[slot6_1] or function (slot0, ...)
			return slot0.viewComponent[slot6_1](slot0.viewComponent, ...)
		end
	end
end

slot0_0.Load = function(slot0_1, slot1_1)
	local slot2_1
	if slot0_1._state ~= slot0_0.STATES.NONE then
		return
	end

	if EDITOR_TOOL then
		slot2_0(slot0_1)
	end

	slot0_1._state = slot0_0.STATES.LOADING
	slot2_1 = pg.UIMgr.GetInstance()

	slot2_1:LoadingOn()

	slot2_1 = PoolMgr.GetInstance()

	seriesAsync({
		function (slot0)
			SplitPackConst.DownloadByLuaArr(slot0_1:getResource(slot0_1.contextData), slot0)
		end,
		function (slot0)
			if slot1_1 then
				slot0_1.noReturnPrefab = true

				slot0(slot1_1)
			else
				slot2_1:GetUI(slot0_1:getUIName(), true, slot0)
			end
		end
	}, function (slot0)
		if slot0_1._state == slot0_0.STATES.DESTROY and not slot0_1.noReturnPrefab then
			pg.UIMgr.GetInstance():LoadingOff()
			slot2_1:ReturnUI(slot0_1:getUIName(), slot0)
		else
			slot0_1:Loaded(slot0)
			slot0_1:Init()
		end
	end)
end

slot0_0.Loaded = function(slot0, slot1)
	pg.UIMgr.GetInstance():LoadingOff()

	if slot0._state ~= slot0_0.STATES.LOADING then
		return
	end

	slot0._state = slot0_0.STATES.LOADED
	slot0._go = slot1
	slot0._tf = tf(slot1)

	setActiveViaLayer(slot0._tf, true)
	pg.DelegateInfo.New(slot0)

	if slot0._tf.parent ~= slot0._parentTf then
		SetParent(slot0._tf, slot0._parentTf, false)
	end

	bindComponent(slot0, slot0._go)
	slot0:OnLoaded()
end

slot0_0.Init = function(slot0)
	if slot0._state ~= slot0_0.STATES.LOADED then
		return
	end

	slot0._state = slot0_0.STATES.INITED

	slot0:OnInit()
	slot0:HandleFuncQueue()
end

slot0_0.Destroy = function(slot0)
	if slot0._state == slot0_0.STATES.DESTROY then
		return
	end

	if not slot0:GetLoaded() then
		slot0._state = slot0_0.STATES.DESTROY

		return
	end

	slot0._state = slot0_0.STATES.DESTROY

	pg.DelegateInfo.Dispose(slot0)
	slot0:OnDestroy()
	bindComponent(slot0, slot0._go, true)
	slot0:disposeEvent()
	slot0:cleanManagedTween()

	slot0._tf = nil

	if slot0._go ~= nil and not slot0.noReturnPrefab then
		PoolMgr.GetInstance():ReturnUI(slot0:getUIName(), slot0._go)

		slot0._go = nil
	end

	slot0.noReturnPrefab = nil
end

slot0_0.HandleFuncQueue = function(slot0)
	local slot1
	if slot0._state == slot0_0.STATES.INITED then
		while #slot0._funcQueue > 0 do
			slot1 = table.remove(slot0._funcQueue, 1)

			slot1.func(unpackEx(slot1.params))
		end
	end
end

slot0_0.Reset = function(slot0)
	slot0._state = slot0_0.STATES.NONE
end

slot0_0.ActionInvoke = function(slot0, slot1, ...)
	assert(slot0[slot1], "func not exist >>>" .. slot1)

	slot0._funcQueue[#slot0._funcQueue + 1] = {
		funcName = slot1,
		func = slot0[slot1],
		params = packEx(slot0, ...)
	}

	slot0:HandleFuncQueue()
end

slot0_0.ActionInvokeExclusive = function(slot0, slot1, ...)
	local slot3
	slot3 = #slot0._funcQueue

	while slot3 > 0 do
		if slot0._funcQueue[slot3].funcName == slot1 then
			table.remove(slot0._funcQueue, slot3)
		end

		slot3 = slot3 - 1
	end

	slot0:ActionInvoke(slot1, ...)
end

slot0_0.CallbackInvoke = function(slot0, slot1, ...)
	slot0._funcQueue[#slot0._funcQueue + 1] = {
		func = slot1,
		params = packEx(...)
	}

	slot0:HandleFuncQueue()
end

slot0_0.ExecuteAction = function(slot0, slot1, ...)
	slot0:Load()
	slot0:ActionInvoke(slot1, ...)
end

slot0_0.GetLoaded = function(slot0)
	return slot0_0.STATES.LOADED <= slot0._state
end

slot0_0.CheckState = function(slot0, slot1)
	return slot0._state == slot1
end

slot0_0.Show = function(slot0)
	setActive(slot0._tf, true)
	slot0:ShowOrHideResUI(true)
	slot0:PlayBGM()
end

slot0_0.Hide = function(slot0)
	setActive(slot0._tf, false)
	slot0:ShowOrHideResUI(false)
	slot0:StopBgm()
end

slot0_0.isShowing = function(slot0)
	return slot0._tf and isActive(slot0._tf) or false
end

slot0_0.getBGM = function(slot0, slot1)
	return getBgm(slot1 or slot0.__cname)
end

slot0_0.PlayBGM = function(slot0)
	local slot1
	slot1 = slot0:getBGM()

	if slot1 then
		pg.BgmMgr.GetInstance():Push(slot0.__cname, slot1)
	end
end

slot0_0.StopBgm = function(slot0)
	pg.BgmMgr.GetInstance():Pop(slot0.__cname)
end

slot0_0.getTpl = function(slot0, slot1, slot2)
	slot3 = (slot2 or slot0._tf):Find(slot1)

	slot3:SetParent(slot0._tf, false)
	SetActive(slot3, false)

	return slot3
end

slot0_0.getUIName = function(slot0)
	return nil
end

slot0_0.getResource = function(slot0)
	return {
		"ui/" .. slot0:getUIName()
	}
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0)
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.ResUISettings = function(slot0)
	return nil
end

slot0_0.ShowOrHideResUI = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:ResUISettings()

	if not slot2 then
		return
	end

	if slot2 == true then
		slot2 = {
			anim = true,
			showType = PlayerResUI.TYPE_ALL
		}
	end

	slot3 = slot0:getGroupName()

	if slot1 then
		pg.playerResUI:SetSettings(slot3, setmetatable({
			groupName = slot3
		}, {
			__index = slot2
		}))
	else
		pg.playerResUI:RemoveSettings(slot3)
	end
end

slot0_0.getGroupName = function(slot0)
	return slot0.contextData.groupName or slot0.__cname
end

return slot0_0
