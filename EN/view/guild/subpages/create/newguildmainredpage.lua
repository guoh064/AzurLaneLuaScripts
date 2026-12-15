local slot0_0
slot0_0 = class("NewGuildMainRedPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "NewGuildRedUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.nameInput = findTF(slot0._tf, "bg/frame/name_bg/input"):GetComponent(typeof(InputField))
	slot0.manifestoInput = findTF(slot0._tf, "bg/frame/policy_container/input_frame/input"):GetComponent(typeof(InputField))
	slot0.relaxToggle = findTF(slot0._tf, "bg/frame/policy_container/policy/relax")
	slot0.powerToggle = findTF(slot0._tf, "bg/frame/policy_container/policy/power")
	slot0.cancelBtn = findTF(slot0._tf, "bg/frame/cancel_btn")
	slot0.confirmBtn = findTF(slot0._tf, "bg/frame/confirm_btn")
	slot0.costTF = findTF(slot0._tf, "bg/frame/confirm_btn/print_container/Text"):GetComponent(typeof(Text))
end

slot0_0.OnInit = function(slot0_1)
	local slot1_1
	slot1_1 = pg.gameset.create_guild_cost.key_value
	slot0_1.costTF.text = slot1_1

	onInputChanged(slot0_1, slot0_1.nameInput, function ()
		local slot1, slot2
		slot1, slot2 = wordVer(getInputText(slot0_1.nameInput), {
			isReplace = true
		})

		if slot1 > 0 then
			setInputText(slot0_1.nameInput, slot2)
		end
	end)
	onInputChanged(slot0_1, slot0_1.manifestoInput, function ()
		local slot1, slot2
		slot1, slot2 = wordVer(getInputText(slot0_1.manifestoInput), {
			isReplace = true
		})

		if slot1 > 0 then
			setInputText(slot0_1.manifestoInput, slot2)
		end
	end)
	onToggle(slot0_1, slot0_1.relaxToggle, function (slot0)
		if slot0 then
			slot0_1.newGuildVO:setPolicy(GuildConst.POLICY_TYPE_RELAXATION)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.powerToggle, function (slot0)
		if slot0 then
			slot0_1.newGuildVO:setPolicy(GuildConst.POLICY_TYPE_POWER)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		if slot0_1.onCancel then
			slot0_1.onCancel()
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot1, slot2, slot3, slot4, slot5
		slot0_1.newGuildVO:setName(slot0_1.nameInput.text)

		slot1 = slot0_1.manifestoInput.text
		slot2 = wordVer(slot1)

		slot0_1.newGuildVO:setManifesto(slot1)

		slot3 = slot0_1.newGuildVO:getName()

		if not slot3 or slot3 == "" then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_create_error_noname"))

			return
		end

		if not nameValidityCheck(slot3, 0, 20, {
			"spece_illegal_tip",
			"login_newPlayerScene_name_tooShort",
			"login_newPlayerScene_name_tooLong",
			"err_name_existOtherChar"
		}) then
			return
		end

		if not slot0_1.newGuildVO:getFaction() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_create_error_nofaction"))

			return
		end

		if not slot0_1.newGuildVO:getPolicy() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_create_error_nopolicy"))

			return
		end

		slot4 = slot0_1.newGuildVO:getManifesto()

		if not slot4 or slot4 == "" then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_create_error_nomanifesto"))

			return
		end

		slot5 = pg.MsgboxMgr.GetInstance()

		slot5:ShowMsgBox({
			content = i18n("guild_create_confirm", slot1_1),
			onYes = function ()
				if slot0_1.playerVO:getTotalGem() < slot1_1 then
					GoShoppingMsgBox(i18n("switch_to_shop_tip_3", i18n("word_gem")), ChargeScene.TYPE_DIAMOND)
				else
					slot0_1:emit(NewGuildMediator.CREATE, slot0_1.newGuildVO)
				end
			end
		})
	end, SFX_CONFIRM)
end

slot0_0.Show = function(slot0_1, slot1, slot2, slot3_1, slot4)
	local slot5_1
	slot0_1.playerVO = slot2

	slot0_0.super.Show(slot0_1)

	slot0_1.onCancel = slot4
	slot0_1.newGuildVO = slot1

	triggerToggle(slot0_1.relaxToggle, true)

	slot5_1 = GetOrAddComponent(slot0_1._tf, "CanvasGroup")
	slot5_1.alpha = 0
	slot0_1.isPlaying = true

	LeanTween.value(slot0_1._go, 0, 1, 0.6):setOnUpdate(System.Action_float(function (slot0)
		slot5_1.alpha = slot0
	end)):setOnComplete(System.Action(function ()
		slot0_1.isPlaying = false

		slot3_1()
	end)):setDelay(0.5)
	slot0_1._tf:SetSiblingIndex(1)
end

slot0_0.IsPlaying = function(slot0)
	return slot0.isPlaying
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
