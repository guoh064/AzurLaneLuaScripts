slot0 = class("ShipSkinCard")

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.Ctor = function(slot0, slot1)
	slot0.go = slot1
	slot0.tr = slot1.transform
	slot0.painting = findTF(slot0.tr, "bg/mask/painting")
	slot0.paintingDefaultAngle = slot0.painting.localEulerAngles
	slot0.nameBar = findTF(slot0.tr, "bg/desc/name_bar")
	slot0.name = findTF(slot0.nameBar, "name")
	slot0.effectBar = findTF(slot0.tr, "bg/desc/effect_bar")
	slot0.effect = findTF(slot0.effectBar, "effect")
	slot0.bgUsing = findTF(slot0.tr, "bg/bg_using")
	slot0.bgMark = findTF(slot0.tr, "bg/bg_mark")
	slot0.picNotBuy = findTF(slot0.bgMark, "bg/pic_not_buy")
	slot0.picActivity = findTF(slot0.bgMark, "bg/pic_activity")
	slot0.picPropose = findTF(slot0.bgMark, "bg/pic_propose")
	slot0.picShare = findTF(slot0.bgMark, "bg/pic_share")
	slot0.outline = findTF(slot0.tr, "bg/outline")
	slot0.tags = findTF(slot0.tr, "bg/tags")
	slot0.timelimitTag = findTF(slot0.tr, "bg/timelimit")
	slot0.timelimitTimeTxt = findTF(slot0.tr, "bg/timelimit_time")
	slot0.shareFlag = findTF(slot0.tr, "bg/share")
	slot0.changeSkinTF = findTF(slot0.tr, "bg/change_skin")
	slot0.changeSkinToggle = ChangeSkinToggle.New(findTF(slot0.changeSkinTF, "ToggleUI"))

	setActive(slot0.changeSkinTF, false)
	setActive(slot0.timelimitTag, false)
	setActive(slot0.timelimitTimeTxt, false)

	slot0.hideObjToggleTF = findTF(slot0.tr, "hideObjToggle")

	setActive(slot0.hideObjToggleTF, false)

	slot0.hideObjToggle = GetComponent(slot0.hideObjToggleTF, typeof(Toggle))

	setText(findTF(slot0.hideObjToggleTF, "Label"), i18n("paint_hide_other_obj_tip"))
end

slot0.updateSkin = function(slot0_1, slot1, slot2)
	local slot3
	if slot0_1.skin ~= slot1 or slot0_1.own ~= slot2 then
		slot0_1.skin = slot1
		slot0_1.own = slot2

		setActive(slot0_1.nameBar, true)
		setActive(slot0_1.effectBar, false)
		setActive(slot0_1.shareFlag, false)
		setText(slot0_1.name, shortenString(slot1.name, 7))

		slot3 = not slot2

		setActive(slot0_1.bgMark, slot3)

		if slot3 then
			setActive(slot0_1.picNotBuy, false)
			setActive(slot0_1.picActivity, false)
			setActive(slot0_1.picPropose, false)
			setActive(slot0_1.picShare, false)

			if slot1.skin_type == ShipSkin.SKIN_TYPE_PROPOSE then
				setActive(slot0_1.picPropose, true)
			elseif slot0_1.skin.shop_id > 0 then
				setActive(slot0_1.picNotBuy, true)
			elseif _.any(pg.activity_shop_template.all, function (slot0)
				local slot1
				slot1 = pg.activity_shop_template[slot0]

				return slot1.commodity_type == DROP_TYPE_SKIN and slot1.commodity_id == slot0_1.skin.id
			end) or _.any(pg.activity_shop_extra.all, function (slot0)
				local slot1
				slot1 = pg.activity_shop_extra[slot0]

				return slot1.commodity_type == DROP_TYPE_SKIN and slot1.commodity_id == slot0_1.skin.id
			end) then
				setActive(slot0_1.picActivity, true)
			else
				setActive(slot0_1.picActivity, true)
			end
		end

		setActive(slot0_1.tags, true)

		for slot7 = 0, slot0_1.tags.childCount - 1 do
			setActive(slot0_1.tags:GetChild(slot7), false)
		end

		_.each(slot1.tag, function (slot0)
			setActive(slot0_1.tags:Find("tag" .. slot0), true)
		end)
		slot0_1:flushSkin()
	end
end

