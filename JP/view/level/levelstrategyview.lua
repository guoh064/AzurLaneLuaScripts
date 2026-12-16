local slot0_0
slot0_0 = class("LevelStrategyView", import("..base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "LevelStrategyView"
end

slot0_0.downloadLevelStrategyRes = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1
	slot3_1 = pg.strategy_data_template[slot1.id]
	slot4 = {}

	if slot3_1 and noEmptyStr(slot3_1.icon) then
		table.insert(slot4, ResPathSupport.CombinePath(ResPathSupport.ConstPath.StrategyIcon, slot3_1.icon))
	end

	SplitPackConst.DownloadByLuaArr(slot4, function ()
		if slot0_1._state == slot0_0.STATES.DESTROY then
			return
		end

		slot2_1(slot3_1)
	end)
end

slot0_0.OnInit = function(slot0)
	slot0:InitUI()
	setActive(slot0._tf, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.OnDestroy = function(slot0)
	slot0.onConfirm = nil
	slot0.onCancel = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.setCBFunc = function(slot0, slot1, slot2)
	slot0.onConfirm = slot1
	slot0.onCancel = slot2
end

slot0_0.InitUI = function(slot0)
	slot0.icon = slot0._tf:Find("window/panel/item/icon_bg/icon")
	slot0.count = slot0._tf:Find("window/panel/item/icon_bg/count")
	slot0.name = slot0._tf:Find("window/panel/item/name")
	slot0.desc = slot0._tf:Find("window/panel/item/desc")
	slot0.btnCancel = slot0._tf:Find("window/panel/actions/cancel_button")
	slot0.btnUse = slot0._tf:Find("window/panel/actions/use_button")
	slot0.btnBack = slot0._tf:Find("top/btnBack")
	slot0.tips = slot0._tf:Find("window/panel/tips")
	slot0.txSwitch = findTF(slot0.btnUse, "switch")
	slot0.txUse = findTF(slot0.btnUse, "use")
end

slot0_0.set = function(slot0_1, slot1_1)
	slot0_1.strategy = slot1_1

	slot0_1:downloadLevelStrategyRes(slot1_1, function (slot0)
		slot0_1:setAfterDownload(slot1_1, slot0)
	end)
end

slot0_0.setAfterDownload = function(slot0_1, slot1, slot2)
	GetImageSpriteFromAtlasAsync("strategyicon/" .. slot2.icon, "", slot0_1.icon)

	if slot2.type == ChapterConst.StgTypeForm then
		setText(slot0_1.count, "")
		setActive(slot0_1.tips, true)
		setActive(slot0_1.txSwitch, true)
		setActive(slot0_1.txUse, false)
	elseif slot2.type == ChapterConst.StgTypeSpecialForm then
		setText(slot0_1.count, "")
		setActive(slot0_1.tips, true)
		setActive(slot0_1.txSwitch, true)
		setActive(slot0_1.txUse, false)
	else
		setText(slot0_1.count, slot1.count)
		setActive(slot0_1.tips, false)
		setActive(slot0_1.txSwitch, false)
		setActive(slot0_1.txUse, true)
	end

	setText(slot0_1.name, slot2.name)
	setText(slot0_1.desc, slot2.desc)
	onButton(slot0_1, slot0_1.btnBack, function ()
		if slot0_1.onCancel then
			slot0_1.onCancel()
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnCancel, function ()
		if slot0_1.onCancel then
			slot0_1.onCancel()
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnUse, function ()
		if slot0_1.onConfirm then
			slot0_1.onConfirm()
		end
	end, SFX_CONFIRM)
end

return slot0_0
