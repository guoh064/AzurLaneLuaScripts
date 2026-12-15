slot0 = class("MonopolyPtPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0_1)
	onToggle(slot0_1, findTF(slot0_1._tf, "AD/toggle/1"), function ()
		slot0_1:changeToggle(1)
	end, SFX_CONFIRM)
	onToggle(slot0_1, findTF(slot0_1._tf, "AD/toggle/2"), function ()
		slot0_1:changeToggle(2)
	end, SFX_CONFIRM)
	onToggle(slot0_1, findTF(slot0_1._tf, "AD/toggle/3"), function ()
		slot0_1:changeToggle(3)
	end, SFX_CONFIRM)
	triggerToggle(findTF(slot0_1._tf, "AD/toggle/1"), true)
	onButton(slot0_1, findTF(slot0_1._tf, "AD/btnShop"), function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SHOP)
	end, SFX_CONFIRM)
	onButton(slot0_1, findTF(slot0_1._tf, "AD/btnGo"), function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.MONOPOLY_PT, {
			config_id = slot0_1.activity.id
		})
	end, SFX_CONFIRM)
end

slot0.changeToggle = function(slot0, slot1)
	for slot5 = 1, 3 do
		setActive(findTF(slot0._tf, "AD/toggle/" .. slot5 .. "/on/desc"), slot5 == slot1)
	end
end

slot0.OnFirstFlush = function(slot0)
	if slot0.ptData then
		slot0.ptData:Update(slot0.activity)
	else
		slot0.ptData = ActivityPtData.New(slot0.activity)
	end
end

slot0.OnUpdateFlush = function(slot0)
	local slot8, slot9
	if slot0.ptData then
		slot0.ptData:Update(slot0.activity)
	else
		slot0.ptData = ActivityPtData.New(slot0.activity)
	end

	slot1, slot2, slot3 = slot0.ptData:GetLevelProgress()
	slot4, slot5, slot6 = slot0.ptData:GetResProgress()
	slot7 = slot0.ptData:GetLevel()
	slot8 = 20 - slot7
	slot9 = math.floor(slot4 / 500) - slot7

	if slot8 < slot9 then
		slot9 = slot8
	end

	if slot8 == 0 then
		setActive(findTF(slot0._tf, "AD/clear"), true)
	else
		setActive(findTF(slot0._tf, "AD/clear"), false)
	end

	setActive(findTF(slot0._tf, "AD/count"), slot9 > 0)
	setText(findTF(slot0._tf, "AD/count/txt"), slot9)
end

return slot0
