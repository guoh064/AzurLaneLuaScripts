local slot0_0
slot0_0 = class("OtherworldBackHillScene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "OtherworldBackHillUI"
end

slot0_0.edge2area = {
	default = "_SDPlace"
}

slot0_0.init = function(slot0)
	local slot1, slot5
	slot0_0.super.init(slot0)

	slot0.top = slot0._tf:Find("top")
	slot0._bg = slot0._tf:Find("BG")
	slot0._map = slot0._tf:Find("map")

	for slot4 = 0, slot0._map.childCount - 1 do
		slot5 = slot0._map:GetChild(slot4)
		slot0["map_" .. go(slot5).name] = slot5
	end

	slot0._upper = slot0._tf:Find("upper")

	for slot4 = 0, slot0._upper.childCount - 1 do
		slot5 = slot0._upper:GetChild(slot4)
		slot0["upper_" .. go(slot5).name] = slot5
	end

	slot1 = slot0._tf
	slot0._SDPlace = slot1:Find("SDPlace")
	slot0.containers = {
		slot0._SDPlace
	}
	slot0._shipTpl = slot0._map:Find("ship")
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.OtherworldBackHillSceneGraph"))
	slot0.ptIconTF = slot0._tf:Find("top/Res/icon")
	slot0.ptValueTF = slot0._tf:Find("top/Res/Text")
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_1:SetNativeSizes()
	onButton(slot0_1, slot0_1._tf:Find("top/Back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Home"), function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.otherworld_backhill_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Terminal"), function ()
		slot0_1:emit(OtherworldBackHilllMediator.GO_SUBLAYER, Context.New({
			mediator = OtherworldTerminalMediator,
			viewComponent = OtherworldTerminalLayer
		}))
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("top/OtherWorld"), function ()
		local slot0
		slot0 = pg.SceneAnimMgr.GetInstance()

		slot0:OtherWorldCoverGoScene(SCENE.OTHERWORLD_MAP, {
			mode = OtherworldMapScene.MODE_BATTLE
		})
	end, SFX_CANCEL)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "maoxianzgonghui", function ()
		local slot0
		slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.OTHER_WORLD_TASK_ID)

		if not slot0 or slot0:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:emit(OtherworldBackHilllMediator.GO_SUBLAYER, Context.New({
			mediator = OtherWorldTaskMediator,
			viewComponent = OtherWorldTaskLayer
		}))
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jiujiushendian", function ()
		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.OTHER_WORLD_TEMPLE_SCENE)
	end)
	slot0_1:BindItemSkinShop()
	slot0_1:UpdateView()

	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.OTHER_WORLD_TERMINAL_LOTTERY_ID)

	if not slot1 then
		return
	end

	slot0_1.resId = pg.activity_random_award_template[slot1:getConfig("config_data")[1]].resource_type

	GetImageSpriteFromAtlasAsync(Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = slot0_1.resId
	}):getIcon(), "", slot0_1.ptIconTF)
	slot0_1:UpdateRes()
end

slot0_0.SetNativeSizes = function(slot0)
	eachChild(slot0._upper, function (slot0)
		local slot1, slot2
		slot2 = slot0
		slot1 = slot0.Find(slot2, "Image")
		slot2 = slot1 and slot1:GetComponent(typeof(Image))

		if slot2 then
			slot2:SetNativeSize()
		end
	end)
end

slot0_0.GongHuiTip = function()
	return getProxy(ActivityTaskProxy):getActTaskTip(ActivityConst.OTHER_WORLD_TASK_ID)
end

slot0_0.ShenDianTip = function()
	return ActivityItemPool.GetTempleRedTip(ActivityConst.OTHER_WORLD_TERMINAL_LOTTERY_ID)
end

slot0_0.TerminalTip = function()
	return TerminalAdventurePage.IsTip()
end

slot0_0.UpdateRes = function(slot0)
	setText(slot0.ptValueTF, getProxy(PlayerProxy):getData():getResource(slot0.resId))
end

slot0_0.UpdateView = function(slot0)
	setActive(slot0.upper_maoxianzgonghui:Find("Tip"), slot0_0.GongHuiTip())
	setActive(slot0.upper_jiujiushendian:Find("Tip"), slot0_0.ShenDianTip())
	setActive(slot0._tf:Find("top/Terminal/Tip"), slot0_0.TerminalTip())
end

slot0_0.UpdateActivity = function(slot0)
	slot0:UpdateView()
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

slot0_0.IsShowMainTip = function(slot0)
	if slot0 and not slot0:isEnd() then
		return slot0_0.GongHuiTip() or slot0_0.ShenDianTip()
	end
end

slot0_0.IsShowTip = function()
	return slot0_0.GongHuiTip() or slot0_0.ShenDianTip()
end

return slot0_0