slot0.updateData = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot11
	if slot0_1.ship ~= slot1 or slot0_1.skin ~= slot2 or slot0_1.own ~= slot3 or slot0_1.skinId ~= slot2.id then
		local slot10_1
		slot0_1.ship = slot1
		slot0_1.skin = slot2
		slot0_1.own = slot3
		slot0_1.skinId = slot0_1.skin.id
		slot4 = ShipSkin.GetChangeSkinData(slot0_1.skin.id)

		if slot3 and slot4 then
			setActive(slot0_1.changeSkinTF, true)
		else
			setActive(slot0_1.changeSkinTF, false)
		end

		if slot4 then
			slot0_1.changeSkinToggle:setShipData(slot0_1.skin.id, slot0_1.ship:GetShipPhantomMark())
			setActive(slot0_1.changeSkinTF, not slot0_1.changeSkinToggle:IsAsmrSkin())
		end

		setActive(slot0_1.nameBar, true)
		setActive(slot0_1.effectBar, false)
		setText(slot0_1.name, shortenString(slot2.name, 7))

		slot5 = slot0_1.skin.id == slot0_1.ship:getConfig("skin_id")
		slot6 = ShipSkin.IsShareSkin(slot0_1.ship, slot0_1.skin.id)
		slot7 = false

		if slot6 then
			slot7 = ShipSkin.CanUseShareSkinForShip(slot0_1.ship, slot0_1.skin.id)
		end

		setActive(slot0_1.shareFlag, slot6)

		slot8 = not slot5 and not slot3 or slot6 and not slot7

		setActive(slot0_1.bgMark, slot8)

		if slot8 then
			setActive(slot0_1.picNotBuy, false)
			setActive(slot0_1.picActivity, false)
			setActive(slot0_1.picPropose, false)
			setActive(slot0_1.picShare, false)

			if slot2.skin_type == ShipSkin.SKIN_TYPE_PROPOSE then
				setActive(slot0_1.picPropose, true)
			elseif not slot3 and slot0_1.skin.shop_id > 0 then
				setActive(slot0_1.picNotBuy, true)
			elseif not slot3 and (_.any(pg.activity_shop_template.all, function (slot0)
				local slot1
				slot1 = pg.activity_shop_template[slot0]

				return slot1.commodity_type == DROP_TYPE_SKIN and slot1.commodity_id == slot0_1.skin.id
			end) or _.any(pg.activity_shop_extra.all, function (slot0)
				local slot1
				slot1 = pg.activity_shop_extra[slot0]

				return slot1.commodity_type == DROP_TYPE_SKIN and slot1.commodity_id == slot0_1.skin.id
			end)) then
				setActive(slot0_1.picActivity, true)
			elseif slot6 and not slot7 then
				setActive(slot0_1.picShare, true)
			else
				setActive(slot0_1.picActivity, true)
			end
		end

		setActive(slot0_1.tags, true)

		for slot12 = 0, slot0_1.tags.childCount - 1 do
			setActive(slot0_1.tags:GetChild(slot12), false)
		end

		_.each(slot2.tag, function (slot0)
			setActive(slot0_1.tags:Find("tag" .. slot0), true)
		end)
		slot0_1:flushSkin()

		slot9 = slot0_1.skin.id

		if ShipSkin.IsChangeSkin(slot0_1.skin.id) then
			slot9 = ShipSkin.GetChangeSkinMainId(slot0_1.skin.id)
		end

		slot10_1 = getProxy(ShipSkinProxy)
		slot11 = slot10_1
		slot10_1 = slot10_1.getSkinById(slot11, slot9)
		slot11 = slot10_1 and slot10_1:isExpireType() and not slot10_1:isExpired()

		setActive(slot0_1.timelimitTag, slot11)
		setActive(slot0_1.timelimitTimeTxt, slot11)

		if slot0_1.skinTimer then
			slot0_1.skinTimer:Stop()
		end

		if slot11 then
			slot0_1.skinTimer = Timer.New(function ()
				setText(slot0_1.timelimitTimeTxt:Find("Text"), skinTimeStamp(slot10_1:getRemainTime()))
			end, 1, -1)

			slot0_1.skinTimer:Start()
			slot0_1.skinTimer.func()
		end
	end
end

slot0.updateSelected = function(slot0, slot1)
	if slot0.selected ~= slot1 then
		slot0.selected = slot1

		setActive(slot0.outline, tobool(slot0.selected))
	end
end

slot0.updateUsing = function(slot0, slot1)
	if slot0.using ~= slot1 then
		slot0.using = slot1

		setActive(slot0.bgUsing, slot0.using)
	end
end

slot0.flushSkin = function(slot0)
	slot0:loadPainting()
end

slot0.clearPainting = function(slot0)
	if slot0.paintingName then
		slot0:GetLoader():RemoveInst(slot0.painting)

		slot0.paintingName = nil
	end
end

slot0.loadPainting = function(slot0)
	local slot3
	slot1 = nil
	slot0.paintingName = (HXSet.isHx() or slot0.skin.painting) and (slot0.skin.painting_hx ~= "" and slot0.skin.painting_hx or slot0.skin.painting) or "unknown"

	setActive(slot0.hideObjToggle, checkABExist("painting/" .. slot0.paintingName .. "_n"))

	slot0.hideObjToggle.isOn = PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot0.paintingName, 0) ~= 0
	slot3 = slot0:GetLoader()

	slot3:GetPaintingPrefab({
		slot0.painting,
		slot0.paintingName,
		"pifu",
		[6] = {
			skinID = slot0.skin.id,
			rotateZ = slot0.paintingDefaultAngle
		}
	}, true, nil)
end

slot0.clear = function(slot0)
	slot0:clearPainting()

	slot0.skin = nil
	slot0.selected = nil
	slot0.using = nil

	if slot0.skinTimer then
		slot0.skinTimer:Stop()

		slot0.skinTimer = nil
	end
end

return slot0
