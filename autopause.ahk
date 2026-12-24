
#Requires AutoHotkey v2.0
#SingleInstance Force
#Include Media.ahk

; ==========================================
; GLOBAL MEDIA HOTKEYS
; ==========================================

^!Space::Send "{Media_Play_Pause}"
^!Right::Send "{Media_Next}"
^!Left::Send "{Media_Prev}"
^!Up::Send "{Volume_Up}"
^!Down::Send "{Volume_Down}"
^!m::Send "{Volume_Mute}"


; ==========================================
; AUTO PAUSE / RESUME
; ==========================================

global previousStatus := GetInitialStatuses()
global activeApp := ""
global resumeStack := []

SetTimer(PollMedia, 500)


PollMedia() {
    global previousStatus, activeApp, resumeStack

    snapshot := GetSessionSnapshot()
    newApp := ""

    ; Detect a new transition into Playing
    for appId, data in snapshot {
        if (data.status = 4) {
            if (!previousStatus.Has(appId)
                || previousStatus[appId] != 4) {
                newApp := appId
            }
        }
    }

    ; A new application started playing
    if (newApp != "") {

        RemoveFromStack(newApp)

        ; Pause all other playing applications
        for appId, data in snapshot {
            if (appId != newApp && data.status = 4) {

                try {
                    data.session.Pause()

                    if !IsInStack(appId)
                        resumeStack.Push(appId)
                }
            }
        }

        activeApp := newApp
    }

    ; Detect manual pause of the active application
    else if (activeApp != ""
        && previousStatus.Has(activeApp)
        && previousStatus[activeApp] = 4
        && snapshot.Has(activeApp)
        && snapshot[activeApp].status = 5) {

        anotherPlaying := false

        for appId, data in snapshot {
            if (data.status = 4) {
                anotherPlaying := true
                break
            }
        }

        ; Resume the last application paused by this script
        if (!anotherPlaying) {

            while (resumeStack.Length > 0) {

                appId := resumeStack.Pop()

                if (snapshot.Has(appId)
                    && snapshot[appId].status = 5) {

                    try {
                        snapshot[appId].session.Play()
                        activeApp := appId
                        break
                    }
                }
            }
        }
    }

    ; Save current playback states
    previousStatus := Map()

    for appId, data in snapshot
        previousStatus[appId] := data.status
}


; ==========================================
; GET ALL MEDIA SESSIONS
; ==========================================

GetSessionSnapshot() {
    snapshot := Map()

    try {
        sessions := Media.GetSessions()

        for session in sessions {
            try {
                appId := session.SourceAppUserModelId

                if (appId != "") {
                    snapshot[appId] := {
                        session: session,
                        status: session.PlaybackStatus
                    }
                }
            }
        }
    }

    return snapshot
}


GetInitialStatuses() {
    statuses := Map()
    snapshot := GetSessionSnapshot()

    for appId, data in snapshot
        statuses[appId] := data.status

    return statuses
}


; ==========================================
; RESUME STACK HELPERS
; ==========================================

IsInStack(appId) {
    global resumeStack

    for item in resumeStack {
        if (item = appId)
            return true
    }

    return false
}


RemoveFromStack(appId) {
    global resumeStack

    i := resumeStack.Length

    while (i >= 1) {
        if (resumeStack[i] = appId)
            resumeStack.RemoveAt(i)

        i -= 1
    }
}


; ==========================================
; EXIT
; ==========================================

^!q::ExitApp
