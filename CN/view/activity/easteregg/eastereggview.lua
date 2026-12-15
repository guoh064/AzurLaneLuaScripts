local slot0_0
slot0_0 = class("EasterEggView", import("view.base.BasePanel"))
slot0_0.ON_CLICK_EASTER_EGG = "EasterEggView::ON_CLICK_EASTER_EGG"

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2
	slot0.scene = slot3

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	local slot4, slot5, slot7, slot1_1, slot2_1, slot3_1
	slot0_1.uiBtn = findTF(slot0_1._tf, "btn")
	slot1_1 = EasterEggTools.GetActivity()
	slot2_1 = EasterEggTools.GetTemplateCfgID(slot1_1, slot0_1.scene)
	slot3_1 = pg.activity_secret_template[slot2_1]
	slot4 = slot0_1:GetLoader()
	slot7 = slot0_1:GetLoader()

	slot4:RegisterInst(slot0_1._tf, slot7:GetPrefab("ui/" .. slot3_1.resource, "", true, function (slot0)
		local slot1, slot2
		slot1 = slot0.transform

		slot1:SetParent(slot0_1._tf, false)

		slot2 = slot3_1.resource_transform
		slot1.localPosition = Vector3(slot2[1][1], slot2[1][2], slot2[1][3])
		slot1.localEulerAngles = Vector3(slot2[2][1], slot2[2][2], slot2[2][3])
		slot1.localScale = Vector3(slot2[3][1], slot2[3][2], slot2[3][3])
		slot0_1.btnEffectGo = slot0
	end))

	slot4 = tf(slot0_1.uiBtn)
	slot5 = slot3_1.resource_transform
	slot4.localPosition = Vector3(slot5[1][1], slot5[1][2], slot5[1][3])
	slot4.localEulerAngles = Vector3(slot5[2][1], slot5[2][2], slot5[2][3])
	slot4.localScale = Vector3(slot5[3][1], slot5[3][2], slot5[3][3])

	onButton(slot0_1, slot0_1.uiBtn, function ()
		local slot0
		slot0 = {}

		table.insert(slot0, function (slot0_3)
			slot0_1:emit(slot0_0.ON_CLICK_EASTER_EGG, {
				actId = slot1_1.id,
				id = slot2_1,
				cmd = PuzzleActivity.CMD_ACTIVATE,
				callback = function (slot0)
					slot0_1:HideClickBtn()

					if slot0_1.btnCallBack then
						existCall(slot0_1.btnCallBack, slot0, slot0_3)
					else
						slot0_3()
					end
				end
			})
		end)

		if slot3_1.effect ~= "" then
			table.insert(slot0, function (slot0_3)
				local slot1, slot4
				slot1 = pg.UIMgr.GetInstance()

				slot1:LoadingOn(false)

				slot1 = slot0_1
				slot1 = slot1:GetLoader()
				slot4 = slot0_1
				slot4 = slot4:GetLoader()

				slot1:RegisterInst(slot0_1._tf, slot4:GetPrefab("ui/" .. slot3_1.effect, "", true, function (slot0)
					local slot1, slot2, slot3
					slot1 = slot0.transform

					slot1:SetParent(slot0_1._tf, false)

					slot2 = slot3_1.effect_transform
					slot1.localPosition = Vector3(slot2[1][1], slot2[1][2], slot2[1][3])
					slot1.localEulerAngles = Vector3(slot2[2][1], slot2[2][2], slot2[2][3])
					slot1.localScale = Vector3(slot2[3][1], slot2[3][2], slot2[3][3])
					slot0_1.btnEffectGo2 = slot0
					slot3 = slot0_1

					slot3:AddHideEasterEggTimer(EasterEggTools.GetHideBtnTime(), function ()
						setActive(slot0_1.btnEffectGo2, false)
						slot0_1:StopEasterEggTimer()
						pg.UIMgr.GetInstance():LoadingOff()
						slot0_3()
					end)
				end))
			end)
		end

		if slot3_1.story ~= "" then
			table.insert(slot0, function (slot0_3)
				local slot1
				slot1 = pg.NewStoryMgr.GetInstance()

				slot1:Play(slot3_1.story, function ()
					existCall(slot0_1.storyCallBack, slot0_3)
				end)
			end)
		else
			table.insert(slot0, function (slot0)
				slot0_1:StopEasterEggTimer()
				existCall(slot0_1.storyCallBack, slot0)
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:HideEasterEgg()
			slot0_1:StopEasterEggTimer()
			slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
				viewComponent = EasterEggPopScene,
				mediator = EasterEggPopMediator,
				data = {
					id = slot2_1
				}
			}))
		end)
	end, SFX_CONFIRM)
end

slot0_0.SetEasterEggCallBack = function(slot0, slot1, slot2)
	slot0.btnCallBack = slot1
	slot0.storyCallBack = slot2
end

slot0_0.ShowEasterEgg = function(slot0_1)
	local slot2
	slot2 = EasterEggTools.IsEnabled(EasterEggTools.GetActivity(), EasterEggConst.EasterEggStoreHouseScene)

	if slot2 then
		setActive(slot0_1._go, slot2)
		slot0_1:AddHideEasterEggTimer(EasterEggTools.GetHideBtnTime(), function ()
			setActive(slot0_1._go, false)
			slot0_1:StopEasterEggTimer()
		end)
	end
end

slot0_0.HideEasterEgg = function(slot0)
	setActive(slot0._go, false)
end

slot0_0.HideClickBtn = function(slot0)
	setActive(slot0.uiBtn, false)
	setActive(slot0.btnEffectGo, false)
end

slot0_0.AddHideEasterEggTimer = function(slot0, slot1, slot2_1)
	slot0:StopEasterEggTimer()

	slot0.easterEggTimer = Timer.New(function ()
		slot2_1()
	end, slot1, 1)

	slot0.easterEggTimer:Start()
end

slot0_0.StopEasterEggTimer = function(slot0)
	if slot0.easterEggTimer then
		slot0.easterEggTimer:Stop()

		slot0.easterEggTimer = nil
	end
end

slot0_0.willExit = function(slot0)
	slot0:detach()
	slot0:StopEasterEggTimer()

	if slot0.btnEffectGo then
		slot0.btnEffectGo = nil
	end

	if slot0.btnEffectGo2 then
		slot0.btnEffectGo2 = nil
	end

	slot0:GetLoader():RemoveInst(slot0._tf)
end

return slot0_0
