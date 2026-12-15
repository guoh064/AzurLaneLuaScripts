slot0 = class("GuildOfficeSelectTaskPage", import("...base.GuildBasePage"))

slot0.getTargetUI = function(slot0)
	return "GuildTaskSelectBluePage", "GuildTaskSelectRedPage"
end

slot0.OnLoaded = function(slot0)
	slot0.uilist = UIItemList.New(slot0._tf:Find("frame/bg/scrollrect/content"), slot0._tf:Find("frame/bg/scrollrect/content/tpl"))
	slot0.closeBtn = slot0._tf:Find("frame/title/close")
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Close()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Close()
	end, SFX_PANEL)
end

slot0.Show = function(slot0, slot1, slot2)
	slot0.guild = slot1
	slot0.isAdmin = slot2

	setActive(slot0._tf, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0._tf:SetAsLastSibling()
	slot0:Update()
end

slot0.Update = function(slot0_1)
	local slot2_1
	slot2_1 = slot0_1.guild:getSelectableWeeklyTasks()

	slot0_1.uilist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = GuildTaskCard.New(slot2)
			slot4_2 = slot2_1[slot1 + 1]

			onButton(slot0_1, slot3_2.acceptBtn, function ()
				local slot0
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("guild_task_selecte_tip", slot4_2:getConfig("name")),
					onYes = function ()
						slot0_1:emit(GuildOfficeMediator.ON_SELECT_TASK, slot3_2.task.id)
						slot0_1:Close()
					end
				})
			end, SFX_PANEL)
			slot3_2:Update(slot4_2)
		end
	end)
	slot0_1.uilist:align(#slot2_1)
end

slot0.Close = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	setActive(slot0._tf, false)
end

slot0.OnDestroy = function(slot0)
	slot0:Close()
end

return slot0
