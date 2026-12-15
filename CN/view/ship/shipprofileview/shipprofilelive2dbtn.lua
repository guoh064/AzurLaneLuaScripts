slot0 = class("ShipProfileLive2dBtn")

slot0.Ctor = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0._tf = slot1
	slot0.live2dBtn = slot1
	slot0.live2dToggle = slot0.live2dBtn:Find("toggle")
	slot0.live2dState = slot0.live2dBtn:Find("state")
	slot0.live2dOn = slot0.live2dToggle:Find("on")
	slot0.live2dOff = slot0.live2dToggle:Find("off")
end

slot0.Update = function(slot0, slot1, slot2)
	local slot4, slot5
	if Live2dConst.GetLive2DArm32MatchAble() then
		slot2 = false
	end

	slot0.paintingName = slot1
	slot0.isOn = slot2
	slot4 = HXSet.autoHxShiftPath("live2d/" .. string.lower(slot1), nil, true)
	slot5 = BundleWizard.Inst:GetGroupMgr("L2D"):CheckF(slot4)

	warning("OnCheckToUpdate state = " .. tostring(slot5))

	if slot5 == DownloadState.CheckToUpdate or slot5 == DownloadState.UpdateFailure then
		slot0:OnCheckToUpdate(slot4)
	else
		slot0:OnUpdated(slot4, slot2)
	end
end

slot0.OnCheckToUpdate = function(slot0_1, slot1_1)
	setActive(slot0_1.live2dBtn, true)
	setActive(slot0_1.live2dState, false)
	setActive(slot0_1.live2dToggle, true)
	setActive(slot0_1.live2dOn, false)
	setActive(slot0_1.live2dOff, true)
	onButton(slot0_1, slot0_1.live2dBtn, function ()
		local slot4, slot5, slot0_2, slot1_2, slot2_2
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
					if not slot0_1.isDisposed then
						slot0_1.isOn = slot0

						slot0_1:OnUpdated(slot1_1, slot0_1.isOn)
					end
				end, nil))
			end
		})
	end, SFX_PANEL)
end

slot0.OnUpdated = function(slot0_1, slot1, slot2)
	local slot3
	slot3 = checkABExist(slot1)

	warning("fileExist = " .. tostring(slot3))
	setActive(slot0_1.live2dBtn, slot3)
	setActive(slot0_1.live2dState, false)
	setActive(slot0_1.live2dToggle, true)
	setActive(slot0_1.live2dOn, slot2)
	setActive(slot0_1.live2dOff, not slot2)
	onButton(slot0_1, slot0_1.live2dBtn, function ()
		if Live2dConst.GetLive2DArm32MatchAble() then
			Live2dConst.ShowLive2DArm32Tips()
		end

		slot0_1:Update(slot0_1.paintingName, not slot0_1.isOn)
	end, SFX_PANEL)

	if slot0_1.callback then
		slot0_1.callback(slot0_1.isOn)
	end
end

slot0.Disable = function(slot0)
	if slot0.isOn then
		triggerButton(slot0.live2dBtn)
	end
end

slot0.SetEnable = function(slot0, slot1)
	setButtonEnabled(slot0.live2dBtn, slot1)
end

slot0.AddListener = function(slot0, slot1)
	slot0.callback = slot1
end

slot0.Dispose = function(slot0)
	slot0.callback = nil
	slot0.isDisposed = true

	pg.DelegateInfo.Dispose(slot0)
end

return slot0
