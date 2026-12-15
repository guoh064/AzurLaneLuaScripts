local slot0_0
slot0_0 = class("BaseUI", import("view.base.BaseEventLogic"))
slot0_0.LOADED = "BaseUI:LOADED"
slot0_0.DID_ENTER = "BaseUI:DID_ENTER"
slot0_0.AVALIBLE = "BaseUI:AVALIBLE"
slot0_0.DID_EXIT = "BaseUI:DID_EXIT"
slot0_0.ON_BACK = "BaseUI:ON_BACK"
slot0_0.ON_RETURN = "BaseUI:ON_RETURN"
slot0_0.ON_HOME = "BaseUI:ON_HOME"
slot0_0.ON_CLOSE = "BaseUI:ON_CLOSE"
slot0_0.ON_DROP = "BaseUI.ON_DROP"
slot0_0.ON_DROP_LIST = "BaseUI.ON_DROP_LIST"
slot0_0.ON_DROP_LIST_OWN = "BaseUI.ON_DROP_LIST_OWN"
slot0_0.ON_NEW_DROP = "BaseUI.ON_NEW_DROP"
slot0_0.ON_NEW_STYLE_DROP = "BaseUI.ON_NEW_STYLE_DROP"
slot0_0.ON_NEW_STYLE_ITEMS = "BaseUI.ON_NEW_STYLE_ITEMS"
slot0_0.ON_ITEM = "BaseUI:ON_ITEM"
slot0_0.ON_ITEM_EXTRA = "BaseUI.ON_ITEM_EXTRA"
slot0_0.ON_SHIP = "BaseUI:ON_SHIP"
slot0_0.ON_AWARD = "BaseUI:ON_AWARD"
slot0_0.ON_ACHIEVE = "BaseUI:ON_ACHIEVE"
slot0_0.ON_ACHIEVE_AUTO = "BaseUI:ON_ACHIEVE_AUTO"
slot0_0.ON_WORLD_ACHIEVE = "BaseUI:ON_WORLD_ACHIEVE"
slot0_0.ON_EQUIPMENT = "BaseUI:ON_EQUIPMENT"
slot0_0.ON_SPWEAPON = "BaseUI:ON_SPWEAPON"
slot0_0.ON_SHIP_EXP = "BaseUI.ON_SHIP_EXP"
slot0_0.ON_BACK_PRESSED = "BaseUI:ON_BACK_PRESS"
slot0_0.ON_ADD_SUBLAYER = "BaseUI:ON_ADD_SUBLAYER"
slot0_0.ON_GO_SCENE = "BaseUI:ON_GO_SCENE"

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)

	slot0._isLoaded = false
	slot0._go = nil
	slot0._tf = nil
	slot0._isCachedView = false
end

slot0_0.setContextData = function(slot0, slot1)
	slot0.contextData = slot1
end

slot0_0.getUIName = function(slot0)
	return nil
end

slot0_0.loaderInfo = function(slot0)
	return nil, AutoLoader
end

slot0_0.getGroupName = function(slot0)
	return slot0.contextData.groupName or slot0.__cname
end

slot0_0.getDefaultUI = function(slot0)
	return slot0._tf
end

slot0_0.preloadUIList = function(slot0)
	return {
		slot0:getUIName()
	}
end

slot0_0.getResource = function(slot0)
	local slot1_1
	slot1_1 = {}

	_.each({
		slot0:getBGM()
	}, function (slot0)
		if noEmptyStr(slot0) then
			_.each(ResPathSupport.GetSoundResList(slot0), function (slot0)
				table.insert(slot1_1, slot0)
			end)
		end
	end)
	_.each(slot0:preloadUIList(), function (slot0)
		if noEmptyStr(slot0) then
			table.insert(slot1_1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.Base, slot0))
		end
	end)

	return slot1_1
end

slot0_0.needCache = function(slot0)
	return false
end

slot0_0.tempCache = function(slot0)
	return false
