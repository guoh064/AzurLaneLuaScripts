local slot0, slot1_0
slot0 = class("GuildOfficeLogPage", import("....base.BaseSubView"))
slot1_0 = {
	{
		GuildConst.TYPE_SUPPLY,
		GuildConst.START_BATTLE,
		GuildConst.TECHNOLOGY
	},
	{
		GuildConst.TYPE_DONATE,
		GuildConst.WEEKLY_TASK
	},
	{
		GuildConst.TECHNOLOGY_OVER,
		GuildConst.SWITCH_TOGGLE
	}
}

slot0.Flag2Filter = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot1_0) do
		if bit.band(slot1, bit.lshift(1, slot6)) > 0 then
			for slot12, slot13 in ipairs(slot7) do
				table.insert(slot2, slot13)
			end
		end
	end

	return slot2
end

slot0.getUIName = function(slot0)
	return "GuildOfficeLogPage"
end

slot0.OnLoaded = function(slot0)
	slot0.uilist = UIItemList.New(slot0._tf:Find("frame/window/sliders/list/content"), slot0._tf:Find("frame/window/sliders/list/content/tpl"))

	setText(slot0._tf:Find("frame/window/top/bg/infomation/title"), i18n("guild_log_title"))

	slot1 = slot0._tf
	slot0.btnAll = slot1:Find("frame/window/sliders/filter/1")
	slot0.btns = {
		slot0._tf:Find("frame/window/sliders/filter/2"),
		slot0._tf:Find("frame/window/sliders/filter/3"),
		slot0._tf:Find("frame/window/sliders/filter/4")
	}
end

slot0.OnInit = function(slot0_1)
	local slot3, slot4_1, slot5_1
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/window/top/btnBack"), function ()
		slot0_1:Close()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame"), function ()
		slot0_1:Close()
	end, SFX_PANEL)

	slot4_1 = function()
		slot0_1:SelectAll()
	end

	slot5_1 = SFX_PANEL

	onButton(slot0_1, slot0_1.btnAll, slot4_1, slot5_1)

	for slot4_1, slot5_1 in ipairs(slot0_1.btns) do
		onButton(slot0_1, slot5_1, function ()
			if slot0_1.allFlags ~= slot0_1.flags and bit.band(slot0_1.flags, bit.lshift(1, slot4_1)) > 0 then
				slot0_1:UnSelectFlag(slot4_1, slot5_1)
			else
				slot0_1:SelectFlag(slot4_1, slot5_1)
			end
		end, SFX_PANEL)
	end
end

slot0.SelectAll = function(slot0)
	slot0.flags = 0

	for slot4, slot5 in pairs(slot0.btns) do
		setActive(slot5:Find("sel"), false)

		slot0.flags = bit.bor(slot0.flags, bit.lshift(1, slot4))
	end

	setActive(slot0.btnAll:Find("sel"), true)
	slot0:Filter()
end

slot0.UnSelectFlag = function(slot0, slot1, slot2)
	local slot3
	setActive(slot2:Find("sel"), false)

	slot3 = bit.bxor(slot0.flags, bit.lshift(1, slot1))

	if slot3 == 0 then
		slot0:SelectAll()
	else
		slot0.flags = slot3

		slot0:Filter()
	end
end

slot0.SelectFlag = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4
	slot3 = slot0_1.flags

	slot4 = function()
		setActive(slot2_1:Find("sel"), true)
		setActive(slot0_1.btnAll:Find("sel"), false)

		slot0_1.flags = bit.bor(slot0_1.flags, bit.lshift(1, slot1_1))

		slot0_1:Filter()
	end

	if slot3 ~= slot0_1.allFlags and slot0_1.allFlags == bit.bor(slot0_1.flags, bit.lshift(1, slot1_1)) then
		slot0_1:SelectAll()
	elseif slot3 == slot0_1.allFlags then
		slot0_1.flags = 0

		slot4()
	else
		slot4()
	end
end

slot0.Show = function(slot0, slot1)
	slot0.guild = slot1

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	setActive(slot0._tf, true)
	triggerButton(slot0.btnAll)

	slot0.allFlags = slot0.flags
end

slot0.Filter = function(slot0_1)
	local slot2, slot3
	slot2 = slot0_1.guild:getCapitalLogs()
	slot0_1.displays = {}
	slot3 = slot0_1:Flag2Filter(slot0_1.flags)

	for slot7, slot8 in ipairs(slot2) do
		if slot8:IsSameType(slot3) then
			table.insert(slot0_1.displays, slot8)
		end
	end

	slot0_1.uilist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setText(slot2, slot0_1.displays[slot1 + 1]:getText())
		end
	end)
	slot0_1.uilist:align(#slot0_1.displays)
end

slot0.Close = function(slot0)
	setActive(slot0._tf, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0.OnDestroy = function(slot0)
	slot0:Close()
end

return slot0
