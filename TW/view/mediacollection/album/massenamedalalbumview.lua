local slot0_0
slot0_0 = class("MassenaMedalAlbumView", import(".MedalAlbumTemplateView"))
slot0_0.GROUP_ID = 50087
slot0_0.MEDAL_COUNT = 8
slot0_0.TASK_CLOSE_ANIM = "Anim_MedalAlbumMassenaPage_TaskView_Out"
slot0_0.TASK_CLOSE_ANIM_Time = 0.12
slot0_0.TASK_ANIM = "Anim_MedalAlbumMassenaPage_TaskView_TaskTpl_In"
slot0_0.TASK_ENTER_ANIM_Time = 0.27
slot0_0.TASK_Time = 0.08
slot0_0.DETAIL_CLOSE_ANIM = "Anim_MedalAlbumMassenaPage_DetailView_Out"
slot0_0.DETAIL_CLOSE_ANIM_Time = 0.1

slot0_0.getUIName = function(slot0)
	return "MedalAlbumMassenaPage"
end

slot0_0.didEnter = function(slot0_1)
	slot0_0.super.didEnter(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		quickPlayAnimation(slot0_1._tf, "Anim_MedalAlbumMassenaPage_Out")
		onDelayTick(function ()
			slot0_1:closeView()
		end, 0.1)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.bg, function ()
		quickPlayAnimation(slot0_1._tf, "Anim_MedalAlbumMassenaPage_Out")
		onDelayTick(function ()
			slot0_1:closeView()
		end, 0.1)
	end, SFX_PANEL)
end

return slot0_0