end

slot0_0.forceGC = function(slot0)
	return false
end

slot0_0.DontGC = function(slot0)
	return false
end

slot0_0.forceRatio = function(slot0)
	return nil
end

slot0_0.loadingQueue = function(slot0)
	return false
end

slot0_0.setLayerMgrRegister = function(slot0, slot1)
	local slot2
	if not slot0.contextData then
		return
	end

	slot2 = slot0:getGroupName()

	if slot1 then
		pg.LayerWeightMgr.GetInstance():RegisterGroupWeight(slot2)
	else
		pg.LayerWeightMgr.GetInstance():RemoveGroupWeight(slot2)
	end
end

slot0_0.setAutoLoaderRegister = function(slot0, slot1)
	slot2, slot3 = slot0:loaderInfo()

	if slot1 then
		slot0._loader = slot0._loader or pg.AutoLoaderMgr.GetInstance():GetAutoLoader(slot2, slot3)
	else
		pg.AutoLoaderMgr.GetInstance():ReleaseAutoLoader(slot2 or tostring(slot0._loader))
	end
end

slot0_0.preload = function(slot0, slot1)
	slot1()
end

slot0_0.GCWhenAwake = function(slot0)
	return tobool(slot0:loadingQueue())
end

slot0_0.load = function(slot0_1)
	local slot1_1, slot2_1, slot3_1
	slot0_1:setLayerMgrRegister(true)
	slot0_1:setAutoLoaderRegister(true)

	slot1_1 = nil
	slot2_1 = Time.realtimeSinceStartup
	slot3_1 = slot0_1:getUIName()

	seriesAsync({
		function (slot0)
			if slot0_1:GCWhenAwake() then
				gcAll(true)
			end

			slot0_1:preload(slot0)
		end,
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:LoadUIFromPool(slot3_1, function (slot0)
				print("Loaded " .. slot3_1)

				slot1_1 = slot0

				slot0_2()
			end)
		end
	}, function ()
		originalPrint("load " .. slot1_1.name .. " time cost: " .. Time.realtimeSinceStartup - slot2_1)
		slot0_1:SetUIParent(slot1_1)

		if slot0_1:CheckTempCache() then
			pg.PoolMgr.GetInstance():KeepAssetCache(string.lower("ui/" .. slot3_1), "", true)
		end

		slot0_1:onUILoaded(slot1_1)
	end)
end

slot0_0.SetUIParent = function(slot0, slot1)
	slot1.transform:SetParent(pg.UIMgr.GetInstance().UIMain.transform, false)
end

slot0_0.LoadUIFromPool = function(slot0, slot1, slot2)
	slot0._loader:GetPrefab("ui/" .. slot1, "", true, slot2)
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
	if not slot0.contextData then
		return
	end

	if slot0.contextData.isLayer then
		pg.BgmMgr.GetInstance():Pop(slot0.__cname)
	else
		pg.BgmMgr.GetInstance():Clear()
	end
end

slot0_0.isLoaded = function(slot0)
	return slot0._isLoaded
end

slot0_0.CheckTempCache = function(slot0)
	return slot0:tempCache() and slot0:isLayer()
end

slot0_0.isLayer = function(slot0)
	return slot0.contextData ~= nil and slot0.contextData.isLayer
end

slot0_0.Add2Overlay = function(slot0, slot1, slot2)
	if not slot0.contextData then
		return
	end

	slot2 = slot2 or {}
	slot2.groupName = slot0:getGroupName()

	pg.LayerWeightMgr.GetInstance():Add2Overlay(slot1, slot2)
end

slot0_0.DelFromOverlay = function(slot0, slot1, ...)
	if not slot0.contextData then
		return
	end

	pg.LayerWeightMgr.GetInstance():DelFromOverlay(slot1, ...)
end

