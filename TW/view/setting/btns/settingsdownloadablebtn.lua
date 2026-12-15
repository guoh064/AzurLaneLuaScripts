slot0 = class("SettingsDownloadableBtn")

slot0.InitTpl = function(slot0, slot1)
	slot0._tf = cloneTplTo(slot1.tpl, slot1.container, slot0:GetDownloadGroup())
	slot0._go = slot0._tf.gameObject

	setImageSprite(slot0._tf:Find("icon"), slot1.iconSP)
end

slot0.Ctor = function(slot0, slot1)
	local slot2, slot5, slot10
	slot0:InitTpl(slot1)
	pg.DelegateInfo.New(slot0)

	slot0.loadProgress = findTF(slot0._tf, "progress")
	slot0.loadProgressHandle = findTF(slot0._tf, "progress/handle")
	slot0.loadInfo1 = findTF(slot0._tf, "status")
	slot0.loadInfo2 = findTF(slot0._tf, "version")
	slot0.loadLabelNew = findTF(slot0._tf, "version/new")
	slot0.loadDot = findTF(slot0._tf, "new")
	slot0.loadLoading = findTF(slot0._tf, "loading")

	setText(slot0._tf:Find("title"), slot0:GetTitle())

	slot2 = slot1.isDel
	slot2 = slot2 or false
	slot0.delBtn = findTF(slot0._tf, "DelBtn")

	setActive(slot0.delBtn, slot2)
	setText(slot0.delBtn:Find("Text"), i18n("resource_clear_generaltext"))

	slot5 = slot0._tf:Find("BGDel")

	setActive(slot0._tf:Find("BG"), not slot2)
	setActive(slot5, slot2)

	slot7 = slot0._tf:Find("version")
	slot8 = setAnchoredPosition
	slot9 = slot0._tf:Find("status")
	slot10 = slot2 and {
		y = -106
	}

	slot8(slot9, slot10 or {
		y = -135
	})

	slot8 = setAnchoredPosition
	slot9 = slot7
	slot10 = slot2 and {
		y = -160
	}

	slot8(slot9, slot10 or {
		y = -198
	})
	slot0:Init()
	slot0:InitPrefsBar()
end

slot0.Init = function(slot0_1)
	setSlider(slot0_1.loadProgress, 0, 1, 0)
	setActive(slot0_1.loadDot, false)
	setActive(slot0_1.loadLoading, false)
	onButton(slot0_1, slot0_1._tf, function ()
		local slot1, slot4, slot5, slot0_2
		if Live2dConst.GetLive2DArm32MatchAble() then
			Live2dConst.ShowLive2DArm32Tips()

			return
		end

		slot0_2 = slot0_1:GetDownloadGroup()
		slot1 = pg.SettingsGroupMgr.GetInstance():GetState(slot0_2)

		if slot0_1:isNeedUpdate() and slot1 ~= pg.SettingsGroupMgr.State.Updating then
			local slot2_2
			slot2_2 = {
				slot0_2
			}
			slot4 = HashUtil.BytesToString(pg.SettingsGroupMgr.GetInstance():GetTotalSize(slot2_2))
			slot5 = pg.MsgboxMgr.GetInstance()

			slot5:ShowMsgBox({
				type = MSGBOX_TYPE_NORMAL,
				content = string.format(i18n("group_download_tip", slot4)),
				onYes = function ()
					pg.SettingsGroupMgr.GetInstance():StartDownload(slot0_2, slot2_2)
				end
			})
		end
	end, SFX_PANEL)

	if isActive(slot0_1.delBtn) then
		onButton(slot0_1, slot0_1.delBtn, function ()
			local slot4, slot5, slot0_2
			slot0_2 = slot0_1:GetDownloadGroup()
			slot4 = i18n(slot0_1:getDelTipName(), HashUtil.BytesToString(GroupHelper.GetGroupMgrByName(slot0_2):GetAllCacheFileSize()))
			slot5 = pg.MsgboxMgr.GetInstance()

			slot5:ShowMsgBox({
				type = MSGBOX_TYPE_CONFIRM,
				content = slot4,
				onYes = function ()
					local slot0
					GroupHelper.SetGroupPrefsByName(slot0_2, DMFileChecker.Prefs.Min)

					slot0 = HotfixHelper.GetAllShortPathArrInGroup(slot0_2)

					if slot0 and slot0.Length > 0 then
						HotfixHelper.DeleteFileByShortPathArr(slot0_2, slot0)
					end
				end
			})
		end, SFX_PANEL)
	end

	slot0_1:Check()
end

