local slot0_0
slot0_0 = class("ZProjectPage", import(".TemplatePage.PreviewTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.awardTF = slot0._tf:Find("AD/award")
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1_1
	slot0_0.super.OnFirstFlush(slot0_1)

	slot1_1 = slot0_1.activity
	slot1_1 = slot1_1:getConfig("config_client").drop

	updateDrop(slot0_1.awardTF, slot1_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot1_1)
	end, SFX_PANEL)
end

return slot0_0
