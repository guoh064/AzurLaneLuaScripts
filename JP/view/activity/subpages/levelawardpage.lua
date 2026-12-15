local slot0_0
slot0_0 = class("LevelAwardPage", import("...base.BaseActivityPage"))

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"ui/activityuipage/level_award_atlas"
	}

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.award = slot0._tf:Find("scroll/award")
	slot0.content = slot0._tf:Find("scroll/content")
	slot0.scrollTF = slot0._tf:Find("scroll")
	slot0.pageSignDownTF = slot0._tf:Find("sign")
	slot0.pageSignUpTF = slot0._tf:Find("sign_up")
end

slot0_0.OnDataSetting = function(slot0)
	slot0.config = pg.activity_level_award[slot0.activity:getConfig("config_id")]
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot5, slot7, slot8, slot9, slot10, slot11, slot15, slot16, slot17
	setActive(slot0_1.award, false)

	for slot4 = 1, #slot0_1.config.front_drops do
		local slot6_1
		slot5 = slot0_1.config.front_drops[slot4]
		slot6_1 = slot5[1]
		slot7 = cloneTplTo(slot0_1.award, slot0_1.content, "award" .. tostring(slot4))
		slot8 = slot7:Find("limit_label/labelLevel")
		slot9 = slot7:Find("btnAchieve")
		slot10 = slot7:Find("items")
		slot11 = slot7:Find("item")

		setActive(slot11, false)

		slot15 = slot8

		GetImageSpriteFromAtlasAsync("ui/activityuipage/level_award_atlas", tostring(slot6_1), slot15, true)

		for slot15 = 2, #slot5 do
			local slot18_1
			slot16 = cloneTplTo(slot11, slot10)
			slot17 = slot5[slot15]
			slot18_1 = {
				type = slot17[1],
				id = slot17[2],
				count = slot17[3]
			}

			updateDrop(slot16, slot18_1)
			onButton(slot0_1, slot16, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot18_1)
			end, SFX_PANEL)
		end

		onButton(slot0_1, slot9, function ()
			slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.activity.id,
				arg1 = slot6_1
			})
		end, SFX_PANEL)
		onScroll(slot0_1, slot0_1.scrollTF, function (slot0)
			setActive(slot0_1.pageSignDownTF, slot0.y > 0.01)
			setActive(slot0_1.pageSignUpTF, slot0.y < 0.99)
		end)
	end

	onScroll(slot0_1, slot0_1.scrollTF, function (slot0)
		setActive(slot0_1.pageSignDownTF, slot0.y > 0.01)
		setActive(slot0_1.pageSignUpTF, slot0.y < 0.99)
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot5, slot6, slot9
	for slot4 = 1, #slot0.config.front_drops do
		slot5 = slot0.config.front_drops[slot4]
		slot6 = slot0.content:Find("award" .. tostring(slot4))
		slot7 = slot6:Find("btnAchieve")
		slot8 = slot6:Find("achieve_sign")
		slot9 = _.include(slot0.activity.data1_list, slot5[1])

		if slot9 then
			slot6.transform:SetAsLastSibling()
		end

		setGray(slot6:Find("limit_label"), slot9)
		setGray(slot6:Find("items"), slot9)
		setActive(slot8, slot9)
		setActive(slot7, slot5[1] <= slot0.shareData.player.level and not slot9)
	end
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