slot0.InitPrefsBar = function(slot0_1)
	local slot1_1
	slot0_1.prefsBar = findTF(slot0_1._tf, "PrefsBar")

	setText(findTF(slot0_1.prefsBar, "Text"), i18n("setting_group_prefs_tip"))
	setActive(slot0_1.prefsBar, not SplitPackHelper.Inst:IsSplitPackMode())

	slot1_1 = slot0_1:GetDownloadGroup()
	slot0_1.hideTip = true

	onToggle(slot0_1, slot0_1.prefsBar, function (slot0)
		if Live2dConst.GetLive2DArm32MatchAble() then
			if slot0 then
				Live2dConst.ShowLive2DArm32Tips()
				triggerToggle(slot0_1.prefsBar, false)
			end

			return
		end

		if slot0 == true then
			GroupHelper.SetGroupPrefsByName(slot1_1, DMFileChecker.Prefs.Max)
		else
			GroupHelper.SetGroupPrefsByName(slot1_1, DMFileChecker.Prefs.Min)
		end

		if not slot0_1.hideTip then
			pg.TipsMgr.GetInstance():ShowTips(i18n("group_prefs_switch_tip"))
		end
	end, SFX_PANEL)
	triggerToggle(slot0_1.prefsBar, GroupHelper.GetGroupPrefsByName(slot1_1) == DMFileChecker.Prefs.Max)

	slot0_1.hideTip = false
end

slot0.Check = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:UpdateDownLoadState()
	end, 0.5, -1)

	slot0_1.timer:Start()
	slot0_1:UpdateDownLoadState()
end

slot0.UpdateDownLoadState = function(slot0)
	local slot1, slot2, slot6, slot9, slot10, slot11
	slot1 = slot0:GetDownloadGroup()
	slot2 = BundleWizard.Inst:GetGroupMgr(slot1)
	slot3, slot4, slot5, slot6, slot7 = nil
	slot8 = false
	slot9 = pg.SettingsGroupMgr.GetInstance():GetState(slot1)
	slot10, slot11 = nil

	if IsUnityEditor then
		slot10 = 1
		slot11 = 1
	else
		slot10 = tonumber(slot2.localVersion.Build)
		slot11 = tonumber(slot2.serverVersion.Build)
	end

	if slot9 == pg.SettingsGroupMgr.State.None then
		if slot10 < slot11 then
			slot4 = i18n("word_maingroup_checktoupdate")
			slot5 = string.format("V.%d > V.%d", slot10, slot11)
			slot7 = true
		else
			slot4 = i18n("word_maingroup_updatesuccess")
			slot5 = string.format("V.%d", slot2.CurrentVersion.Build)
			slot7 = false
		end

		slot6 = 0
		slot8 = false
	elseif slot9 == pg.SettingsGroupMgr.State.Updating then
		slot12, slot13 = pg.SettingsGroupMgr.GetInstance():GetCountProgress(slot1)
		slot4 = i18n("word_maingroup_updating")
		slot5 = string.format("(%d/%d)", slot12, slot13)
		slot6 = slot12 / math.max(slot13, 1)
		slot7 = false
		slot8 = true
	elseif slot9 == pg.SettingsGroupMgr.State.Success then
		slot4 = i18n("word_maingroup_updatesuccess")
		slot5 = "V." .. slot2.CurrentVersion.Build
		slot6 = 1
		slot7 = false
		slot8 = false
	elseif slot9 == pg.SettingsGroupMgr.State.Fail then
		slot4 = i18n("word_maingroup_updatefailure")
		slot5 = (slot10 >= slot11 or string.format("V.%d > V.%d", slot10, slot11)) and string.format("V.%d", slot2.CurrentVersion.Build)
		slot6 = 0
		slot7 = true
		slot8 = false
	end

	setText(slot0.loadInfo1, slot4)
	setText(slot0.loadInfo2, slot5)
	setSlider(slot0.loadProgress, 0, 1, slot6)
	setActive(slot0.loadProgressHandle, slot6 ~= 0 and slot6 ~= 1)
	setActive(slot0.loadDot, slot7)
	setActive(slot0.loadLoading, slot8)
	setActive(slot0.loadLabelNew, slot10 < slot11)
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.GetDownloadGroup = function(slot0)
	assert(false, "overwrite me !!!")
end

slot0.GetTitle = function(slot0)
	assert(false, "overwrite me !!!")
end

slot0.isNeedUpdate = function(slot0)
	if IsUnityEditor then
		return false
	end

	slot2 = BundleWizard.Inst:GetGroupMgr(slot0:GetDownloadGroup())

	return tonumber(slot2.localVersion.Build) < tonumber(slot2.serverVersion.Build)
end

slot0.getDelTipName = function(slot0)
	return ({
		DORM = "resource_clear_3ddorm",
		MANGA = "resource_clear_manga",
		GALLERY_PIC = "resource_clear_gallery",
		MAP = "resource_clear_3disland"
	})[slot0:GetDownloadGroup()]
end

return slot0
