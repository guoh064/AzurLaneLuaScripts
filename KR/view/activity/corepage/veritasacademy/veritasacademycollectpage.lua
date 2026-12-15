local slot0_0
slot0_0 = class("VeritasAcademyCollectPage", import("view.activity.CorePage.EscapeManor.EscapeManorCollectPage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.msgBox = VeritasAcademyCollectMsgBox.New(slot0._tf, slot0.event)
end

return slot0_0
