local slot0_0
slot0_0 = class("IslandRemindMsgboxWindow", import(".IslandCommonMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandCommonMsgBoxWithRemind"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.remindToggle = slot0._tf:Find("remind")

	setText(slot0._tf:Find("remind/Text"), i18n("island_no_remind_today"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1.onYes then
			slot0_1.onYes()
		end

		slot0_1:SaveValue(slot0_1.settings.key, slot0_1.flag and GetZeroTime() or 0)
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.OnShow = function(slot0)
	local slot1
	slot0_0.super.OnShow(slot0)

	slot1 = slot0.settings
	slot0.flag = false

	assert(slot1.key)
	slot0:Flush(slot1)
end

slot0_0.Flush = function(slot0_1, slot1)
	onToggle(slot0_1, slot0_1.remindToggle, function (slot0)
		slot0_1.flag = slot0
	end, SFX_PANEL)
	triggerToggle(slot0_1.remindToggle, slot0_1.flag)
end

slot0_0.SaveValue = function(slot0, slot1, slot2)
	PlayerPrefs.SetInt(slot1, slot2)
	PlayerPrefs.Save()
end

return slot0_0