slot0_0.OverlayPanel = function(slot0, slot1, slot2)
	slot2 = slot2 or {}
	slot2.type = LayerWeightConst.UI_TYPE_SUB

	slot0:Add2Overlay(slot1, slot2)
end

slot0_0.BlurPanel = function(slot0, slot1, slot2)
	slot2 = slot2 or {}
	slot2.type = LayerWeightConst.UI_TYPE_SUB
	slot2.globalBlur = true

	slot0:Add2Overlay(slot1, slot2)
end

slot0_0.UnOverlayPanel = function(slot0, slot1, slot2)
	slot0:DelFromOverlay(slot1, slot2 or slot0.UIMain)
end

slot0_0.TempOverlayPanelPB = function(slot0, slot1, slot2)
	if not slot0.contextData then
		return
	end

	slot2 = slot2 or {}
	slot2.groupName = slot0:getGroupName()

	pg.UIMgr.GetInstance():TempOverlayPanelPB(slot1, slot2)
end

slot0_0.TempUnOverlayPanelPB = function(slot0, slot1, slot2)
	if not slot0.contextData then
		return
	end

	pg.UIMgr.GetInstance():TempUnOverlayPanelPB(slot1, slot2)
end

slot0_0.optionsPath = {
	"option",
	"top/option",
	"top/left_top/option",
	"blur_container/top/title/option",
	"blur_container/top/option",
	"top/top/option",
	"common/top/option",
	"blur_panel/top/option",
	"blurPanel/top/option",
	"blur_container/top/option",
	"top/title/option",
	"blur_panel/adapt/top/option",
	"mainPanel/top/option",
	"bg/top/option",
	"blur_container/adapt/top/title/option",
	"blur_container/adapt/top/option",
	"ForNorth/top/option",
	"top/top_chapter/option",
	"Main/blur_panel/adapt/top/option",
	"adapt/blur_panel/adapt/top/option"
}

slot0_0.onUILoaded = function(slot0, slot1)
	local slot2, slot4
	slot0._go = slot1
	slot0._tf = slot1 and slot1.transform
	slot4 = slot0:getDefaultUI()

	slot0:Add2Overlay(slot4, {
		type = LayerWeightConst.UI_TYPE_SYSTEM
	})

	slot2 = pg.SeriesGuideMgr.GetInstance()

	slot2:dispatch({
		view = slot0.__cname
	})

	slot2 = pg.NewStoryMgr.GetInstance()

	slot2:OnSceneEnter({
		view = slot0.__cname
	})

	slot0._isLoaded = true

	pg.DelegateInfo.New(slot0)

	slot0.optionBtns = {}

	for slot5, slot6 in ipairs(slot0.optionsPath) do
		table.insert(slot0.optionBtns, slot0._tf:Find(slot6))
	end

	setActiveViaLayer(slot0._tf, true)
	bindComponent(slot0, slot0._go)
	slot0:init()
	slot0:emit(slot0_0.LOADED)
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

slot0_0.onUIAnimEnd = function(slot0, slot1)
	slot1()
end

slot0_0.init = function(slot0)
end

slot0_0.quickExitFunc = function(slot0)
	slot0:emit(slot0_0.ON_HOME)
end

slot0_0.quickExit = function(slot0_1)
	for slot4, slot5 in ipairs(slot0_1.optionBtns) do
		onButton(slot0_1, slot5, function ()
			slot0_1:quickExitFunc()
		end, SFX_PANEL)
	end
end

