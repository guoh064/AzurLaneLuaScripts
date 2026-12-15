local slot0_0
slot0_0 = class("GuildApplyRedPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "GuildApplyRedUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.iconTF = findTF(slot0._tf, "panel/frame/policy_container/input_frame/shipicon/icon"):GetComponent(typeof(Image))
	slot0.circle = findTF(slot0._tf, "panel/frame/policy_container/input_frame/shipicon/frame")
	slot0.manifesto = findTF(slot0._tf, "panel/frame/policy_container/input_frame/Text"):GetComponent(typeof(Text))
	slot0.starsTF = findTF(slot0._tf, "panel/frame/policy_container/input_frame/shipicon/stars")
	slot0.starTF = findTF(slot0._tf, "panel/frame/policy_container/input_frame/shipicon/stars/star")
	slot0.applyBtn = findTF(slot0._tf, "panel/frame/confirm_btn")
	slot0.cancelBtn = findTF(slot0._tf, "panel/frame/cancel_btn")
	slot0.nameTF = findTF(slot0._tf, "panel/frame/name"):GetComponent(typeof(Text))
	slot0.levelTF = findTF(slot0._tf, "panel/frame/info/level/Text"):GetComponent(typeof(Text))
	slot0.countTF = findTF(slot0._tf, "panel/frame/info/count/Text"):GetComponent(typeof(Text))
	slot0.flagName = findTF(slot0._tf, "panel/frame/policy_container/name/Text"):GetComponent(typeof(Text))
	slot0.policyTF = findTF(slot0._tf, "panel/frame/policy_container/policy/Text"):GetComponent(typeof(Text))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.applyBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			hideNo = true,
			yesText = "text_confirm",
			limit = 20,
			type = MSGBOX_TYPE_INPUT,
			placeholder = i18n("guild_request_msg_placeholder"),
			title = i18n("guild_request_msg_title"),
			onYes = function (slot0)
				slot0_1:emit(JoinGuildMediator.APPLY, slot0_1.guildVO.id, slot0)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0.guildVO = slot1

	slot0:UpdateApplyPanel()
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0_0.super.Show(slot0)
end

slot0_0.UpdateApplyPanel = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6_1
	slot1 = slot0_1.guildVO
	slot2 = Ship.New({
		configId = slot1:getCommader().icon
	})

	LoadSpriteAsync("QIcon/" .. slot2:getPainting(), function (slot0)
		slot0_1.iconTF.sprite = slot0
	end)

	slot3 = pg.ship_data_statistics[slot2.configId]
	slot0_1.manifesto.text = slot1.manifesto
	slot4 = slot0_1.starsTF.childCount

	for slot8 = slot4, slot3.star - 1 do
		cloneTplTo(slot0_1.starTF, slot0_1.starsTF)
	end

	for slot8 = 1, slot4 do
		setActive(slot0_1.starsTF:GetChild(slot8 - 1), slot8 <= slot3.star)
	end

	slot0_1.nameTF.text = slot1.name
	slot0_1.levelTF.text = slot1.level < 9 and "0" .. slot1.level or slot1.level
	slot0_1.countTF.text = slot1.memberCount .. "/" .. slot1:getMaxMember()
	slot0_1.flagName.text = slot1:getCommader().name
	slot0_1.policyTF.text = slot1:getPolicyName()
	slot5 = slot1:getCommader()
	slot6_1 = AttireFrame.attireFrameRes(slot5, slot5.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, slot5.propose)

	PoolMgr.GetInstance():GetPrefab("IconFrame/" .. slot6_1, slot6_1, true, function (slot0)
		if IsNil(slot0_1._tf) then
			return
		end

		if slot0_1.circle then
			slot0.name = slot6_1
			findTF(slot0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

			setParent(slot0, slot0_1.circle, false)
		else
			PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot6_1, slot6_1, slot0)
		end
	end)
end

slot0_0.Hide = function(slot0)
	local slot1
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)

	if slot0.circle.childCount > 0 then
		slot1 = slot0.circle:GetChild(0).gameObject

		PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot1.name, slot1.name, slot1)
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
