local slot0_0
slot0_0 = class("EducateUnlockTipLayer", import("..base.EducateBaseUI"))
slot0_0.UNLOCK_TYPE_SYSTEM = 1
slot0_0.UNLOCK_TYPE_SITE = 2
slot0_0.UNLOCK_TYPE_PLAN = 3
slot0_0.UNLOCK_NEW_SECRETARY = 4

slot0_0.getUIName = function(slot0)
	return "EducateUnlockTip"
end

slot0_0.init = function(slot0_1)
	slot0_1.anim = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:Find("anim_root"):GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot0_1._tipTF = slot0_1._tf:Find("anim_root/tip")
	slot0_1.contentTF = slot0_1._tipTF:Find("tip_bg/layout/title/name")

	setText(slot0_1._tipTF:Find("tip_bg/layout/title/unlock"), i18n("child_unlock_tip"))
end

slot0_0.didEnter = function(slot0)
	slot0:setContent()
end

slot0_0.setContent = function(slot0_1)
	local slot1_1
	slot1_1 = ""

	switch(slot0_1.contextData.type, {
		[slot0_0.UNLOCK_TYPE_SYSTEM] = function ()
			slot1_1 = EducateTipHelper.system_tip_list[slot0_1.contextData.single]
		end,
		[slot0_0.UNLOCK_TYPE_SITE] = function ()
			for slot3, slot4 in ipairs(slot0_1.contextData.list) do
				slot1_1 = slot1_1 .. pg.child_site[slot4].name .. " "
			end
		end,
		[slot0_0.UNLOCK_TYPE_PLAN] = function ()
			for slot3, slot4 in ipairs(slot0_1.contextData.list) do
				slot1_1 = slot1_1 .. pg.child_plan[slot4].name .. " "
			end
		end,
		[slot0_0.UNLOCK_NEW_SECRETARY] = function ()
			slot1_1 = i18n("child_unlock_new_secretary")
		end
	})
	setText(slot0_1.contentTF, shortenString(slot1_1, 15))
end

slot0_0.saveTipRecord = function(slot0_1)
	switch(slot0_1.contextData.type, {
		[slot0_0.UNLOCK_TYPE_SYSTEM] = function ()
			EducateTipHelper.SaveSystemUnlockTip(slot0_1.contextData.single)
		end,
		[slot0_0.UNLOCK_TYPE_SITE] = function ()
			for slot3, slot4 in ipairs(slot0_1.contextData.list) do
				EducateTipHelper.SaveSiteUnlockTipId(slot4)
			end
		end,
		[slot0_0.UNLOCK_TYPE_PLAN] = function ()
			for slot3, slot4 in ipairs(slot0_1.contextData.list) do
				EducateTipHelper.SavePlanUnlockTipId(slot4)
			end
		end
	})
end

slot0_0.onBackPressed = function(slot0)
end

slot0_0.willExit = function(slot0)
	slot0:saveTipRecord()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.contextData.onExit then
		slot0.contextData.onExit()
	end
end

return slot0_0
