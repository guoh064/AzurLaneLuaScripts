local slot0, slot1_0
slot0 = class("ReversePacmanBuffControl")
slot1_0 = 155

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.binder = slot1
	slot0._tf = slot2
	slot0._tpls = slot0._tf:Find("tpls")
	slot0.container = slot0._tf:Find("map")
	slot0.selectPanel = slot0._tf:Find("map/select")

	setActive(slot0.selectPanel, false)

	slot0.bubbleTF = slot0._tf:Find("map/bubble")

	setActive(slot0.bubbleTF, false)

	slot0.uiList = UIItemList.New(slot0._tf:Find("buffs/list"), slot0._tf:Find("buffs/list/tpl"))
end

slot0.SetUp = function(slot0_1, slot1, slot2, slot3, slot4)
	slot0_1.map = slot3
	slot0_1.gameController = slot4
	slot0_1.buffIds = {}
	slot0_1.buffCntDic = {}

	for slot8, slot9 in ipairs(slot1) do
		if slot9 ~= 0 then
			table.insert(slot0_1.buffIds, slot9)

			slot0_1.buffCntDic[slot9] = slot2[slot8]
		end
	end

	slot0_1.uiList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdataBuffTpl(slot0_1.buffIds[slot1 + 1], slot2)
		end
	end)
	slot0_1.uiList:align(#slot0_1.buffIds)
	slot0_1:AddListener()
end

slot0.AddListener = function(slot0_1)
	onButton(slot0_1.binder, slot0_1.selectPanel:Find("cancel"), function ()
		slot0_1:HideSelectPanel()
	end)
	onButton(slot0_1.binder, slot0_1.selectPanel:Find("ok/sure"), function ()
		if not slot0_1.gameController:CanCastBuff(slot0_1.selectedId, slot0_1.selectCell) then
			return
		end

		slot0_1:CastBuff(slot0_1.selectedId, slot0_1.selectCell)
		slot0_1.binder:emit(ReversePacmanConst.EVENT.CAST, {
			buffId = slot0_1.selectedId,
			cell = slot0_1.selectCell
		})
	end)
	slot0_1.binder:bind(ReversePacmanConst.EVENT.PICK, function (slot0, slot1)
		slot0_1:ShowBubble(slot1.buff.id, slot0_1.map:GetCellByLocalPos({
			x = slot1.ship.x,
			y = slot1.ship.y
		}))
	end)
	slot0_1:AddDragMove()
end

slot0.AddDragMove = function(slot0_1)
	local slot1, slot2, slot3_1, slot4_1
	slot1 = slot0_1.selectPanel
	slot2 = GetOrAddComponent(slot1:Find("move"), typeof(EventTriggerListener))
	slot3_1 = GameObject.Find("UICamera")
	slot3_1 = slot3_1:GetComponent(typeof(Camera))

	slot4_1 = function(slot0)
		local slot1, slot2
		slot1 = LuaHelper.ScreenToLocal(slot0_1.container, slot0, slot3_1)
		slot2 = slot0_1.map:GetCellByLocalPos({
			x = slot1.x,
			y = slot1.y + slot1_0
		})

		if not slot2 then
			return
		end

		slot0_1:SetSelectCell(slot2)
	end

	slot2:AddBeginDragFunc(function (slot0, slot1)
		slot4_1(slot1.position)
	end)
	slot2:AddDragFunc(function (slot0, slot1)
		slot4_1(slot1.position)
	end)
end

slot0.SetSelectCell = function(slot0, slot1)
	slot0.selectCell = slot1

	setLocalPosition(slot0.selectPanel, slot0.map:GetLocalPosInMap(slot1.x, slot1.y))

	slot2 = slot0.gameController:CanCastBuff(slot0.selectedId, slot1)

	setActive(slot0.selectPanel:Find("ok"), slot2)
	setActive(slot0.selectPanel:Find("no"), not slot2)
end

slot0.UpdataBuffTpl = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	slot2_1.name = slot1_1
	slot3 = pg.activity_chasing_skill[slot1_1]

	setText(slot2_1:Find("name"), slot3.name)
	LoadImageSpriteAsync(slot3.icon, "", slot2_1:Find("icon"))

	slot4_1 = slot0_1.buffCntDic[slot1_1]

	setText(slot2_1:Find("icon/corner/Text"), slot0_1.buffCntDic[slot1_1])
	setTextColor(slot2_1:Find("icon/corner/Text"), slot4_1 > 0 and Color.NewHex("#FFFFFF") or Color.NewHex("#FF6D6D"))
	setTextColor(slot2_1:Find("name"), slot4_1 > 0 and Color.NewHex("#FFFFFF") or Color.NewHex("#7C7E81"))
	onButton(slot0_1.binder, slot2_1, function ()
		if slot4_1 <= 0 then
			return
		end

		if LeanTween.isTweening(go(slot2_1:Find("icon/mask"))) then
			return
		end

		slot0_1:ShowSelectPanel(slot1_1)
	end)
end

slot0.ShowSelectPanel = function(slot0, slot1)
	slot0.selectedId = slot1
	slot2 = slot0.selectPanel:Find("icon")

	LoadImageSpriteAtlasAsync("ui/reversepacmanui_atlas", "game_icon_buff_" .. slot0.selectedId, slot2, true)
	setImageAlpha(slot2, 1)
	blinkAni(go(slot2), 0.2)
	slot0:SetSelectCell(slot0.map:GetCenterCell())
	setActive(slot0.selectPanel, true)
end

slot0.HideSelectPanel = function(slot0)
	local slot1
	setActive(slot0.selectPanel, false)

	slot1 = slot0.selectPanel:Find("icon")

	if LeanTween.isTweening(go(slot1)) then
		LeanTween.cancel(go(slot1))
	end
end

slot0.CastBuff = function(slot0, slot1, slot2)
	if slot1 == ReversePacmanConst.BUFF.BLOCK then
		slot0:ShowBubble(slot1, slot2)
	end

	slot0:SetBuffCD(slot1)
	slot0:HideSelectPanel()
end

slot0.GetBubbleTip = function(slot0, slot1)
	if slot1 == ReversePacmanConst.BUFF.BLOCK then
		return i18n("reverse_pacman_cast_block")
	elseif slot1 == ReversePacmanConst.BUFF.SPEED then
		return i18n("reverse_pacman_pick_speed")
	elseif slot1 == ReversePacmanConst.BUFF.GIANT then
		return i18n("reverse_pacman_pick_giant")
	end

	return ""
end

slot0.ShowBubble = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8
	if LeanTween.isTweening(go(slot0_1.bubbleTF)) then
		LeanTween.cancel(go(slot0_1.bubbleTF))
	end

	setActive(slot0_1.bubbleTF, true)

	slot5 = slot0_1.bubbleTF

	setText(slot5:Find("Text"), slot0_1:GetBubbleTip(slot1))

	slot4 = slot0_1.map
	slot4 = slot4:GetLocalPosInMap(slot2.x, slot2.y)

	setLocalPosition(slot0_1.bubbleTF, slot4)
	setCanvasGroupAlpha(slot0_1.bubbleTF, 1)

	slot6 = slot0_1.gameController
	slot6 = slot6:GetGameplayDuration(1)
	slot7 = LeanTween.moveLocalY(go(slot0_1.bubbleTF), slot4.y + 80, slot6)

	slot7:setEase(LeanTweenType.easeOutCubic)

	slot8 = LeanTween.alphaCanvas(GetOrAddComponent(slot0_1.bubbleTF, typeof(CanvasGroup)), 0, slot6 * 0.6)
	slot8 = slot8:setDelay(slot6 * 0.4)

	slot8:setOnComplete(System.Action(function ()
		setActive(slot0_1.bubbleTF, false)
	end))
end

slot0.SetBuffCD = function(slot0_1, slot1_1)
	local slot3, slot6, slot2_1, slot4_1, slot5_1
	slot0_1.buffCntDic[slot1_1] = slot0_1.buffCntDic[slot1_1] - 1
	slot2_1 = slot0_1.uiList.container:Find(tostring(slot1_1))

	if slot0_1.buffCntDic[slot1_1] <= 0 then
		slot0_1:UpdataBuffTpl(slot1_1, slot2_1)

		return
	end

	slot3 = slot0_1.gameController
	slot3 = slot3:GetGameplayDuration(pg.activity_chasing_skill[slot1_1].cd)
	slot4_1 = slot2_1:Find("icon/mask")
	slot5_1 = slot4_1:GetComponent(typeof(Image))

	setActive(slot4_1, true)
	setTextColor(slot2_1:Find("name"), Color.NewHex("#7C7E81"))

	slot6 = LeanTween.value(go(slot4_1), 1, 0, slot3)
	slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
		slot5_1.fillAmount = slot0
	end))

	slot6:setOnComplete(System.Action(function ()
		setActive(slot4_1, false)
		slot0_1:UpdataBuffTpl(slot1_1, slot2_1)
	end))
end

slot0.Update = function(slot0, slot1)
end

slot0.Dispose = function(slot0)
	slot1 = slot0.uiList

	slot1:eachActive(function (slot0, slot1)
		if LeanTween.isTweening(go(slot1:Find("icon/mask"))) then
			LeanTween.cancel(go(slot1:Find("icon/mask")))
		end
	end)

	if LeanTween.isTweening(go(slot0.bubbleTF)) then
		LeanTween.cancel(go(slot0.bubbleTF))
	end
end

return slot0
