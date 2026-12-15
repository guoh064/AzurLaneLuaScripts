slot0 = class("VoteDiaplayPage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "VoteDisplay"
end

slot0.OnInit = function(slot0)
	slot0.paitingTF = findTF(slot0._tf, "painting")
	slot0.numberTxt = findTF(slot0._tf, "filter_bg/Text"):GetComponent(typeof(Text))
	slot0.nameTxt = findTF(slot0._tf, "frame/bg/name"):GetComponent(typeof(Text))
	slot0.enNameTxt = findTF(slot0._tf, "frame/bg/en_name"):GetComponent(typeof(Text))
	slot0.descTxt = findTF(slot0._tf, "frame/bg/scroll/desc"):GetComponent(typeof(Text))
	slot0.valueInput = findTF(slot0._tf, "frame/bg/InputField"):GetComponent(typeof(InputField))
	slot0.addBtn = findTF(slot0._tf, "frame/bg/add")
	slot0.miunsBtn = findTF(slot0._tf, "frame/bg/miuns")
	slot0.maxBtn = findTF(slot0._tf, "frame/bg/max")
	slot0.submitBtn = findTF(slot0._tf, "frame/bg/submit")
	slot0.rankTxt = findTF(slot0._tf, "frame/bg/rank"):GetComponent(typeof(Text))
	slot0.votesTxt = findTF(slot0._tf, "frame/bg/votes"):GetComponent(typeof(Text))
	slot0.shiptypeTxt = findTF(slot0._tf, "frame/bg/shiptype"):GetComponent(typeof(Text))
	slot0.nationImg = findTF(slot0._tf, "frame/bg/nation"):GetComponent(typeof(Image))
	slot0.bg1 = findTF(slot0._tf, "frame/bg/bg1")
	slot0.bg2 = findTF(slot0._tf, "frame/bg/bg2")
end

slot0.Open = function(slot0_1, slot1, slot2, slot3, slot4, slot5)
	slot0_1.callback = slot5

	assert(slot0_1.callback)

	slot0_1.maxValue = slot3
	slot0_1.rank = slot2
	slot0_1.value = 1

	setActive(slot0_1.bg1, not slot4)
	setActive(slot0_1.bg2, slot4)

	slot0_1.votes = slot4 or "-"

	setActive(slot0_1._tf, true)

	slot0_1.numberTxt.text = "X" .. slot3

	if slot1 ~= slot0_1.voteShip then
		slot0_1.voteShip = slot1

		slot0_1:Update(slot1)
	end

	onInputEndEdit(slot0_1, go(slot0_1.valueInput), function ()
		local slot1
		slot1 = tonumber(getInputText(go(slot0_1.valueInput)))

		if slot1 < 1 then
			slot0_1.value = 1
		elseif slot0_1.maxValue < slot1 then
			slot0_1.value = math.max(1, slot0_1.maxValue)
		else
			slot0_1.value = slot1
		end

		slot0_1:UpdateCnt()
	end)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.UpdateCnt = function(slot0)
	slot0.valueInput.text = slot0.value
end

slot0.Update = function(slot0_1, slot1)
	local slot2, slot3
	slot0_1.nameTxt.text = slot1:getShipName()
	slot0_1.enNameTxt.text = slot1:getEnName()
	slot0_1.descTxt.text = slot1:GetDesc()
	slot0_1.votesTxt.text = slot0_1.votes
	slot0_1.rankTxt.text = slot0_1.rank
	slot0_1.shiptypeTxt.text = slot1:getShipTypeName()
	slot2 = slot1:getNationality()
	slot3 = nil
	slot0_1.nationImg.sprite = (not slot2 or LoadSprite("prints/" .. nation2print(slot2) .. "_0")) and GetSpriteFromAtlas("ui/VoteUI_atlas", "nation")

	slot0_1:UpdateCnt()
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Close()
	end)
	onButton(slot0_1, slot0_1.addBtn, function ()
		if slot0_1.maxValue <= slot0_1.value then
			return
		end

		slot0_1.value = slot0_1.value + 1

		slot0_1:UpdateCnt()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.miunsBtn, function ()
		if slot0_1.value == 1 then
			return
		end

		slot0_1.value = slot0_1.value - 1

		slot0_1:UpdateCnt()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		if slot0_1.maxValue == 0 then
			return
		end

		slot0_1.value = slot0_1.maxValue

		slot0_1:UpdateCnt()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.submitBtn, function ()
		slot0_1.callback(slot0_1.value)
		slot0_1:Close()
	end, SFX_PANEL)

	slot0_1.paintingName = slot1:getPainting()

	LoadPaintingPrefabAsync(slot0_1.paitingTF, slot0_1.paintingName, slot0_1.paintingName, "jiesuan")
end

slot0.Close = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parent)
	setActive(slot0._tf, false)
	retPaintingPrefab(slot0.paitingTF, slot0.paintingName)

	slot0.callback = nil
	slot0.maxValue = 0
	slot0.rank = 0
	slot0.value = 1
	slot0.voteShip = nil
end

slot0.OnDestroy = function(slot0)
	slot0:Close()
end

return slot0
