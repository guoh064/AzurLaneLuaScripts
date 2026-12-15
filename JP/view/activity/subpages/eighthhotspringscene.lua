local slot0_0
slot0_0 = class("EighthHotSpringScene", import("view.activity.BackHills.NewYearFestival.NewYearHotSpringScene"))

slot0_0.getUIName = function(slot0)
	return "EighthHotSpringUI"
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)
end

slot0_0.didEnter = function(slot0)
	slot0_0.super.didEnter(slot0)
	onButton(slot0, slot0._tf:Find("Top/Help"), function ()
		MsgboxMediator.ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.eighth_tip_spring.tip,
			contextSprites = {
				{
					path = "props/eighthwenquanshoupai",
					name = "eighthwenquanshoupai"
				}
			}
		})
	end, SFX_PANEL)
	setImageSprite(slot0.top:Find("Ticket/Icon"), LoadSprite("props/eighthwenquanshoupai", "eighthwenquanshoupai"))
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)
end

return slot0_0