slot0_0.enter = function(slot0_1)
	slot0_1:quickExit()
	slot0_1:PlayBGM()
	slot0_1:emit(slot0_0.DID_ENTER)

	if slot0_1:forceRatio() then
		pg.CameraFixMgr.GetInstance():SetForceRatio(slot0_1:forceRatio())
	end

	if not slot0_1._isCachedView then
		slot0_1:didEnter()
		slot0_1:ShowOrHideResUI(true)
	end

	if tobool(slot0_1:loadingQueue()) and slot0_1.contextData.resumeCallback then
		slot0_1.contextData.resumeCallback = nil

		slot0_1.contextData.resumeCallback()
	end

	slot0_1:emit(slot0_0.AVALIBLE)
	slot0_1:onUIAnimEnd(function ()
		local slot0
		slot0 = pg.SeriesGuideMgr.GetInstance()

		slot0:start({
			view = slot0_1.__cname,
			code = {
				pg.SeriesGuideMgr.CODES.MAINUI
			}
		})

		slot0 = pg.NewGuideMgr.GetInstance()

		slot0:OnSceneEnter({
			view = slot0_1.__cname
		})
	end)
end

slot0_0.closeView = function(slot0)
	if slot0.contextData.isLayer then
		slot0:emit(slot0_0.ON_CLOSE)
	else
		slot0:emit(slot0_0.ON_BACK)
	end
end

slot0_0.didEnter = function(slot0)
end

slot0_0.willExit = function(slot0)
end

slot0_0.exit = function(slot0)
	local slot1
	slot0.exited = true

	slot0:StopBgm()
	pg.DelegateInfo.Dispose(slot0)
	slot0:willExit()
	bindComponent(slot0, slot0._go, true)
	slot0:ShowOrHideResUI(false)
	slot0:DelFromOverlay(slot0:getDefaultUI())
	slot0:setLayerMgrRegister(false)
	slot0:detach()
	slot0:setAutoLoaderRegister(false)

	if slot0:forceRatio() then
		pg.CameraFixMgr.GetInstance():SetForceRatio(nil)
	end

	slot1 = pg.NewGuideMgr.GetInstance()

	slot1:OnSceneExit({
		view = slot0.__cname
	})

	slot1 = pg.NewStoryMgr.GetInstance()

	slot1:OnSceneExit({
		view = slot0.__cname
	})
	slot0:emit(slot0_0.DID_EXIT)
end

slot0_0.PlayUIAnimation = function(slot0, slot1, slot2, slot3_1)
	local slot4, slot5_1
	slot4 = slot1:GetComponent(typeof(Animation))
	slot5_1 = slot1:GetComponent(typeof(UIEventTrigger))

	slot5_1.didExit:RemoveAllListeners()
	slot5_1.didExit:AddListener(function ()
		slot5_1.didExit:RemoveAllListeners()
		slot3_1()
	end)
	slot4:Play(slot2)
end

slot0_0.attach = function(slot0, slot1)
end

slot0_0.ClearTweens = function(slot0, slot1)
	slot0:cleanManagedTween(slot1)
end

slot0_0.detach = function(slot0, slot1)
	slot0._isLoaded = false

	pg.DynamicBgMgr.GetInstance():ClearBg(slot0:getUIName())
	slot0:disposeEvent()
	slot0:ClearTweens(false)

	slot0._tf = nil
end

slot0_0.getTpl = function(slot0, slot1, slot2)
	slot3 = (slot2 or slot0._tf):Find(slot1)

	slot3:SetParent(slot0._tf, false)
	SetActive(slot3, false)

	return slot3
end

slot0_0.setSpriteTo = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot2:GetComponent(typeof(Image))
	slot4.sprite = slot0._tf:Find(slot1):GetComponent(typeof(Image)).sprite

	if slot3 then
		slot4:SetNativeSize()
	end
end

slot0_0.setImageAmount = function(slot0, slot1, slot2)
	slot1:GetComponent(typeof(Image)).fillAmount = slot2
end

slot0_0.setVisible = function(slot0, slot1)
	slot0:ShowOrHideResUI(slot1)

	if slot1 then
		slot0:OnVisible()
	else
		slot0:OnDisVisible()
	end

	setActiveViaLayer(slot0._tf, slot1)
end

slot0_0.OnVisible = function(slot0)
end

slot0_0.OnDisVisible = function(slot0)
end

slot0_0.onBackPressed = function(slot0)
	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

return slot0_0
