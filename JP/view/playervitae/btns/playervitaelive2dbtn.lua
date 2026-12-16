local slot0_0
slot0_0 = class("PlayerVitaeLive2dBtn", import(".PlayerVitaeBaseBtn"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)
	slot0:Load(slot0.tf)
	setActive(slot0.tf, true)
end

slot0_0.InitBtn = function(slot0)
end

slot0_0.GetBgName = function(slot0)
	slot1, slot2 = nil

	return slot0:IsHrzType() and "share/btn_l2d_atlas" or "admiralui_atlas", slot0.ship and slot0.ship:GetSkinConfig().spine_use_live2d == 1 and (slot0:IsHrzType() and "spine_painting_bg" or "sp") or slot0:IsHrzType() and "live2d_bg" or "l2d"
end

slot0_0.IsActive = function(slot0)
	return true
end

slot0_0.Update = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Update(slot0, slot1, slot2, slot3)
	slot0:NewGo()
	slot0:RequesetLive2dRes()
end

slot0_0.RequesetLive2dRes = function(slot0)
	local slot1
	slot1 = slot0.ship

	if slot1 and not isa(slot1, VirtualCgCharShip) then
		slot0:StartCheckUpdate(HXSet.autoHxShiftPath("live2d/" .. string.lower(slot1:getPainting()), nil, true))
	else
		slot0:ShowOrHide(false)
	end
end

slot0_0.StartCheckUpdate = function(slot0_1, slot1_1)
	local slot3, slot4
	slot3 = BundleWizard.Inst:GetGroupMgr("L2D"):CheckF(slot1_1)

	if slot3 == DownloadState.CheckToUpdate or slot3 == DownloadState.UpdateFailure then
		slot0_1:ShowOrHide(true)
		slot0_1:UpdateBtnState(false, false)
		onButton(slot0_1, slot0_1.tf, function ()
			local slot4, slot5, slot0_2, slot1_2, slot2_2
			if slot0_1.isDownloading then
				return
			end

			slot0_2 = "L2D"
			slot1_2 = {
				slot1_1
			}
			slot2_2 = slot0_2 .. slot1_1
			slot4 = HashUtil.BytesToString(GroupHelper.CalcSizeWithFileArr(slot0_2, slot1_2))
			slot5 = pg.MsgboxMgr.GetInstance()

			slot5:ShowMsgBox({
				type = MSGBOX_TYPE_NORMAL,
				content = string.format(i18n("group_download_tip", slot4)),
				onYes = function ()
					BundleWizardUpdater.Inst:StartUpdate(BundleWizardUpdater.Inst:CreateListInfo(slot2_2, BundleWizardUpdater.Inst:GetFileList(slot0_2, slot1_2), nil, function (slot0, slot1)
						local slot2
						if not slot0_1.isDisposed then
							slot2 = checkABExist(slot1_1)

							slot0_1:ShowOrHide(slot2)

							if slot2 then
								slot0_1:UpdateBtnState(false, false)
								slot0_0.super.InitBtn(slot0_1)
							end
						end

						slot0_1.isDownloading = false
					end, nil))

					slot0_1.isDownloading = true
				end
			})
		end, SFX_PANEL)
	else
		slot4 = checkABExist(slot1_1)

		slot0_1:ShowOrHide(slot4)

		if slot4 then
			slot0_1:UpdateBtnState(false, false)
			slot0_0.super.InitBtn(slot0_1)
		end
	end
end

slot0_0.GetDefaultValue = function(slot0)
	slot1 = getProxy(SettingsProxy):getCharacterSetting(slot0.ship.id, SHIP_FLAG_L2D)

	if Live2dConst.GetLive2DArm32MatchAble() then
		if slot1 then
			slot0:OnSwitch(false)
		end

		return false
	end

	return getProxy(SettingsProxy):getCharacterSetting(slot0.ship.id, SHIP_FLAG_L2D)
end

slot0_0.OnSwitch = function(slot0, slot1)
	if Live2dConst.GetLive2DArm32MatchAble() and slot1 then
		Live2dConst.ShowLive2DArm32Tips()

		return false
	end

	if ShipSkin.GetChangeSkinData(slot0.ship:getSkinId()) and true or false then
		getProxy(SettingsProxy):setCharacterSetting(slot0.ship.id, SHIP_FLAG_SP, slot1)
	end

	getProxy(SettingsProxy):setCharacterSetting(slot0.ship.id, SHIP_FLAG_L2D, slot1)

	return true
end

slot0_0.OnDispose = function(slot0)
	slot0.isDisposed = true
end

slot0_0.Load = function(slot0, slot1)
	slot0_0.super.Load(slot0, slot1)

	if slot0:IsHrzType() then
		slot1.gameObject.name = "live2d"
	end

	slot0.tf:GetComponent(typeof(Image)):SetNativeSize()
end

return slot0_0
