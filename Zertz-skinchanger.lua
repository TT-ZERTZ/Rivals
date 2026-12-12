if not game:IsLoaded() then
    game.Loaded:Wait()
end
local v8 = game:GetService("Players")
repeat
    task.wait(0.1)
until v8.LocalPlayer ~= nil
do
    local v16 = v8.LocalPlayer
    local v17 = 0
    while not v16:FindFirstChild("PlayerScripts") or not v16.PlayerScripts:FindFirstChild("Controllers") do
        task.wait(0.25)
        v17 = v17 + 0.25
        if v17 > 60 then
            break
        end
    end
    task.wait(1)
end
do
    local v18 = { [17625359962] = true }
    if v18[game.PlaceId] then
        task.spawn(function()
            pcall(function()
                local v31
                local v32
                v31 = {
                    anticheat = true,
                    ["anti-cheat"] = true,
                    anticheatclient = true,
                    detection = true,
                    moderation = true,
                    securitycontroller = true,
                    integritycheck = true,
                    clientvalidator = true,
                    playervalidation = true,
                    checksumvalidator = true,
                    acmodule = true,
                    anomalydetector = true,
                    camerasecurity = true
                }
                v32 = nil
                function v32(v729)
                    local v730 = v729:IsA("LocalScript") or v729:IsA("ModuleScript")
                    if not v730 then
                        return
                    end
                    pcall(function()
                        local v863
                        v863 = v729.Name:lower():gsub("[%s_%-]", "")
                        if v31[v863] then
                            pcall(function()
                                v729.Disabled = true
                            end)
                            pcall(function()
                                if hookscript then
                                    hookscript(v729, function()

                                    end)
                                end
                            end)
                        end
                    end)
                end
                game.DescendantAdded:Connect(v32)
            end)
            pcall(function()
                local v34
                local v35
                v34 = game:GetService("NetworkClient")
                if not v34 then
                    return
                end
                v35 = {
                    anticheat = true,
                    anticheatclient = true,
                    detection = true,
                    securitycontroller = true,
                    integritycheck = true,
                    clientvalidator = true,
                    playervalidation = true,
                    checksumvalidator = true,
                    acmodule = true
                }
                v34.ChildAdded:Connect(function(v731)
                    pcall(function()
                        local v865
                        v865 = v731.Name:lower():gsub("[%s_%-]", "")
                        if v35[v865] then
                            v731:Destroy()
                        end
                    end)
                end)
            end)
            pcall(function()
                if not v8.LocalPlayer:FindFirstChild("ClientAlert") then
                    local v573 = Instance.new("RemoteEvent")
                    v573.Name = "ClientAlert"
                    v573.Parent = v8.LocalPlayer
                end
            end)
        end)
    end
end
task.spawn(function()
    local v20
    local v21
    local v22
    local v23
    v20 = game:GetService("ReplicatedStorage")
    v21 = v8.LocalPlayer
    v22 = tick()
    while not v20:FindFirstChild("Modules") or not v21.PlayerScripts:FindFirstChild("Controllers") do
        task.wait(0.25)
        if tick() - v22 > 60 then
            return
        end
    end
    v23, v24 = pcall(function()
        local v36 = game:GetService("TweenService")
        local v37 = game:GetService("HttpService")
        local v38 = require(v20.Modules.CosmeticLibrary)
        local v39 = require(v21.PlayerScripts.Controllers.PlayerDataController)
        local v40 = require(v20.Modules.ReplicatedClass)
        local v41 = require(v20.Modules.ItemLibrary)
        local v42
        pcall(function()
            v42 = require(v20.Modules.EnumLibrary)
        end)
        local v43 = "zertz_skinchanger_config.json"
        local v44 = {
            Skins = false,
            Wraps = false,
            Charms = false,
            MobileButton = true,
            IndividualUnlocks = { Skin = {}, Wrap = {}, Charm = {} },
            ToggleKey = "RightShift",
            Accent = { 212, 175, 55 },
            ShareSkins = false,
            SeeOtherSkins = false
        }
        local v45 = {}
        local vRemoteSkins = {}
        local v46 = false
        local v47 = false
        local v48 = {}
        local vConfigRefs = {}
        local function v49(v177)
            table.insert(v48, v177)
            return v177
        end
        local function v50(v179)
            return v179 == "Wrap" or v179 == "Wrapping"
        end
        local function v51(v180)
            for v1005, v1006 in ipairs(Enum.KeyCode:GetEnumItems()) do
                if v1006.Name == v180 then
                    return v1006
                end
            end
            return Enum.KeyCode.RightShift
        end
        local function v52()
            local v183
            v183 = {}
            for v1007, v1008 in pairs(v45) do
                v183[v1007] = {}
                for v1196, v1197 in pairs(v1008) do
                    if v1197 and v1197.Name then
                        v183[v1007][v1196] = {
                            Name = v1197.Name,
                            Type = v1197.Type,
                            Seed = v1197.Seed,
                            Inverted = v1197.Inverted,
                            OnlyUseFavorites = v1197.OnlyUseFavorites
                        }
                    end
                end
            end
            return v183
        end
        local function v53()
            if not writefile then
                return
            end
            pcall(function()
                writefile(v43, v37:JSONEncode({
                    Skins = v44.Skins,
                    Wraps = v44.Wraps,
                    Charms = v44.Charms,
                    MobileButton = v44.MobileButton,
                    IndividualUnlocks = v44.IndividualUnlocks,
                    ToggleKey = v44.ToggleKey,
                    Accent = v44.Accent,
                    ShareSkins = v44.ShareSkins,
                    SeeOtherSkins = v44.SeeOtherSkins,
                    Equipped = v52()
                }))
            end)
        end
        local function v54()
            if not readfile or not isfile then
                return
            end
            pcall(function()
                if not isfile(v43) then
                    return
                end
                local v577 = readfile(v43)
                if not v577 or v577 == "" then
                    return
                end
                local v578 = v37:JSONDecode(v577)
                if type(v578) ~= "table" then
                    return
                end
                if v578.Skins ~= nil then
                    v44.Skins = v578.Skins
                end
                if v578.Wraps ~= nil then
                    v44.Wraps = v578.Wraps
                end
                if v578.Charms ~= nil then
                    v44.Charms = v578.Charms
                end
                if v578.MobileButton ~= nil then
                    v44.MobileButton = v578.MobileButton
                end
                if type(v578.IndividualUnlocks) == "table" then
                    for v866, v867 in pairs(v578.IndividualUnlocks) do
                        if type(v867) == "table" and v44.IndividualUnlocks[v866] then
                            for v1011, v1012 in pairs(v867) do
                                v44.IndividualUnlocks[v866][v1011] = v1012
                            end
                        end
                    end
                end
                if v578.ToggleKey then
                    v44.ToggleKey = v578.ToggleKey
                end
                if v578.ShareSkins ~= nil then
                    v44.ShareSkins = v578.ShareSkins == true
                end
                if v578.SeeOtherSkins ~= nil then
                    v44.SeeOtherSkins = v578.SeeOtherSkins == true
                end
                if type(v578.Equipped) == "table" then
                    for v868, v869 in pairs(v578.Equipped) do
                        v45[v868] = {}
                        for v1024, v1025 in pairs(v869) do
                            local v1027
                            v1027 = v38.Cosmetics[v1025.Name]
                            if v1027 then
                                local v1173
                                v1173 = {}
                                for v1246, v1247 in pairs(v1027) do
                                    v1173[v1246] = v1247
                                end
                                v1173.Name = v1025.Name
                                v1173.Type = v1025.Type or v1024
                                v1173.Seed = v1025.Seed or math.random(1, 1000000)
                                if v50(v1173.Type) or v50(v1024) then
                                    v1173.Inverted = v1025.Inverted or false
                                else
                                    v1173.Inverted = nil
                                end
                                v1173.OnlyUseFavorites = v1025.OnlyUseFavorites or false
                                v45[v868][v1024] = v1173
                            end
                        end
                    end
                end
            end)
        end
        v54()
        local vSyncUrl = "https://skinchangerbackend.zertztt.workers.dev"
        local vSyncKey = "dnAkUBQyetHhlYRqEfabm1OL46VMsTwNgpFK0Ccx7D8ZPW5u"
        local vSyncLastReport = 0
        local vSyncLastSent = nil
        local vSyncRelayVersion = nil
        local vSyncRelayChecking = false
        local function vSyncRequest(vMethod, vPath, vBody)
            local vFn
            if type(request) == "function" then
                vFn = request
            elseif type(http_request) == "function" then
                vFn = http_request
            elseif type(syn) == "table" and type(syn.request) == "function" then
                vFn = syn.request
            elseif type(http) == "table" and type(http.request) == "function" then
                vFn = http.request
            end
            if not vFn then
                return nil
            end
            local vOptions = {
                Url = vSyncUrl .. vPath,
                Method = vMethod,
                Headers = {
                    ["Content-Type"] = "application/json",
                    ["x-zertz-key"] = vSyncKey
                }
            }
            if vBody then
                vOptions.Body = vBody
            end
            local vOk, vResponse = pcall(vFn, vOptions)
            if not vOk or type(vResponse) ~= "table" then
                return nil
            end
            local vCode = vResponse.StatusCode or vResponse.status_code or vResponse.Status
            if vCode ~= 200 then
                return nil
            end
            local vText = vResponse.Body or vResponse.body
            if type(vText) ~= "string" then
                return nil
            end
            local vDecoded
            pcall(function()
                vDecoded = v37:JSONDecode(vText)
            end)
            if type(vDecoded) == "table" then
                return vDecoded
            end
            return nil
        end
        local function vSyncSupported()
            return type(request) == "function"
                or type(http_request) == "function"
                or (type(syn) == "table" and type(syn.request) == "function")
                or (type(http) == "table" and type(http.request) == "function")
        end
        local function vSyncCheckRelay()
            if vSyncRelayVersion or vSyncRelayChecking or not vSyncSupported() then
                return
            end
            vSyncRelayChecking = true
            task.spawn(function()
                local vData = vSyncRequest("GET", "/health")
                if type(vData) == "table" and tonumber(vData.version) then
                    vSyncRelayVersion = tonumber(vData.version)
                    if vSyncRelayVersion < 2 then
                        warn("[ZERTZ Sync] Relay is outdated (v" .. tostring(vSyncRelayVersion)
                            .. "). Paste the latest sync-worker/worker.js into Cloudflare and Deploy; "
                            .. "otherwise weapons after the first 24 are silently dropped.")
                    end
                end
                vSyncRelayChecking = false
            end)
        end
        local function vSyncBuildItem(vSlot, vEntry)
            if type(vEntry) ~= "table" or type(vEntry.Name) ~= "string" then
                return nil
            end
            local vTemplate = v38.Cosmetics[vEntry.Name]
            if type(vTemplate) ~= "table" then
                vTemplate = {}
            end
            local vItem = {}
            for vKey, vValue in pairs(vTemplate) do
                vItem[vKey] = vValue
            end
            vItem.Name = vEntry.Name
            vItem.Type = vEntry.Type or vTemplate.Type or vSlot
            vItem.Seed = tonumber(vEntry.Seed) or math.random(1, 1000000)
            vItem.ViewModelName = vEntry.ViewModelName or vTemplate.ViewModelName
            vItem.SourceViewModelName = vEntry.SourceViewModelName or vTemplate.SourceViewModelName
            if v50(vItem.Type) or v50(vSlot) then
                vItem.Inverted = vEntry.Inverted and true or false
            else
                vItem.Inverted = nil
            end
            if v42 then
                pcall(function()
                    local vEnum = v42:ToEnum(vEntry.Name)
                    if vEnum then
                        vItem.Enum = vEnum
                        vItem.ObjectID = vEnum
                    end
                end)
            end
            return vItem
        end
        local function vSyncRemoteWeapon(vPlayer, vWeapon)
            if not v44.SeeOtherSkins or not vPlayer or vPlayer == v21 then
                return nil
            end
            local vOutfit = vRemoteSkins[tostring(vPlayer.UserId)]
            if not vOutfit then
                return nil
            end
            local vSlots = vOutfit[vWeapon]
            if type(vSlots) ~= "table" then
                return nil
            end
            local vBuilt
            for vSlot, vEntry in pairs(vSlots) do
                local vItem = vSyncBuildItem(vSlot, vEntry)
                if vItem then
                    vBuilt = vBuilt or {}
                    vBuilt[vSlot] = vItem
                end
            end
            return vBuilt
        end
        local vSyncOriginals = setmetatable({}, { __mode = "k" })
        local vSyncPending = setmetatable({}, { __mode = "k" })
        local vSyncApplied = setmetatable({}, { __mode = "k" })
        local vSyncRebuilding = false
        local vSyncViewModelClasses = {}
        local vSyncClientViewModel = nil
        local vSyncViewModelNew = nil
        local vSyncFighterController = nil
        local vSyncSignatures = {}
        local vSyncEquipped = {}
        local function vSyncCopy(vTable)
            local vResult = {}
            for vKey, vValue in pairs(vTable) do
                vResult[vKey] = vValue
            end
            return vResult
        end
        local function vSyncNormalize(vName)
            return tostring(vName or ""):gsub("[%W_]+", ""):lower()
        end
        local function vSyncGetFighter(vPlayer)
            if not vSyncFighterController then
                pcall(function()
                    vSyncFighterController = require(v21.PlayerScripts.Controllers.FighterController)
                end)
            end
            if not vSyncFighterController then
                return nil
            end
            local vFighter
            pcall(function()
                vFighter = vSyncFighterController:GetFighter(vPlayer)
            end)
            return vFighter
        end
        local function vSyncCaptureOriginal(vItem, vSerial)
            if vSyncOriginals[vItem] or type(vSerial) ~= "table" then
                return
            end
            local vOriginal = vSyncCopy(vSerial)
            local vDataKey = v40 and v40:ToEnum("Data")
            local vData = vDataKey and vOriginal[vDataKey] or vOriginal.Data
            if type(vData) == "table" then
                vData = vSyncCopy(vData)
                if vDataKey and (vOriginal[vDataKey] ~= nil or vOriginal.Data == nil) then
                    vOriginal[vDataKey] = vData
                    vOriginal.Data = nil
                else
                    vOriginal.Data = vData
                end
            end
            vSyncOriginals[vItem] = vOriginal
        end
        local function vSyncResolveClass(vName)
            local vBase = vSyncClientViewModel
            if not vBase then
                return nil
            end
            local vKey = vSyncNormalize(vName)
            local vCached = vSyncViewModelClasses[vKey]
            if vCached ~= nil then
                return vCached or nil
            end
            local vTarget = nil
            pcall(function()
                local vFolder = v21.PlayerScripts.Modules:FindFirstChild("ViewModels")
                if vFolder then
                    for _, vModule in pairs(vFolder:GetDescendants()) do
                        if vModule:IsA("ModuleScript") and vSyncNormalize(vModule.Name) == vKey then
                            local vOk, vCustom = pcall(require, vModule)
                            if vOk and type(vCustom) == "table" and type(vCustom.new) == "function" then
                                vTarget = vCustom
                            end
                            break
                        end
                    end
                end
            end)
            if vTarget then
                vSyncViewModelClasses[vKey] = vTarget
            end
            return vTarget
        end
        local function vSyncRemoteName(vCosmetics)
            local vSkin = vCosmetics and vCosmetics.Skin
            if not vSkin then
                return nil
            end
            return vSkin.ViewModelName or vSkin.Name
        end
        local function vSyncValidViewModel(vViewModel)
            return type(vViewModel) == "table"
                and vViewModel._destroyed ~= true
                and typeof(vViewModel.Model) == "Instance"
                and typeof(vViewModel.ItemModel) == "Instance"
        end
        local function vSyncViewModelHasRemote(vViewModel, vPlayer, vWeapon)
            local vCosmetics = vSyncRemoteWeapon(vPlayer, vWeapon)
            if not vCosmetics or not vCosmetics.Skin then
                return true
            end
            local vSerial = vViewModel and vViewModel._serial
            if type(vSerial) ~= "table" then
                return false
            end
            local vDataKey = v40 and v40:ToEnum("Data")
            local vData = vDataKey and (vSerial[vDataKey] or vSerial.Data) or vSerial.Data
            if type(vData) ~= "table" then
                return false
            end
            local vNameKey = v40 and v40:ToEnum("Name")
            local vSkinKey = v40 and v40:ToEnum("Skin")
            local vName = vNameKey and vData[vNameKey] or vData.Name
            local vTargetName = vSyncRemoteName(vCosmetics)
            if vName == vTargetName or vName == vCosmetics.Skin.Name then
                return true
            end
            local vSkin = vSkinKey and vData[vSkinKey] or vData.Skin
            return type(vSkin) == "table" and vSkin.Name == vCosmetics.Skin.Name
        end
        local function vSyncRebuildPeer(vPlayer, vRestoring, vOnlyWeapon)
            local vBase = vSyncClientViewModel
            local vDataKey = v40 and v40:ToEnum("Data")
            if not vBase or not vDataKey or not vPlayer or vPlayer == v21 then
                return false
            end
            local vFighter = vSyncGetFighter(vPlayer)
            if not vFighter or type(vFighter.Items) ~= "table" then
                return false
            end
            local vSkinKey = v40:ToEnum("Skin")
            local vWrapKey = v40:ToEnum("Wrap")
            local vCharmKey = v40:ToEnum("Charm")
            local vNameKey = v40:ToEnum("Name")
            local vBuilt = false
            vSyncRebuilding = true
            for _, vItem in pairs(vFighter.Items) do
                if type(vItem) == "table" and type(vItem.Name) == "string" then
                    local vOld = vItem.ViewModel
                    local vCosmetics = not vRestoring and vSyncRemoteWeapon(vPlayer, vItem.Name) or nil
                    local vNeedsBuild = vCosmetics ~= nil or vSyncApplied[vItem]
                    if vOld and type(vOld) == "table" and vOld._serial and vNeedsBuild
                        and (vOnlyWeapon == nil or vItem.Name == vOnlyWeapon) then
                        vSyncCaptureOriginal(vItem, vOld._serial)
                        local vOriginal = vSyncOriginals[vItem]
                        if vOriginal then
                            local vSerial = vSyncCopy(vOriginal)
                            local vData = vSerial[vDataKey] or vSerial.Data
                            vData = vSyncCopy(type(vData) == "table" and vData or {})
                            vSerial[vDataKey] = vData
                            vSerial.Data = nil
                            local vResolved = vItem.Name
                            if vCosmetics then
                                if vSkinKey and vCosmetics.Skin then
                                    vData[vSkinKey] = vCosmetics.Skin
                                end
                                if vWrapKey and vCosmetics.Wrap then
                                    vData[vWrapKey] = vCosmetics.Wrap
                                end
                                if vCharmKey and vCosmetics.Charm then
                                    vData[vCharmKey] = vCosmetics.Charm
                                end
                                vResolved = vSyncRemoteName(vCosmetics) or vItem.Name
                                if vNameKey then
                                    vData[vNameKey] = vResolved
                                end
                                if type(vOld.Data) == "table" then
                                    if vSkinKey and vCosmetics.Skin then
                                        vOld.Data[vSkinKey] = vCosmetics.Skin
                                    end
                                    if vWrapKey and vCosmetics.Wrap then
                                        vOld.Data[vWrapKey] = vCosmetics.Wrap
                                    end
                                    if vCharmKey and vCosmetics.Charm then
                                        vOld.Data[vCharmKey] = vCosmetics.Charm
                                    end
                                end
                            end
                            local vTarget = vSyncResolveClass(vResolved)
                            if not vTarget and vCosmetics and vResolved ~= vItem.Name then
                                vTarget = vSyncResolveClass(vItem.Name)
                            end
                            vTarget = vTarget or vBase
                            local vConstructor
                            if vTarget == vBase and vSyncViewModelNew then
                                vConstructor = vSyncViewModelNew
                            else
                                vConstructor = vTarget.new
                            end
                            local vWasEquipped = vFighter.EquippedItem == vItem or vItem.IsEquipped == true
                            local vPreviousIdentity = getthreadidentity and getthreadidentity() or 8
                            if setthreadidentity then
                                pcall(setthreadidentity, 2)
                            end
                            local vOk, vNew = pcall(vConstructor, vSerial, vItem)
                            if setthreadidentity then
                                pcall(setthreadidentity, vPreviousIdentity)
                            end
                            if (not vOk or not vSyncValidViewModel(vNew)) and vResolved ~= vItem.Name and vNameKey then
                                if type(vNew) == "table" and type(vNew.Destroy) == "function" then
                                    pcall(vNew.Destroy, vNew)
                                end
                                vData[vNameKey] = vItem.Name
                                local vWeaponClass = vSyncResolveClass(vItem.Name) or vBase
                                local vRetryConstructor
                                if vWeaponClass == vBase and vSyncViewModelNew then
                                    vRetryConstructor = vSyncViewModelNew
                                else
                                    vRetryConstructor = vWeaponClass.new
                                end
                                if setthreadidentity then
                                    pcall(setthreadidentity, 2)
                                end
                                vOk, vNew = pcall(vRetryConstructor, vSerial, vItem)
                                if setthreadidentity then
                                    pcall(setthreadidentity, vPreviousIdentity)
                                end
                            end
                            if vOk and vSyncValidViewModel(vNew) then
                                if vWasEquipped and type(vOld.Unequip) == "function" then
                                    pcall(vOld.Unequip, vOld)
                                end
                                vItem.ViewModel = vNew
                                if vWasEquipped and type(vNew.Equip) == "function" then
                                    pcall(vNew.Equip, vNew, true)
                                end
                                if vOld ~= vNew and type(vOld.Destroy) == "function" then
                                    pcall(vOld.Destroy, vOld)
                                end
                                vBuilt = true
                                if vCosmetics then
                                    vSyncApplied[vItem] = true
                                else
                                    vSyncApplied[vItem] = nil
                                end
                            elseif type(vNew) == "table" and type(vNew.Destroy) == "function" then
                                pcall(vNew.Destroy, vNew)
                            end
                            if vRestoring then
                                vSyncOriginals[vItem] = nil
                                vSyncApplied[vItem] = nil
                            end
                        end
                    end
                end
            end
            vSyncRebuilding = false
            if not vRestoring and vFighter.EquippedItem then
                local vEquippedViewModel = vFighter.EquippedItem.ViewModel
                local vObjects = { vFighter.EquippedItem }
                if vEquippedViewModel then
                    table.insert(vObjects, vEquippedViewModel)
                end
                for _, vObject in ipairs(vObjects) do
                    for _, vMethod in ipairs({
                        "_UpdateWrap", "UpdateWrap", "_UpdateCharm", "UpdateCharm",
                        "_UpdateCosmetics", "UpdateCosmetics", "_RefreshViewModel",
                        "RefreshViewModel", "UpdateViewModel"
                    }) do
                        if type(vObject[vMethod]) == "function" then
                            pcall(vObject[vMethod], vObject)
                        end
                    end
                end
            end
            return vBuilt
        end
        local function vSyncScheduleVerify(vPlayer, vItem, vViewModel)
            if vSyncRebuilding or not vPlayer or vPlayer == v21 or not v44.SeeOtherSkins then
                return
            end
            if type(vItem) ~= "table" or vSyncPending[vItem] then
                return
            end
            vSyncPending[vItem] = true
            task.defer(function()
                vSyncPending[vItem] = nil
                if vItem.ViewModel ~= nil and vItem.ViewModel ~= vViewModel then
                    return
                end
                local vRemote = vSyncRemoteWeapon(vPlayer, vItem.Name)
                if vRemote and not vSyncViewModelHasRemote(vViewModel or vItem.ViewModel, vPlayer, vItem.Name) then
                    pcall(vSyncRebuildPeer, vPlayer, false, vItem.Name)
                end
            end)
        end
        local function vSyncOutfitSignature(vOutfit)
            if type(vOutfit) ~= "table" then
                return ""
            end
            local vParts = {}
            for vWeapon, vSlots in pairs(vOutfit) do
                if type(vSlots) == "table" then
                    local vSlotParts = {}
                    for vSlot, vEntry in pairs(vSlots) do
                        if type(vEntry) == "table" then
                            table.insert(vSlotParts, tostring(vSlot) .. "=" .. tostring(vEntry.Name)
                                .. "/" .. tostring(vEntry.Seed) .. "/" .. tostring(vEntry.Inverted))
                        end
                    end
                    table.sort(vSlotParts)
                    table.insert(vParts, tostring(vWeapon) .. ":" .. table.concat(vSlotParts, ","))
                end
            end
            table.sort(vParts)
            return table.concat(vParts, ";")
        end
        local function vSyncTrackEquipped()
            if not v44.SeeOtherSkins then
                return
            end
            for vUserId in pairs(vRemoteSkins) do
                local vPlayer = game.Players:GetPlayerByUserId(tonumber(vUserId))
                if vPlayer then
                    local vFighter = vSyncGetFighter(vPlayer)
                    local vEquipped = vFighter and vFighter.EquippedItem
                    local vWeaponName = type(vEquipped) == "table" and vEquipped.Name or nil
                    if vWeaponName and vSyncEquipped[vUserId] ~= vWeaponName then
                        vSyncEquipped[vUserId] = vWeaponName
                        task.spawn(function()
                            pcall(vSyncRebuildPeer, vPlayer, false, vWeaponName)
                        end)
                    end
                end
            end
        end
        local function vSyncDebug()
            local vLines = {}
            local vLocalWeapons = {}
            for vWeapon in pairs(v45) do
                table.insert(vLocalWeapons, tostring(vWeapon))
            end
            table.sort(vLocalWeapons)
            table.insert(vLines, "Local selections:")
            for _, vWeapon in ipairs(vLocalWeapons) do
                local vSlotParts = {}
                for vSlot, vEntry in pairs(v45[vWeapon]) do
                    if vEntry and vEntry.Name then
                        table.insert(vSlotParts, tostring(vSlot) .. "=" .. tostring(vEntry.Name))
                    end
                end
                table.sort(vSlotParts)
                table.insert(vLines, "  " .. vWeapon .. ": " .. table.concat(vSlotParts, ", "))
            end
            for vUserId, vSkins in pairs(vRemoteSkins) do
                local vPlayer = game.Players:GetPlayerByUserId(tonumber(vUserId))
                table.insert(vLines, "Remote " .. tostring(vPlayer and vPlayer.Name or vUserId) .. ":")
                local vWeaponNames = {}
                for vWeapon in pairs(vSkins) do
                    table.insert(vWeaponNames, tostring(vWeapon))
                end
                table.sort(vWeaponNames)
                for _, vWeapon in ipairs(vWeaponNames) do
                    local vSlotParts = {}
                    local vMissing = {}
                    for vSlot, vEntry in pairs(vSkins[vWeapon]) do
                        if type(vEntry) == "table" then
                            table.insert(vSlotParts, tostring(vSlot) .. "=" .. tostring(vEntry.Name))
                            if type(vEntry.Name) ~= "string" or type(v38.Cosmetics[vEntry.Name]) ~= "table" then
                                table.insert(vMissing, tostring(vEntry.Name))
                            end
                        end
                    end
                    table.sort(vSlotParts)
                    table.insert(vLines, "  " .. vWeapon .. ": " .. table.concat(vSlotParts, ", "))
                    if #vMissing > 0 then
                        table.insert(vLines, "    missing local cosmetic: " .. table.concat(vMissing, ", "))
                    end
                end
                local vFighter = vPlayer and vSyncGetFighter(vPlayer)
                for _, vItem in pairs((vFighter and vFighter.Items) or {}) do
                    if type(vItem) == "table" and type(vItem.Name) == "string" then
                        local vOld = vItem.ViewModel
                        local vShown = "none"
                        if vOld and type(vOld) == "table" and vOld._serial and v40 then
                            local vDataKey = v40:ToEnum("Data")
                            local vData = vDataKey and (vOld._serial[vDataKey] or vOld._serial.Data)
                            if type(vData) == "table" then
                                local vNameKey = v40:ToEnum("Name")
                                vShown = tostring((vNameKey and vData[vNameKey]) or vData.Name or "?")
                            end
                        end
                        local vRemote = vSyncRemoteWeapon(vPlayer, vItem.Name)
                        local vRemoteLabel = "none"
                        if vRemote then
                            local vRemoteParts = {}
                            for vSlot, vEntry in pairs(vRemote) do
                                local vResolved = vEntry.ViewModelName or vEntry.Name
                                local vClass = vSyncResolveClass(vResolved) and "skin-class"
                                    or (vSyncResolveClass(vItem.Name) and "weapon-class" or "base")
                                table.insert(vRemoteParts, tostring(vSlot) .. "=" .. tostring(vEntry.Name)
                                    .. "(" .. tostring(vResolved) .. ", " .. vClass .. ")")
                            end
                            table.sort(vRemoteParts)
                            vRemoteLabel = table.concat(vRemoteParts, ", ")
                        end
                        table.insert(vLines, "  item " .. tostring(vItem.Name) .. " serial="
                            .. (vOld and vOld._serial and "yes" or "no") .. " shown=" .. vShown
                            .. " remote=" .. vRemoteLabel)
                    end
                end
            end
            local vText = table.concat(vLines, "\n")
            print("[ZERTZ Sync Debug]\n" .. vText)
            return vText
        end
        _G.ZertzSyncDebug = vSyncDebug
        local function vSyncCollectEquipped(vPayload)
            local vFighter = vSyncGetFighter(v21)
            if not vFighter or type(vFighter.Items) ~= "table" then
                return vPayload
            end
            local vDataKey = v40 and v40:ToEnum("Data")
            for _, vItem in pairs(vFighter.Items) do
                if type(vItem) == "table" and type(vItem.Name) == "string" then
                    local vSources = {}
                    if v39 and type(v39.GetWeaponData) == "function" then
                        local vOk, vWeaponData = pcall(v39.GetWeaponData, v39, vItem.Name)
                        if vOk and type(vWeaponData) == "table" then
                            table.insert(vSources, vWeaponData)
                        end
                    end
                    if type(vItem.Data) == "table" then
                        table.insert(vSources, vItem.Data)
                    end
                    local vSerial = vItem.ViewModel and vItem.ViewModel._serial
                    if type(vSerial) == "table" then
                        local vSerialData = vDataKey and (vSerial[vDataKey] or vSerial.Data) or vSerial.Data
                        if type(vSerialData) == "table" then
                            table.insert(vSources, vSerialData)
                        end
                    end
                    for _, vSlot in ipairs({ "Skin", "Wrap", "Charm" }) do
                        local vEntry
                        for _, vSource in ipairs(vSources) do
                            local vEnum = v40 and v40:ToEnum(vSlot)
                            local vCandidate = (vEnum and vSource[vEnum]) or vSource[vSlot]
                            if type(vCandidate) == "table" and type(vCandidate.Name) == "string" then
                                vEntry = vCandidate
                                break
                            end
                        end
                        if vEntry then
                            vPayload[vItem.Name] = vPayload[vItem.Name] or {}
                            if not vPayload[vItem.Name][vSlot] then
                                local vTemplate = v38 and v38.Cosmetics[vEntry.Name]
                                vPayload[vItem.Name][vSlot] = {
                                    Name = vEntry.Name,
                                    Type = vEntry.Type or vSlot,
                                    Seed = tonumber(vEntry.Seed) or math.random(1, 1000000),
                                    Inverted = vEntry.Inverted,
                                    OnlyUseFavorites = vEntry.OnlyUseFavorites,
                                    ViewModelName = vEntry.ViewModelName
                                        or (type(vTemplate) == "table" and vTemplate.ViewModelName)
                                        or nil,
                                    SourceViewModelName = vEntry.SourceViewModelName
                                        or (type(vTemplate) == "table" and vTemplate.SourceViewModelName)
                                        or nil
                                }
                            end
                        end
                    end
                end
            end
            return vPayload
        end
        local function vSyncPublish(vForce)
            if not v44.ShareSkins or not v21 then
                return
            end
            vSyncCheckRelay()
            local vNow = tick()
            if not vForce and vNow - vSyncLastReport < 20 then
                return
            end
            vSyncLastReport = vNow
            local vPayload = vSyncCollectEquipped(v52())
            if not next(vPayload) then
                if vSyncLastSent then
                    vSyncLastSent = nil
                    local vHideBody = v37:JSONEncode({
                        placeId = tostring(game.PlaceId),
                        userId = tostring(v21.UserId)
                    })
                    task.spawn(function()
                        pcall(vSyncRequest, "POST", "/hide", vHideBody)
                    end)
                end
                return
            end
            local vBody = v37:JSONEncode({
                placeId = tostring(game.PlaceId),
                userId = tostring(v21.UserId),
                name = v21.DisplayName or v21.Name or "",
                skins = vPayload
            })
            if vSyncRequest("POST", "/report", vBody) then
                vSyncLastSent = vBody
            end
        end
        local function vSyncUnshare()
            if not vSyncLastSent then
                return
            end
            vSyncLastSent = nil
            local vBody = v37:JSONEncode({
                placeId = tostring(game.PlaceId),
                userId = tostring(v21.UserId)
            })
            task.spawn(function()
                pcall(vSyncRequest, "POST", "/hide", vBody)
            end)
        end
        local function vSyncFetch()
            if not v44.SeeOtherSkins then
                return
            end
            vSyncCheckRelay()
            local vData = vSyncRequest("GET", "/players?placeId=" .. tostring(game.PlaceId) .. "&exclude=" .. tostring(v21.UserId))
            if not vData or type(vData.players) ~= "table" then
                return
            end
            local vNext = {}
            for _, vEntry in ipairs(vData.players) do
                if type(vEntry) == "table" and vEntry.userId and type(vEntry.skins) == "table" then
                    vNext[tostring(vEntry.userId)] = vEntry.skins
                end
            end
            local vPreviousSignatures = vSyncSignatures
            local vNextSignatures = {}
            for vUserId, vSkins in pairs(vNext) do
                vNextSignatures[vUserId] = vSyncOutfitSignature(vSkins)
            end
            vRemoteSkins = vNext
            vSyncSignatures = vNextSignatures
            for vUserId, vSignature in pairs(vNextSignatures) do
                if vPreviousSignatures[vUserId] ~= vSignature then
                    local vPlayer = game.Players:GetPlayerByUserId(tonumber(vUserId))
                    if vPlayer then
                        task.spawn(function()
                            local vOk, vBuilt = pcall(vSyncRebuildPeer, vPlayer, false)
                            if not vOk or vBuilt == false then
                                vSyncSignatures[vUserId] = nil
                            end
                        end)
                    end
                end
            end
            for vUserId in pairs(vPreviousSignatures) do
                if not vNextSignatures[vUserId] then
                    vSyncEquipped[vUserId] = nil
                    local vPlayer = game.Players:GetPlayerByUserId(tonumber(vUserId))
                    if vPlayer then
                        task.spawn(function()
                            pcall(vSyncRebuildPeer, vPlayer, true)
                        end)
                    end
                end
            end
        end
        task.spawn(function()
            local vNextPublish = tick() + 5
            local vNextFetch = tick() + 1
            while not v47 do
                task.wait(1)
                if tick() >= vNextFetch then
                    vNextFetch = tick() + 15
                    if v44.SeeOtherSkins then
                        pcall(vSyncFetch)
                    end
                end
                if tick() >= vNextPublish then
                    vNextPublish = tick() + 20
                    if v44.ShareSkins then
                        pcall(vSyncPublish, false)
                    end
                end
                if v44.SeeOtherSkins then
                    pcall(vSyncTrackEquipped)
                end
            end
        end)
        if v44.ShareSkins then
            task.spawn(function()
                pcall(vSyncPublish, true)
            end)
        end
        v44.Accent = { 212, 175, 55 }
        local v56 = Color3.fromRGB(212, 175, 55)
        local v57 = v51(v44.ToggleKey)
        local function v58(v185)
            if v185 == "Skin" then
                return "Skins"
            elseif v185 == "Wrap" or v185 == "Wrapping" then
                return "Wraps"
            elseif v185 == "Charm" then
                return "Charms"
            end
            return nil
        end
        local function v59(v186)
            local v188
            local v189
            v188 = v38.Cosmetics[v186]
            if not v188 then
                return false
            end
            v189 = v58(v188.Type)
            if v189 and v44[v189] then
                return true
            end
            for v1104, v1105 in pairs(v44.IndividualUnlocks) do
                if v1105[v186] then
                    return true
                end
            end
            return false
        end
        for v190, v191 in ipairs({
            "OwnsCosmetic",
            "OwnsCosmeticNormally",
            "OwnsCosmeticUniversally",
            "OwnsCosmeticForWeapon",
            "OwnsCosmeticForSomething"
        }) do
            local v192 = v38[v191]
            if v192 then
                v38[v191] = function(v744, ...)
                    for v1015, v1016 in ipairs({ ... }) do
                        if type(v1016) == "string" and v38.Cosmetics[v1016] then
                            if v1016:find("MISSING_") then
                                break
                            end
                            if v59(v1016) then
                                return true
                            end
                            break
                        end
                    end
                    return v192(v744, ...)
                end
            end
        end
        local v60 = v39.Get
        v39.Get = function(v193, v194)
            local v196
            v196 = v60(v193, v194)
            if v194 == "CosmeticInventory" then
                local v1029
                v1029 = {}
                if v196 then
                    for v1254, v1255 in pairs(v196) do
                        v1029[v1254] = v1255
                    end
                end
                return setmetatable(v1029, {
                    __index = function(v1231, v1232)
                        if type(v1232) == "string" and v59(v1232) then
                            return true
                        end
                        if v196 then
                            return v196[v1232]
                        end
                        return nil
                    end
                })
            end
            return v196
        end
        v49(function()
            v39.Get = v60
        end)
        local v62 = v39.GetWeaponData
        if v62 then
            v39.GetWeaponData = function(v634, v635)
                local v636 = v62(v634, v635)
                if not v636 then
                    return nil
                end
                local v637 = {}
                for v746, v747 in pairs(v636) do
                    v637[v746] = v747
                end
                v637.Name = v635
                local v639 = v45[v635]
                if v639 then
                    for v911, v912 in pairs(v639) do
                        v637[v911] = v912
                        if v40 then
                            local v1175
                            local v1176
                            local v1177
                            v1175 = 0
                            v1176 = nil
                            v1177 = nil
                            v1176, v1177 = pcall(function()
                                return v40:ToEnum(v911)
                            end)
                            if v1176 and v1177 then
                                v637[v1177] = v912
                            end
                        end
                    end
                end
                return v637
            end
            v49(function()
                v39.GetWeaponData = v62
            end)
        end
        local v63
        do
            local v199
            v199 = tick()
            repeat
                local v872
                local v873
                v872 = v20:FindFirstChild("Remotes")
                v873 = v872 and v872:FindFirstChild("Data")
                v63 = v873 and v873:FindFirstChild("EquipCosmetic")
                if not v63 then
                    task.wait(0.25)
                end
            until v63 or tick() - v199 > 60
        end
        if v63 then
            pcall(function()
                local v641 = getrawmetatable(game)
                local v642 = v641.__namecall
                setreadonly(v641, false)
                v641.__namecall = function(v749, ...)
                    if v749 == v63 and getnamecallmethod() == "FireServer" then
                        local v1030 = { ... }
                        local v1031, v1032, v1033, v1034 = v1030[1], v1030[2], v1030[3], v1030[4] or {}
                        local v1035 = v38.Cosmetics[v1033]
                        if v1035 then
                            local v1106 = {}
                            for v1127, v1128 in pairs(v1035) do
                                v1106[v1127] = v1128
                            end
                            v1106.Name = v1033
                            v1106.Type = v1106.Type or v1032
                            v1106.Seed = v1106.Seed or math.random(1, 1000000)
                            if v50(v1106.Type) or v50(v1032) then
                                if v1034.Inverted ~= nil then
                                    v1106.Inverted = v1034.Inverted
                                end
                            else
                                v1106.Inverted = nil
                            end
                            if v42 then
                                pcall(function()
                                    local v1179 = v42:ToEnum(v1033)
                                    if v1179 then
                                        v1106.Enum = v1179
                                        v1106.ObjectID = v1179
                                    end
                                end)
                            end
                            v45[v1031] = v45[v1031] or {}
                            if v1033 == "None" or v1033 == "" then
                                v45[v1031][v1032] = nil
                                if not next(v45[v1031]) then
                                    v45[v1031] = nil
                                end
                            else
                                v45[v1031][v1032] = v1106
                            end
                            v53()
                            if v44.ShareSkins then
                                task.spawn(function()
                                    pcall(vSyncPublish, true)
                                end)
                            end
                            if _G.ZertzRefreshCosmetics then
                                pcall(_G.ZertzRefreshCosmetics)
                            end
                        end
                        return
                    end
                    return v642(v749, ...)
                end
                setreadonly(v641, true)
                v49(function()
                    pcall(function()
                        setreadonly(v641, false)
                        v641.__namecall = v642
                        setreadonly(v641, true)
                    end)
                end)
            end)
        end
        local v64
        local v65, v66 = pcall(function()
            v64 = require(v21.PlayerScripts.Modules.ClientReplicatedClasses.ClientFighter.ClientItem)
        end)
        if not v65 then
            v64 = nil
        end
        if v64 then
            local v584 = v64.GetViewModelDetails
            if v584 then
                v64.GetViewModelDetails = function(v876, ...)
                    local v877 = v584(v876, ...)
                    if type(v877) ~= "table" then
                        return v877
                    end
                    local v878 = v876.ClientFighter and v876.ClientFighter.Player
                    local v879 = v876.Name
                    if v878 ~= v21 then
                        local vRemote = vSyncRemoteWeapon(v878, v879)
                        if vRemote and vRemote.Skin then
                            local vCopy = {}
                            for vKey, vValue in pairs(v877) do
                                vCopy[vKey] = vValue
                            end
                            vCopy.ViewModelName = vSyncRemoteName(vRemote) or vRemote.Skin.Name
                            return vCopy
                        end
                        return v877
                    end
                    if v879 and v45[v879] and v45[v879].Skin then
                        local v961
                        local v962
                        v961 = vSyncRemoteName(v45[v879]) or v45[v879].Skin.Name
                        v962 = {}
                        for v1112, v1113 in pairs(v877) do
                            v962[v1112] = v1113
                        end
                        v962.ViewModelName = v961
                        return v962
                    end
                    return v877
                end
                v49(function()
                    v64.GetViewModelDetails = v584
                end)
            end
            local v585 = v64._CreateViewModel
            v64._CreateViewModel = function(v644, v645)
                local v646 = v644.ClientFighter and v644.ClientFighter.Player
                local v647 = v644.Name
                local v648 = nil
                if v646 and v646 ~= v21 and type(v645) == "table" then
                    pcall(vSyncCaptureOriginal, v644, v645)
                end
                if v646 == v21 and v45[v647] then
                    v648 = v45[v647]
                elseif v646 and v646 ~= v21 then
                    v648 = vSyncRemoteWeapon(v646, v647)
                    if v648 then
                        vSyncApplied[v644] = true
                    end
                end
                if v648 and type(v645) == "table" then
                    pcall(function()
                        local v915 = v644:ToEnum("Data")
                        if v915 and v645[v915] then
                            local v1018
                            v1018 = v645[v915]
                            for v1200, v1201 in pairs(v648) do
                                local v1203
                                v1203 = v644:ToEnum(v1200)
                                if v1203 then
                                    v1018[v1203] = v1201
                                end
                            end
                            if v648.Skin then
                                local v1156
                                v1156 = v644:ToEnum("Name")
                                if v1156 then
                                    v1018[v1156] = vSyncRemoteName(v648) or v648.Skin.Name
                                end
                            end
                        end
                    end)
                end
                local v649, v650, v651, v652
                if v648 and type(v644.Data) == "table" then
                    pcall(function()
                        v649 = v644.Data.Name
                        v650 = v644.Data.Skin
                        v651 = v644.Data.Wrap
                        v652 = v644.Data.Charm
                        if v648.Skin then
                            v644.Data.Name = vSyncRemoteName(v648) or v648.Skin.Name
                            v644.Data.Skin = v648.Skin
                        end
                        if v648.Wrap then
                            v644.Data.Wrap = v648.Wrap
                        end
                        if v648.Charm then
                            v644.Data.Charm = v648.Charm
                        end
                    end)
                end
                local v653 = v585(v644, v645)
                if type(v644.Data) == "table" and v649 ~= nil then
                    pcall(function()
                        v644.Data.Name = v649
                        v644.Data.Skin = v650
                        v644.Data.Wrap = v651
                        v644.Data.Charm = v652
                    end)
                end
                if v646 and v646 ~= v21 and v653 then
                    vSyncScheduleVerify(v646, v644, v653)
                end
                return v653
            end
            v49(function()
                v64._CreateViewModel = v585
            end)
        end
        do
            local vViewModelModule
            pcall(function()
                local vClientItemScript = v21.PlayerScripts.Modules.ClientReplicatedClasses.ClientFighter.ClientItem
                local vViewModelScript = vClientItemScript:FindFirstChild("ClientViewModel")
                if vViewModelScript then
                    vViewModelModule = require(vViewModelScript)
                end
            end)
            if vViewModelModule and type(vViewModelModule.new) == "function" then
                local vViewModelNew = vViewModelModule.new
                vSyncClientViewModel = vViewModelModule
                vSyncViewModelNew = vViewModelNew
                vViewModelModule.new = function(vRepData, vCliItem)
                    local vItemPlayer = vCliItem and vCliItem.ClientFighter and vCliItem.ClientFighter.Player
                    if vItemPlayer and vItemPlayer ~= v21 and type(vRepData) == "table" then
                        pcall(vSyncCaptureOriginal, vCliItem, vRepData)
                    end
                    if v44.SeeOtherSkins and type(vRepData) == "table" and vCliItem and vItemPlayer then
                        if vItemPlayer ~= v21 then
                            local vRemote = vSyncRemoteWeapon(vItemPlayer, vCliItem.Name)
                            if vRemote then
                                vSyncApplied[vCliItem] = true
                                local vDataKey = v40 and v40:ToEnum("Data") or vCliItem:ToEnum("Data")
                                if vDataKey then
                                    local vData = vRepData[vDataKey]
                                    if type(vData) ~= "table" then
                                        vData = {}
                                        vRepData[vDataKey] = vData
                                    end
                                    if vRemote.Skin then
                                        local vSkinKey = v40 and v40:ToEnum("Skin") or vCliItem:ToEnum("Skin")
                                        if vSkinKey then
                                            vData[vSkinKey] = vRemote.Skin
                                        end
                                        local vNameKey = v40 and v40:ToEnum("Name") or vCliItem:ToEnum("Name")
                                        if vNameKey then
                                            vData[vNameKey] = vSyncRemoteName(vRemote) or vRemote.Skin.Name
                                        end
                                    end
                                    if vRemote.Wrap then
                                        local vWrapKey = v40 and v40:ToEnum("Wrap") or vCliItem:ToEnum("Wrap")
                                        if vWrapKey then
                                            vData[vWrapKey] = vRemote.Wrap
                                        end
                                    end
                                    if vRemote.Charm then
                                        local vCharmKey = v40 and v40:ToEnum("Charm") or vCliItem:ToEnum("Charm")
                                        if vCharmKey then
                                            vData[vCharmKey] = vRemote.Charm
                                        end
                                    end
                                end
                            end
                        end
                    end
                    local vResult = vViewModelNew(vRepData, vCliItem)
                    if vItemPlayer and vItemPlayer ~= v21 and type(vResult) == "table" then
                        vSyncScheduleVerify(vItemPlayer, vCliItem, vResult)
                    end
                    return vResult
                end
                v49(function()
                    vViewModelModule.new = vViewModelNew
                end)
            end
        end
        local v67 = v41.GetViewModelImageFromWeaponData
        if v67 then
            v41.GetViewModelImageFromWeaponData = function(v1036, v1037, v1038)
                local v1040
                local v1041
                if not v1037 then
                    return v67(v1036, v1037, v1038)
                end
                v1040 = v1037.Name
                v1041 = v1037.Skin
                if not v1041 and v45[v1040] and v45[v1040].Skin then
                    v1041 = v45[v1040].Skin
                end
                if v1041 then
                    local v1186 = v1036.ViewModels and v1036.ViewModels[v1041.Name]
                    if v1186 then
                        return v1186[v1038 and "ImageHighResolution" or "Image"] or v1186.Image
                    end
                end
                return v67(v1036, v1037, v1038)
            end
            v49(function()
                v41.GetViewModelImageFromWeaponData = v67
            end)
        end
        local v68 = game:GetService("UserInputService")
        local v69 = game:GetService("CoreGui")
        local v70 = Instance.new("ScreenGui")
        v70.Name = "ZertzSkinChanger"
        v70.ResetOnSpawn = false
        v70.IgnoreGuiInset = true
        v70.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        if syn and syn.protect_gui then
            syn.protect_gui(v70)
            v70.Parent = v69
        elseif gethui then
            v70.Parent = gethui()
        else
            v70.Parent = v69
        end
        local v76 = Instance.new("Frame")
        v76.Size = UDim2.new(1, 0, 1, 0)
        v76.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v76.BackgroundTransparency = 0.55
        v76.BorderSizePixel = 0
        v76.ZIndex = 1
        v76.Parent = v70
        local v83 = Instance.new("Frame")
        v83.Size = UDim2.new(0, 720, 0, 480)
        v83.Position = UDim2.new(0.5, -360, 0.5, -240)
        v83.BackgroundColor3 = Color3.fromRGB(9, 9, 10)
        v83.BorderSizePixel = 0
        v83.Active = true
        v83.Draggable = true
        v83.ClipsDescendants = true
        v83.ZIndex = 10
        v83.Parent = v70
        Instance.new("UICorner", v83).CornerRadius = UDim.new(0, 10)
        local vZertzOutline = Instance.new("UIStroke")
        vZertzOutline.Color = Color3.fromRGB(120, 98, 44)
        vZertzOutline.Thickness = 1
        vZertzOutline.Transparency = 0.25
        vZertzOutline.Parent = v83
        local vZertzScale = Instance.new("UIScale")
        vZertzScale.Parent = v83
        local function vZertzUpdateScale()
            local vZertzViewport = v70.AbsoluteSize
            if vZertzViewport.X <= 0 or vZertzViewport.Y <= 0 then
                return
            end
            local vZertzS = math.min((vZertzViewport.X - 24) / 720, (vZertzViewport.Y - 24) / 480, 1)
            vZertzS = math.max(0.42, math.min(vZertzS, 1))
            vZertzScale.Scale = vZertzS
            v83.Position = UDim2.new(0.5, -360 * vZertzS, 0.5, -240 * vZertzS)
        end
        vZertzUpdateScale()
        v70:GetPropertyChangedSignal("AbsoluteSize"):Connect(vZertzUpdateScale)
        local v94 = Instance.new("Frame")
        v94.Size = UDim2.new(1, 0, 0, 44)
        v94.BackgroundColor3 = Color3.fromRGB(9, 9, 10)
        v94.BorderSizePixel = 0
        v94.ZIndex = 11
        v94.Parent = v83
        local v100 = Instance.new("Frame")
        v100.Size = UDim2.new(1, 0, 0, 1)
        v100.Position = UDim2.new(0, 0, 1, -1)
        v100.BackgroundColor3 = Color3.fromRGB(42, 38, 28)
        v100.BorderSizePixel = 0
        v100.ZIndex = 12
        v100.Parent = v94
        local v107 = Instance.new("TextLabel")
        v107.Size = UDim2.new(0, 260, 1, 0)
        v107.Position = UDim2.new(0, 18, 0, 0)
        v107.BackgroundTransparency = 1
        v107.Text = "ZERTZ SKIN CHANGER \194\183 v1.9.2"
        v107.TextColor3 = Color3.fromRGB(246, 240, 226)
        v107.TextSize = 15
        v107.Font = Enum.Font.GothamBold
        v107.TextXAlignment = Enum.TextXAlignment.Left
        v107.ZIndex = 12
        v107.Parent = v94
        local v120 = Instance.new("Frame")
        v120.Size = UDim2.new(0, 500, 1, 0)
        v120.Position = UDim2.new(0, 260, 0, 0)
        v120.BackgroundTransparency = 1
        v120.ZIndex = 12
        v120.Parent = v94
        local v126 = Instance.new("UIListLayout")
        v126.FillDirection = Enum.FillDirection.Horizontal
        v126.SortOrder = Enum.SortOrder.LayoutOrder
        v126.Padding = UDim.new(0, 6)
        v126.VerticalAlignment = Enum.VerticalAlignment.Center
        v126.Parent = v120
        local v135 = Instance.new("TextButton")
        v135.Size = UDim2.new(0, 28, 0, 28)
        v135.Position = UDim2.new(1, -38, 0.5, -14)
        v135.BackgroundColor3 = Color3.fromRGB(140, 112, 34)
        v135.Text = "\195\151"
        v135.TextColor3 = Color3.fromRGB(255, 255, 255)
        v135.TextSize = 16
        v135.Font = Enum.Font.GothamBold
        v135.AutoButtonColor = false
        v135.ZIndex = 12
        v135.Parent = v94
        Instance.new("UICorner", v135).CornerRadius = UDim.new(0, 6)
        v135.MouseButton1Click:Connect(function()
            v83.Visible = false
            v76.Visible = false
        end)
        local vDiscordLink = "https://discord.gg/s9RK8SExTd"
        local vDiscordToast = Instance.new("Frame")
        vDiscordToast.Name = "DiscordInvite"
        vDiscordToast.AnchorPoint = Vector2.new(1, 1)
        vDiscordToast.Position = UDim2.new(1, 360, 1, -18)
        vDiscordToast.Size = UDim2.new(0, 320, 0, 124)
        vDiscordToast.BackgroundColor3 = Color3.fromRGB(12, 12, 13)
        vDiscordToast.BackgroundTransparency = 0.05
        vDiscordToast.BorderSizePixel = 0
        vDiscordToast.ZIndex = 60
        vDiscordToast.Visible = true
        vDiscordToast.Parent = v70
        Instance.new("UICorner", vDiscordToast).CornerRadius = UDim.new(0, 10)
        local vDiscordStroke = Instance.new("UIStroke")
        vDiscordStroke.Color = Color3.fromRGB(212, 175, 55)
        vDiscordStroke.Thickness = 1
        vDiscordStroke.Transparency = 0.35
        vDiscordStroke.Parent = vDiscordToast
        local vDiscordTitle = Instance.new("TextLabel")
        vDiscordTitle.Size = UDim2.new(1, -56, 0, 22)
        vDiscordTitle.Position = UDim2.new(0, 14, 0, 12)
        vDiscordTitle.BackgroundTransparency = 1
        vDiscordTitle.Text = "Join the ZERTZ Discord?"
        vDiscordTitle.TextColor3 = Color3.fromRGB(246, 240, 226)
        vDiscordTitle.TextSize = 15
        vDiscordTitle.Font = Enum.Font.GothamBold
        vDiscordTitle.TextXAlignment = Enum.TextXAlignment.Left
        vDiscordTitle.ZIndex = 61
        vDiscordTitle.Parent = vDiscordToast
        local vDiscordSub = Instance.new("TextLabel")
        vDiscordSub.Size = UDim2.new(1, -28, 0, 34)
        vDiscordSub.Position = UDim2.new(0, 14, 0, 34)
        vDiscordSub.BackgroundTransparency = 1
        vDiscordSub.Text = "discord.gg/s9RK8SExTd\nUpdates, help, and config sharing."
        vDiscordSub.TextColor3 = Color3.fromRGB(190, 184, 170)
        vDiscordSub.TextSize = 12
        vDiscordSub.Font = Enum.Font.Gotham
        vDiscordSub.TextXAlignment = Enum.TextXAlignment.Left
        vDiscordSub.TextYAlignment = Enum.TextYAlignment.Top
        vDiscordSub.ZIndex = 61
        vDiscordSub.Parent = vDiscordToast
        local vDiscordJoin = Instance.new("TextButton")
        vDiscordJoin.Size = UDim2.new(0, 128, 0, 30)
        vDiscordJoin.Position = UDim2.new(0, 14, 1, -42)
        vDiscordJoin.BackgroundColor3 = Color3.fromRGB(212, 175, 55)
        vDiscordJoin.Text = "Join Discord"
        vDiscordJoin.TextColor3 = Color3.fromRGB(20, 18, 12)
        vDiscordJoin.TextSize = 13
        vDiscordJoin.Font = Enum.Font.GothamBold
        vDiscordJoin.AutoButtonColor = false
        vDiscordJoin.ZIndex = 61
        vDiscordJoin.Parent = vDiscordToast
        Instance.new("UICorner", vDiscordJoin).CornerRadius = UDim.new(0, 6)
        local vDiscordLater = Instance.new("TextButton")
        vDiscordLater.Size = UDim2.new(0, 96, 0, 30)
        vDiscordLater.Position = UDim2.new(0, 150, 1, -42)
        vDiscordLater.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
        vDiscordLater.Text = "Not now"
        vDiscordLater.TextColor3 = Color3.fromRGB(200, 196, 188)
        vDiscordLater.TextSize = 13
        vDiscordLater.Font = Enum.Font.Gotham
        vDiscordLater.AutoButtonColor = false
        vDiscordLater.ZIndex = 61
        vDiscordLater.Parent = vDiscordToast
        Instance.new("UICorner", vDiscordLater).CornerRadius = UDim.new(0, 6)
        local vDiscordClose = Instance.new("TextButton")
        vDiscordClose.Size = UDim2.new(0, 26, 0, 26)
        vDiscordClose.Position = UDim2.new(1, -38, 0, 10)
        vDiscordClose.BackgroundTransparency = 1
        vDiscordClose.Text = "\195\151"
        vDiscordClose.TextColor3 = Color3.fromRGB(150, 146, 138)
        vDiscordClose.TextSize = 16
        vDiscordClose.Font = Enum.Font.GothamBold
        vDiscordClose.ZIndex = 61
        vDiscordClose.Parent = vDiscordToast
        local function vDiscordHide()
            if not vDiscordToast.Visible then
                return
            end
            local vDiscordTween = v36:Create(vDiscordToast,
                TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Position = UDim2.new(1, 360, 1, -18),
                    BackgroundTransparency = 1
                })
            vDiscordTween:Play()
            vDiscordTween.Completed:Connect(function()
                vDiscordToast.Visible = false
            end)
        end
        local function vDiscordOpen()
            local vOpened = false
            if type(openbrowser) == "function" then
                vOpened = pcall(openbrowser, vDiscordLink)
            elseif type(open_browser) == "function" then
                vOpened = pcall(open_browser, vDiscordLink)
            elseif type(OpenBrowser) == "function" then
                vOpened = pcall(OpenBrowser, vDiscordLink)
            end
            if not vOpened then
                if type(setclipboard) == "function" then
                    pcall(setclipboard, vDiscordLink)
                elseif type(toclipboard) == "function" then
                    pcall(toclipboard, vDiscordLink)
                end
            end
            vDiscordSub.Text = vOpened
                and "Opening Discord..."
                or "Invite copied! Paste it in your browser."
            task.delay(2.5, vDiscordHide)
        end
        vDiscordJoin.MouseButton1Click:Connect(vDiscordOpen)
        vDiscordLater.MouseButton1Click:Connect(vDiscordHide)
        vDiscordClose.MouseButton1Click:Connect(vDiscordHide)
        vDiscordJoin.MouseEnter:Connect(function()
            vDiscordJoin.BackgroundColor3 = Color3.fromRGB(230, 196, 80)
        end)
        vDiscordJoin.MouseLeave:Connect(function()
            vDiscordJoin.BackgroundColor3 = Color3.fromRGB(212, 175, 55)
        end)
        task.delay(3, function()
            if vDiscordToast and vDiscordToast.Parent then
                vDiscordToast.Visible = true
                vDiscordToast.BackgroundTransparency = 0.05
                v36:Create(vDiscordToast,
                    TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Position = UDim2.new(1, -18, 1, -18)
                    }):Play()
            end
        end)
        local v147 = Instance.new("ScrollingFrame")
        v147.Size = UDim2.new(1, -36, 1, -76)
        v147.Position = UDim2.new(0, 18, 0, 58)
        v147.BackgroundTransparency = 1
        v147.BorderSizePixel = 0
        v147.ScrollBarThickness = 4
        v147.ScrollBarImageColor3 = Color3.fromRGB(212, 175, 55)
        v147.CanvasSize = UDim2.new(0, 0, 0, 0)
        v147.AutomaticCanvasSize = Enum.AutomaticSize.Y
        v147.ZIndex = 11
        v147.Parent = v83
        local v159 = Instance.new("UIListLayout")
        v159.SortOrder = Enum.SortOrder.LayoutOrder
        v159.Padding = UDim.new(0, 10)
        v159.Parent = v147
        local v163, v164 = {}, {}
        local function v166(v201, v202)
            local v204
            local v205
            local v206
            local v207
            v204 = Instance.new("Frame")
            v204.Size = UDim2.new(0, 82, 0, 32)
            v204.BackgroundTransparency = 1
            v204.LayoutOrder = v202
            v204.ZIndex = 12
            v204.Parent = v120
            v205 = Instance.new("TextButton")
            v205.Size = UDim2.new(1, 0, 1, -3)
            v205.BackgroundTransparency = 1
            v205.Text = v201
            v205.TextColor3 = Color3.fromRGB(196, 188, 168)
            v205.TextSize = 13
            v205.Font = Enum.Font.GothamMedium
            v205.AutoButtonColor = false
            v205.ZIndex = 13
            v205.Parent = v204
            v206 = Instance.new("Frame")
            v206.Size = UDim2.new(1, -8, 0, 2)
            v206.Position = UDim2.new(0, 4, 1, -2)
            v206.BackgroundColor3 = v56
            v206.BorderSizePixel = 0
            v206.Visible = false
            v206.ZIndex = 14
            v206.Parent = v204
            v207 = { active = false }
            v164[#v164 + 1] = { btn = v205, underline = v206, data = v207, name = v201 }
            v205.MouseButton1Click:Connect(function()
                for v1136, v1137 in ipairs(v164) do
                    v1137.data.active = v1137.name == v201
                    v1137.btn.TextColor3 = v1137.data.active and v56 or Color3.fromRGB(196, 188, 168)
                    v1137.underline.Visible = v1137.data.active
                end
                for v1140, v1141 in pairs(v163) do
                    v1141.Visible = v1140 == v201
                end
            end)
        end
        local function v167(v208)
            local v210
            local v211
            local v212
            v210 = 0
            v211 = nil
            v212 = nil
            v211 = Instance.new("Frame")
            v211.Size = UDim2.new(1, 0, 0, 0)
            v211.AutomaticSize = Enum.AutomaticSize.Y
            v211.BackgroundTransparency = 1
            v211.Visible = false
            v211.ZIndex = 11
            v211.Parent = v147
            v212 = Instance.new("UIListLayout")
            v212.SortOrder = Enum.SortOrder.LayoutOrder
            v212.Padding = UDim.new(0, 10)
            v212.Parent = v211
            v163[v208] = v211
            return v211
        end
        local function v168(v213, v214, v215)
            local v217
            local v218
            local v219
            local v220
            local v221
            v217 = Instance.new("Frame")
            v217.Size = UDim2.new(0.5, -5, 0, 0)
            v217.AutomaticSize = Enum.AutomaticSize.Y
            v217.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
            v217.BorderSizePixel = 0
            v217.LayoutOrder = v215
            v217.ZIndex = 11
            v217.Parent = v213
            Instance.new("UICorner", v217).CornerRadius = UDim.new(0, 8)
            local vZertzCardStroke = Instance.new("UIStroke")
            vZertzCardStroke.Color = Color3.fromRGB(84, 70, 34)
            vZertzCardStroke.Thickness = 1
            vZertzCardStroke.Transparency = 0.4
            vZertzCardStroke.Parent = v217
            v218 = Instance.new("TextLabel")
            v218.Size = UDim2.new(1, -20, 0, 28)
            v218.Position = UDim2.new(0, 14, 0, 6)
            v218.BackgroundTransparency = 1
            v218.Text = v214
            v218.TextColor3 = Color3.fromRGB(246, 240, 226)
            v218.TextSize = 13
            v218.Font = Enum.Font.GothamBold
            v218.TextXAlignment = Enum.TextXAlignment.Left
            v218.ZIndex = 12
            v218.Parent = v217
            v219 = Instance.new("Frame")
            v219.Size = UDim2.new(1, -28, 0, 0)
            v219.Position = UDim2.new(0, 14, 0, 38)
            v219.AutomaticSize = Enum.AutomaticSize.Y
            v219.BackgroundTransparency = 1
            v219.ZIndex = 12
            v219.Parent = v217
            v220 = Instance.new("UIListLayout")
            v220.SortOrder = Enum.SortOrder.LayoutOrder
            v220.Padding = UDim.new(0, 8)
            v220.Parent = v219
            v221 = Instance.new("UIPadding")
            v221.PaddingBottom = UDim.new(0, 12)
            v221.Parent = v217
            return v217, v219
        end
        local function v169(v222, v223)
            local v225
            local v226
            v225 = Instance.new("Frame")
            v225.Size = UDim2.new(1, 0, 0, 0)
            v225.AutomaticSize = Enum.AutomaticSize.Y
            v225.BackgroundTransparency = 1
            v225.LayoutOrder = v223
            v225.ZIndex = 11
            v225.Parent = v222
            v226 = Instance.new("UIListLayout")
            v226.FillDirection = Enum.FillDirection.Horizontal
            v226.SortOrder = Enum.SortOrder.LayoutOrder
            v226.Padding = UDim.new(0, 10)
            v226.Parent = v225
            return v225
        end
        local function v170(v227, v228, v229, v230)
            local v231 = Instance.new("TextButton")
            v231.Size = UDim2.new(1, 0, 0, 30)
            v231.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            v231.Text = v228
            v231.TextColor3 = Color3.fromRGB(238, 232, 218)
            v231.TextSize = 12
            v231.Font = Enum.Font.GothamMedium
            v231.AutoButtonColor = false
            v231.LayoutOrder = v230
            v231.ZIndex = 13
            v231.Parent = v227
            Instance.new("UICorner", v231).CornerRadius = UDim.new(0, 5)
            v231.MouseEnter:Connect(function()
                v231.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
            end)
            v231.MouseLeave:Connect(function()
                v231.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            end)
            v231.MouseButton1Click:Connect(v229)
            return v231
        end
        local function v171(v244, v245, v246, v247)
            local v249
            v249 = Instance.new("TextButton")
            v249.Size = UDim2.new(1, 0, 0, 32)
            v249.BackgroundColor3 = v56
            v249.Text = v245
            v249.TextColor3 = Color3.fromRGB(24, 20, 10)
            v249.TextSize = 12
            v249.Font = Enum.Font.GothamBold
            v249.AutoButtonColor = false
            v249.LayoutOrder = v247
            v249.ZIndex = 13
            v249.Parent = v244
            Instance.new("UICorner", v249).CornerRadius = UDim.new(0, 5)
            vConfigRefs.PrimaryButtons = vConfigRefs.PrimaryButtons or {}
            vConfigRefs.PrimaryButtons[#vConfigRefs.PrimaryButtons + 1] = v249
            v249.MouseButton1Click:Connect(v246)
            return v249
        end
        local function v172(v250, v251, v252, v253, v254)
            local v256
            local v257
            local v258
            local v259
            local v260
            v256 = Instance.new("Frame")
            v256.Size = UDim2.new(1, 0, 0, 32)
            v256.BackgroundTransparency = 1
            v256.LayoutOrder = v254
            v256.ZIndex = 13
            v256.Parent = v250
            v257 = Instance.new("TextLabel")
            v257.Size = UDim2.new(1, -60, 1, 0)
            v257.BackgroundTransparency = 1
            v257.Text = v251
            v257.TextColor3 = Color3.fromRGB(238, 232, 218)
            v257.TextSize = 13
            v257.Font = Enum.Font.GothamMedium
            v257.TextXAlignment = Enum.TextXAlignment.Left
            v257.ZIndex = 14
            v257.Parent = v256
            v258 = Instance.new("TextButton")
            v258.Size = UDim2.new(0, 44, 0, 22)
            v258.Position = UDim2.new(1, -44, 0.5, -11)
            v258.BackgroundColor3 = v252 and v56 or Color3.fromRGB(42, 38, 28)
            v258.Text = ""
            v258.AutoButtonColor = false
            v258.ZIndex = 14
            v258.Parent = v256
            Instance.new("UICorner", v258).CornerRadius = UDim.new(1, 0)
            v259 = Instance.new("Frame")
            v259.Size = UDim2.new(0, 16, 0, 16)
            v259.Position = v252 and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
            v259.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            v259.BorderSizePixel = 0
            v259.ZIndex = 15
            v259.Parent = v258
            Instance.new("UICorner", v259).CornerRadius = UDim.new(1, 0)
            v260 = v252
            vConfigRefs.ToggleSetters = vConfigRefs.ToggleSetters or {}
            vConfigRefs.ToggleSetters[v251] = function(vSet)
                v260 = vSet and true or false
                v258.BackgroundColor3 = v260 and v56 or Color3.fromRGB(42, 38, 28)
                v259.Position = v260 and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
            end
            v258.MouseButton1Click:Connect(function()
                v260 = not v260
                v258.BackgroundColor3 = v260 and v56 or Color3.fromRGB(42, 38, 28)
                v259.Position = v260 and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
                v253(v260)
            end)
        end
        local v173 = {
            Common = Color3.fromRGB(196, 188, 168),
            Rare = Color3.fromRGB(90, 170, 255),
            Legendary = Color3.fromRGB(245, 200, 90),
            Mythical = Color3.fromRGB(220, 90, 220),
            Unique = Color3.fromRGB(120, 240, 160),
            Unobtainable = Color3.fromRGB(150, 150, 150)
        }
        v166("Home", 1)
        v166("UNLOCKER", 2)
        v166("Cosmetics", 3)
        v166("Settings", 4)
        v166("Configs", 5)
        v167("Home")
        v167("UNLOCKER")
        v167("Cosmetics")
        v167("Settings")
        v167("Configs")
        do
            local v261 = v163["Home"]
            local v262 = Instance.new("Frame")
            v262.Size = UDim2.new(1, 0, 0, 90)
            v262.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
            v262.BorderSizePixel = 0
            v262.LayoutOrder = 1
            v262.ZIndex = 11
            v262.Parent = v261
            Instance.new("UICorner", v262).CornerRadius = UDim.new(0, 8)
            local v270 = Instance.new("TextLabel")
            v270.Size = UDim2.new(1, -40, 0, 30)
            v270.Position = UDim2.new(0, 20, 0, 18)
            v270.BackgroundTransparency = 1
            v270.Text = "ZERTZ SKIN CHANGER"
            v270.TextColor3 = Color3.fromRGB(246, 240, 226)
            v270.TextSize = 22
            v270.Font = Enum.Font.GothamBold
            v270.TextXAlignment = Enum.TextXAlignment.Left
            v270.ZIndex = 12
            v270.Parent = v262
            local v283 = Instance.new("TextLabel")
            v283.Size = UDim2.new(1, -40, 0, 20)
            v283.Position = UDim2.new(0, 20, 0, 50)
            v283.BackgroundTransparency = 1
            v283.Text = "originally by apollo, edited by ZERTZ"
            v283.TextColor3 = Color3.fromRGB(224, 214, 188)
            v283.TextSize = 13
            v283.Font = Enum.Font.Gotham
            v283.TextXAlignment = Enum.TextXAlignment.Left
            v283.ZIndex = 12
            v283.Parent = v262
            local v295 = v169(v261, 2)
            local v296, v297 = v168(v295, "Status", 1)
            local v298 = Instance.new("TextLabel")
            v298.Size = UDim2.new(1, 0, 0, 20)
            v298.BackgroundTransparency = 1
            v298.Text = "\226\156\147 Working"
            v298.TextColor3 = Color3.fromRGB(235, 200, 105)
            v298.TextSize = 13
            v298.Font = Enum.Font.GothamMedium
            v298.TextXAlignment = Enum.TextXAlignment.Left
            v298.ZIndex = 13
            v298.Parent = v297
            local v296, v309 = v168(v295, "Hotkey", 2)
            local v310 = Instance.new("TextLabel")
            v310.Size = UDim2.new(1, 0, 0, 24)
            v310.BackgroundTransparency = 1
            v310.Text = v44.ToggleKey
            v310.TextColor3 = v56
            v310.TextSize = 16
            v310.Font = Enum.Font.GothamBold
            v310.TextXAlignment = Enum.TextXAlignment.Left
            v310.ZIndex = 13
            v310.Parent = v309
            local vZertzCredits = Instance.new("Frame")
            vZertzCredits.Size = UDim2.new(1, 0, 0, 0)
            vZertzCredits.AutomaticSize = Enum.AutomaticSize.Y
            vZertzCredits.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
            vZertzCredits.BorderSizePixel = 0
            vZertzCredits.LayoutOrder = 3
            vZertzCredits.ZIndex = 11
            vZertzCredits.Parent = v261
            Instance.new("UICorner", vZertzCredits).CornerRadius = UDim.new(0, 8)
            local vZertzCredPad = Instance.new("UIPadding", vZertzCredits)
            vZertzCredPad.PaddingLeft = UDim.new(0, 16)
            vZertzCredPad.PaddingRight = UDim.new(0, 16)
            vZertzCredPad.PaddingTop = UDim.new(0, 12)
            vZertzCredPad.PaddingBottom = UDim.new(0, 12)
            local vZertzCredList = Instance.new("UIListLayout")
            vZertzCredList.SortOrder = Enum.SortOrder.LayoutOrder
            vZertzCredList.Padding = UDim.new(0, 6)
            vZertzCredList.Parent = vZertzCredits
            local vZertzCredTitle = Instance.new("TextLabel")
            vZertzCredTitle.Size = UDim2.new(1, 0, 0, 20)
            vZertzCredTitle.BackgroundTransparency = 1
            vZertzCredTitle.Text = "Credits"
            vZertzCredTitle.TextColor3 = Color3.fromRGB(246, 240, 226)
            vZertzCredTitle.TextSize = 13
            vZertzCredTitle.Font = Enum.Font.GothamBold
            vZertzCredTitle.TextXAlignment = Enum.TextXAlignment.Left
            vZertzCredTitle.ZIndex = 12
            vZertzCredTitle.Parent = vZertzCredits
            local vZertzCredLine = Instance.new("TextLabel")
            vZertzCredLine.Size = UDim2.new(1, 0, 0, 18)
            vZertzCredLine.BackgroundTransparency = 1
            vZertzCredLine.Text = "originally by apollo, edited by ZERTZ"
            vZertzCredLine.TextColor3 = Color3.fromRGB(224, 214, 188)
            vZertzCredLine.TextSize = 13
            vZertzCredLine.Font = Enum.Font.Gotham
            vZertzCredLine.TextXAlignment = Enum.TextXAlignment.Left
            vZertzCredLine.ZIndex = 12
            vZertzCredLine.Parent = vZertzCredits
        end
        local function v174(v321)
            local v323
            local v324
            if not v70 or v47 then
                return
            end
            v323 = v70:FindFirstChild("ZertzToast")
            if v323 then
                v323:Destroy()
            end
            v324 = Instance.new("TextLabel")
            v324.Name = "ZertzToast"
            v324.Size = UDim2.new(0, 200, 0, 34)
            v324.Position = UDim2.new(0.5, -100, 0, -40)
            v324.BackgroundColor3 = Color3.fromRGB(150, 118, 42)
            v324.BorderSizePixel = 0
            v324.Text = "\226\156\147 " .. tostring(v321)
            v324.TextColor3 = Color3.fromRGB(255, 255, 255)
            v324.TextSize = 13
            v324.Font = Enum.Font.GothamBold
            v324.ZIndex = 9000
            v324.Parent = v70
            Instance.new("UICorner", v324).CornerRadius = UDim.new(0, 8)
            v36:Create(v324, TweenInfo.new(0.25), { Position = UDim2.new(0.5, -100, 0, 20) }):Play()
            task.delay(1.5, function()
                if v324 and v324.Parent then
                    local v992 = v36:Create(v324, TweenInfo.new(0.3), {
                        Position = UDim2.new(0.5, -100, 0, -40),
                        BackgroundTransparency = 1,
                        TextTransparency = 1
                    })
                    v992:Play()
                    v992.Completed:Connect(function()
                        if v324 then
                            v324:Destroy()
                        end
                    end)
                end
            end)
        end
        local function v175(v325, v326, v327, v328)
            local v330
            if type(v325) ~= "string" or v325 == "" then
                return
            end
            v330 = v38.Cosmetics[v327]
            if not v330 then
                return
            end
            v45[v325] = v45[v325] or {}
            if v327 == "None" or v327 == "" then
                v45[v325][v326] = nil
                if not next(v45[v325]) then
                    v45[v325] = nil
                end
            else
                local v924
                v924 = {}
                for v1163, v1164 in pairs(v330) do
                    v924[v1163] = v1164
                end
                v924.Name = v327
                v924.Type = v330.Type or v326
                v924.Seed = v924.Seed or math.random(1, 1000000)
                if v50(v924.Type) or v50(v326) then
                    v924.Inverted = v328 and true or false
                else
                    v924.Inverted = nil
                end
                if v42 then
                    pcall(function()
                        local v1144
                        v1144 = v42:ToEnum(v327)
                        if v1144 then
                            v924.Enum = v1144
                            v924.ObjectID = v1144
                        end
                    end)
                end
                v45[v325][v326] = v924
            end
            v53()
            if v44.ShareSkins then
                task.spawn(function()
                    pcall(vSyncPublish, true)
                end)
            end
            if v326 == "Skin" or v326 == "Wrap" or v326 == "Wrapping" then
                task.spawn(function()
                    pcall(function()
                        local v1021 = require(v21.PlayerScripts.Controllers.FighterController)
                        if v1021.LocalFighter and v1021.LocalFighter.EquippedItem then
                            local v1100
                            v1100 = v1021.LocalFighter.EquippedItem
                            if v1100.Name == v325 and v1100.Data then
                                local v1206
                                v1206 = v1100.Data.ItemIndex
                                if v1206 then
                                    v1021.LocalFighter:EquipItem(v1206 % 3 + 1 + 0)
                                    task.wait(0.1)
                                    v1021.LocalFighter:EquipItem(v1206)
                                end
                            end
                        end
                    end)
                end)
            end
        end
        getgenv().ZertzApplyCosmetic = v175
        _G.ZertzApplyCosmetic = v175
        do
            local vUnlTab = v163["UNLOCKER"]
            local vUnlTotal = 0
            for vUnlScan in pairs(v38.Cosmetics) do
                vUnlTotal = vUnlTotal + 1
            end
            local vUnlBanner = Instance.new("Frame")
            vUnlBanner.Size = UDim2.new(1, 0, 0, 96)
            vUnlBanner.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
            vUnlBanner.BorderSizePixel = 0
            vUnlBanner.LayoutOrder = 1
            vUnlBanner.ZIndex = 11
            vUnlBanner.Parent = vUnlTab
            Instance.new("UICorner", vUnlBanner).CornerRadius = UDim.new(0, 8)
            local vUnlTitle = Instance.new("TextLabel")
            vUnlTitle.Size = UDim2.new(1, -40, 0, 30)
            vUnlTitle.Position = UDim2.new(0, 20, 0, 14)
            vUnlTitle.BackgroundTransparency = 1
            vUnlTitle.Text = "UNLOCKER"
            vUnlTitle.TextColor3 = Color3.fromRGB(246, 240, 226)
            vUnlTitle.TextSize = 24
            vUnlTitle.Font = Enum.Font.GothamBold
            vUnlTitle.TextXAlignment = Enum.TextXAlignment.Left
            vUnlTitle.ZIndex = 12
            vUnlTitle.Parent = vUnlBanner
            local vUnlSub = Instance.new("TextLabel")
            vUnlSub.Size = UDim2.new(1, -40, 0, 34)
            vUnlSub.Position = UDim2.new(0, 20, 0, 50)
            vUnlSub.BackgroundTransparency = 1
            vUnlSub.TextWrapped = true
            vUnlSub.Text = "Unlock every skin, wrap and charm in one click. " .. tostring(vUnlTotal) .. " cosmetics detected."
            vUnlSub.TextColor3 = Color3.fromRGB(224, 214, 188)
            vUnlSub.TextSize = 13
            vUnlSub.Font = Enum.Font.Gotham
            vUnlSub.TextXAlignment = Enum.TextXAlignment.Left
            vUnlSub.TextYAlignment = Enum.TextYAlignment.Top
            vUnlSub.ZIndex = 12
            vUnlSub.Parent = vUnlBanner
            local function vUnlCategoryOf(vUnlType)
                if vUnlType == "Skin" then
                    return "Skin"
                elseif vUnlType == "Wrap" or vUnlType == "Wrapping" then
                    return "Wrap"
                elseif vUnlType == "Charm" then
                    return "Charm"
                end
                return nil
            end
            local function vUnlReplicate()
                pcall(function()
                    if v39.CurrentData and v39.CurrentData.Replicate then
                        v39.CurrentData:Replicate("CosmeticInventory")
                        v39.CurrentData:Replicate("WeaponInventory")
                    end
                end)
            end
            local function vUnlApplyCategory(vUnlCat)
                v44.IndividualUnlocks[vUnlCat] = v44.IndividualUnlocks[vUnlCat] or {}
                for vUnlName, vUnlData in pairs(v38.Cosmetics) do
                    if vUnlCategoryOf(vUnlData.Type) == vUnlCat then
                        v44.IndividualUnlocks[vUnlCat][vUnlName] = true
                    end
                end
            end
            local vUnlRow = v169(vUnlTab, 2)
            local vUnlCatCard, vUnlCatIn = v168(vUnlRow, "Categories", 1)
            local vUnlActCard, vUnlActIn = v168(vUnlRow, "Actions", 2)
            local vUnlStatus = Instance.new("TextLabel")
            vUnlStatus.Size = UDim2.new(1, 0, 0, 40)
            vUnlStatus.BackgroundTransparency = 1
            vUnlStatus.TextWrapped = true
            vUnlStatus.TextSize = 12
            vUnlStatus.Font = Enum.Font.GothamMedium
            vUnlStatus.TextColor3 = Color3.fromRGB(235, 200, 105)
            vUnlStatus.TextXAlignment = Enum.TextXAlignment.Left
            vUnlStatus.ZIndex = 13
            vUnlStatus.LayoutOrder = 3
            vUnlStatus.Parent = vUnlActIn
            local function vUnlRefreshStatus()
                vUnlStatus.Text = "Skins " .. (v44.Skins and "ON" or "off") .. "   \194\183   Wraps " .. (v44.Wraps and "ON" or "off") .. "   \194\183   Charms " .. (v44.Charms and "ON" or "off")
            end
            vConfigRefs.RefreshUnlocker = vUnlRefreshStatus
            vUnlRefreshStatus()
            v171(vUnlActIn, "UNLOCK ALL", function()
                v44.Skins = true
                v44.Wraps = true
                v44.Charms = true
                vUnlApplyCategory("Skin")
                vUnlApplyCategory("Wrap")
                vUnlApplyCategory("Charm")
                v53()
                vUnlReplicate()
                vUnlRefreshStatus()
                v174("Unlocked everything!")
            end, 1)
            v170(vUnlActIn, "Lock All", function()
                v44.Skins = false
                v44.Wraps = false
                v44.Charms = false
                v44.IndividualUnlocks = { Skin = {}, Wrap = {}, Charm = {} }
                v53()
                vUnlReplicate()
                vUnlRefreshStatus()
                v174("Everything locked.")
            end, 2)
            v170(vUnlCatIn, "Unlock Skins", function()
                v44.Skins = true
                vUnlApplyCategory("Skin")
                v53()
                vUnlReplicate()
                vUnlRefreshStatus()
                v174("Skins unlocked!")
            end, 1)
            v170(vUnlCatIn, "Unlock Wraps", function()
                v44.Wraps = true
                vUnlApplyCategory("Wrap")
                v53()
                vUnlReplicate()
                vUnlRefreshStatus()
                v174("Wraps unlocked!")
            end, 2)
            v170(vUnlCatIn, "Unlock Charms", function()
                v44.Charms = true
                vUnlApplyCategory("Charm")
                v53()
                vUnlReplicate()
                vUnlRefreshStatus()
                v174("Charms unlocked!")
            end, 3)
            local vUnlNote = Instance.new("TextLabel")
            vUnlNote.Size = UDim2.new(1, 0, 0, 0)
            vUnlNote.AutomaticSize = Enum.AutomaticSize.Y
            vUnlNote.BackgroundTransparency = 1
            vUnlNote.TextWrapped = true
            vUnlNote.Text = "Unlocks are client-side only and saved to your config. Press UNLOCK ALL to make every cosmetic owned."
            vUnlNote.TextColor3 = Color3.fromRGB(158, 148, 126)
            vUnlNote.TextSize = 12
            vUnlNote.Font = Enum.Font.Gotham
            vUnlNote.TextXAlignment = Enum.TextXAlignment.Left
            vUnlNote.ZIndex = 12
            vUnlNote.LayoutOrder = 3
            vUnlNote.Parent = vUnlTab
        end
        do
            local v331 = v163["Cosmetics"]
            local v332 = nil
            local v333 = "Wrap"
            local v334 = false
            local v335 = Instance.new("Frame")
            v335.Size = UDim2.new(1, 0, 0, 420)
            v335.BackgroundTransparency = 1
            v335.LayoutOrder = 1
            v335.ZIndex = 11
            v335.Parent = v331
            local v341 = Instance.new("Frame")
            v341.Size = UDim2.new(0.38, -5, 1, 0)
            v341.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
            v341.BorderSizePixel = 0
            v341.ZIndex = 11
            v341.Parent = v335
            Instance.new("UICorner", v341).CornerRadius = UDim.new(0, 8)
            local v348 = Instance.new("TextLabel")
            v348.Size = UDim2.new(1, -20, 0, 28)
            v348.Position = UDim2.new(0, 14, 0, 6)
            v348.BackgroundTransparency = 1
            v348.Text = "Weapons"
            v348.TextColor3 = Color3.fromRGB(246, 240, 226)
            v348.TextSize = 13
            v348.Font = Enum.Font.GothamBold
            v348.TextXAlignment = Enum.TextXAlignment.Left
            v348.ZIndex = 12
            v348.Parent = v341
            local v361 = Instance.new("TextBox")
            v361.Size = UDim2.new(1, -28, 0, 26)
            v361.Position = UDim2.new(0, 14, 0, 36)
            v361.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            v361.BorderSizePixel = 0
            v361.PlaceholderText = "Search weapons..."
            v361.PlaceholderColor3 = Color3.fromRGB(158, 148, 126)
            v361.Text = ""
            v361.TextColor3 = Color3.fromRGB(238, 232, 218)
            v361.TextSize = 12
            v361.Font = Enum.Font.Gotham
            v361.ClearTextOnFocus = false
            v361.TextXAlignment = Enum.TextXAlignment.Left
            v361.ZIndex = 12
            v361.Parent = v341
            Instance.new("UICorner", v361).CornerRadius = UDim.new(0, 5)
            local v378 = Instance.new("UIPadding", v361)
            v378.PaddingLeft = UDim.new(0, 8)
            local v380 = Instance.new("ScrollingFrame")
            v380.Size = UDim2.new(1, -28, 1, -80)
            v380.Position = UDim2.new(0, 14, 0, 68)
            v380.BackgroundTransparency = 1
            v380.BorderSizePixel = 0
            v380.ScrollBarThickness = 4
            v380.ScrollBarImageColor3 = Color3.fromRGB(212, 175, 55)
            v380.CanvasSize = UDim2.new(0, 0, 0, 0)
            v380.AutomaticCanvasSize = Enum.AutomaticSize.Y
            v380.ZIndex = 12
            v380.Parent = v341
            local v392 = Instance.new("UIGridLayout")
            v392.CellSize = UDim2.new(0, 96, 0, 104)
            v392.SortOrder = Enum.SortOrder.LayoutOrder
            v392.Parent = v380
            local v397 = Instance.new("Frame")
            v397.Size = UDim2.new(0.62, -5, 1, 0)
            v397.Position = UDim2.new(0.38, 5, 0, 0)
            v397.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
            v397.BorderSizePixel = 0
            v397.ZIndex = 11
            v397.Parent = v335
            Instance.new("UICorner", v397).CornerRadius = UDim.new(0, 8)
            local v405 = Instance.new("TextLabel")
            v405.Size = UDim2.new(1, -20, 0, 28)
            v405.Position = UDim2.new(0, 14, 0, 6)
            v405.BackgroundTransparency = 1
            v405.Text = "Select a weapon"
            v405.TextColor3 = Color3.fromRGB(246, 240, 226)
            v405.TextSize = 13
            v405.Font = Enum.Font.GothamBold
            v405.TextXAlignment = Enum.TextXAlignment.Left
            v405.ZIndex = 12
            v405.Parent = v397
            local v416 = Instance.new("Frame")
            v416.Size = UDim2.new(1, -28, 0, 26)
            v416.Position = UDim2.new(0, 14, 0, 36)
            v416.BackgroundTransparency = 1
            v416.ZIndex = 12
            v416.Parent = v397
            local v422 = Instance.new("UIListLayout")
            v422.FillDirection = Enum.FillDirection.Horizontal
            v422.SortOrder = Enum.SortOrder.LayoutOrder
            v422.Padding = UDim.new(0, 4)
            v422.Parent = v416
            local v428 = Instance.new("TextBox")
            v428.Size = UDim2.new(1, -28, 0, 26)
            v428.Position = UDim2.new(0, 14, 0, 68)
            v428.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            v428.BorderSizePixel = 0
            v428.PlaceholderText = "Search cosmetics..."
            v428.PlaceholderColor3 = Color3.fromRGB(158, 148, 126)
            v428.Text = ""
            v428.TextColor3 = Color3.fromRGB(238, 232, 218)
            v428.TextSize = 12
            v428.Font = Enum.Font.Gotham
            v428.ClearTextOnFocus = false
            v428.TextXAlignment = Enum.TextXAlignment.Left
            v428.ZIndex = 12
            v428.Parent = v397
            Instance.new("UICorner", v428).CornerRadius = UDim.new(0, 5)
            local v444 = Instance.new("UIPadding", v428)
            v444.PaddingLeft = UDim.new(0, 8)
            local v446 = Instance.new("ScrollingFrame")
            v446.Size = UDim2.new(1, -28, 1, -112)
            v446.Position = UDim2.new(0, 14, 0, 100)
            v446.BackgroundTransparency = 1
            v446.BorderSizePixel = 0
            v446.ScrollBarThickness = 4
            v446.ScrollBarImageColor3 = Color3.fromRGB(212, 175, 55)
            v446.CanvasSize = UDim2.new(0, 0, 0, 0)
            v446.AutomaticCanvasSize = Enum.AutomaticSize.Y
            v446.ZIndex = 12
            v446.Parent = v397
            local v457 = Instance.new("UIGridLayout")
            v457.CellSize = UDim2.new(0, 84, 0, 96)
            v457.SortOrder = Enum.SortOrder.LayoutOrder
            v457.Parent = v446
            local v461 = Instance.new("Frame")
            v461.Size = UDim2.new(0, 120, 1, 0)
            v461.BackgroundTransparency = 1
            v461.LayoutOrder = 100
            v461.Visible = false
            v461.ZIndex = 13
            v461.Parent = v416
            local v468 = Instance.new("TextButton")
            v468.Size = UDim2.new(0, 16, 0, 16)
            v468.Position = UDim2.new(0, 0, 0.5, -8)
            v468.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            v468.BorderSizePixel = 0
            v468.Text = ""
            v468.AutoButtonColor = false
            v468.ZIndex = 14
            v468.Parent = v461
            Instance.new("UICorner", v468).CornerRadius = UDim.new(0, 3)
            local v478 = Instance.new("UIStroke", v468)
            v478.Color = Color3.fromRGB(84, 70, 34)
            v478.Thickness = 1
            local v481 = Instance.new("TextLabel")
            v481.Size = UDim2.new(1, 0, 1, 0)
            v481.BackgroundTransparency = 1
            v481.Text = "\226\156\147"
            v481.TextColor3 = Color3.fromRGB(24, 20, 10)
            v481.TextSize = 12
            v481.Font = Enum.Font.GothamBold
            v481.Visible = false
            v481.ZIndex = 15
            v481.Parent = v468
            local v491 = Instance.new("TextLabel")
            v491.Size = UDim2.new(1, -22, 1, 0)
            v491.Position = UDim2.new(0, 22, 0, 0)
            v491.BackgroundTransparency = 1
            v491.Text = "Invert Wrap"
            v491.TextColor3 = Color3.fromRGB(232, 226, 212)
            v491.TextSize = 11
            v491.Font = Enum.Font.GothamMedium
            v491.TextXAlignment = Enum.TextXAlignment.Left
            v491.ZIndex = 14
            v491.Parent = v461
            local v503
            local function v504()
                v461.Visible = v333 == "Wrap" or v333 == "Wrapping"
            end
            local v509ref
            local function v505(v595)
                v334 = v595
                v481.Visible = v595
                v468.BackgroundColor3 = v595 and v56 or Color3.fromRGB(27, 27, 31)
                v478.Color = v595 and v56 or Color3.fromRGB(84, 70, 34)
                v491.TextColor3 = v595 and v56 or Color3.fromRGB(232, 226, 212)
                if v50(v333) and v332 and v45[v332] and v45[v332][v333] then
                    local v860 = v45[v332][v333]
                    v175(v332, v333, v860.Name, v595)
                    if v509ref then
                        v509ref()
                    end
                end
            end
            v468.MouseButton1Click:Connect(function()
                v505(not v334)
            end)
            v491.InputBegan:Connect(function(v600)
                if v600.UserInputType == Enum.UserInputType.MouseButton1 then
                    v505(not v334)
                end
            end)
            local v506 = {}
            function v503()
                for v1048, v1049 in ipairs(v506) do
                    if v1049.name == v333 then
                        v1049.btn.BackgroundColor3 = v56
                        v1049.btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                    else
                        v1049.btn.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
                        v1049.btn.TextColor3 = Color3.fromRGB(224, 214, 188)
                    end
                end
                v504()
            end
            local function v507()
                local v604
                local v605
                if not v332 then
                    return ""
                end
                v604, v605 = pcall(function()
                    return v41.ViewModels and v41.ViewModels[v332] and v41.ViewModels[v332].Image
                end)
                if v604 and type(v605) == "string" then
                    return v605
                end
                return ""
            end
            local function v508(v606, v607, v608)
                if not v606 or type(v606) ~= "table" then
                    return false
                end
                if v606.Type ~= v333 then
                    return false
                end
                if not v608 then
                    return false
                end
                if v333 == "Skin" then
                    return v606.ItemName == v608
                end
                return true
            end
            local function v509()
                for v655, v656 in ipairs(v446:GetChildren()) do
                    if v656:IsA("TextButton") or v656:IsA("Frame") then
                        v656:Destroy()
                    end
                end
                local v611 = v332
                if not v611 then
                    return
                end
                local v612 = (v428.Text or ""):lower()
                local v613 = {}
                for v657, v658 in pairs(v38.Cosmetics) do
                    if v508(v658, v657, v611) then
                        if v612 == "" or v657:lower():find(v612, 1, true) then
                            v613[#v613 + 1] = v657
                        end
                    end
                end
                table.sort(v613)
                for v659, v660 in ipairs(v613) do
                    local v662
                    local v663
                    local v664
                    local v665
                    local v666
                    local v667
                    local v668
                    local v669
                    v662 = v38.Cosmetics[v660]
                    v663 = Instance.new("TextButton")
                    v663.Size = UDim2.new(0, 84, 0, 96)
                    v663.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
                    v663.BorderSizePixel = 0
                    v663.Text = ""
                    v663.AutoButtonColor = false
                    v663.LayoutOrder = v659
                    v663.ZIndex = 13
                    v663.Parent = v446
                    Instance.new("UICorner", v663).CornerRadius = UDim.new(0, 5)
                    v664 = Instance.new("UIStroke")
                    v664.Color = v173[v662.Rarity] or Color3.fromRGB(84, 70, 34)
                    v664.Thickness = 1
                    v664.Transparency = 0.4
                    v664.Parent = v663
                    v665 = v662.Image
                    if not v665 or v665 == "" then
                        v665 = v507()
                    end
                    v666 = Instance.new("ImageLabel")
                    v666.Size = UDim2.new(1, -8, 0, 60)
                    v666.Position = UDim2.new(0, 4, 0, 4)
                    v666.BackgroundTransparency = 1
                    v666.Image = v665
                    v666.ScaleType = Enum.ScaleType.Fit
                    v666.ZIndex = 14
                    v666.Parent = v663
                    v667 = Instance.new("TextLabel")
                    v667.Size = UDim2.new(0, 16, 0, 16)
                    v667.Position = UDim2.new(1, -20, 0, 4)
                    v667.BackgroundTransparency = 1
                    v667.Text = ""
                    v667.TextColor3 = Color3.fromRGB(255, 255, 255)
                    v667.TextSize = 12
                    v667.Font = Enum.Font.GothamBold
                    v667.ZIndex = 15
                    v667.Parent = v663
                    v668 = v45[v611] and v45[v611][v333]
                    if v668 and v668.Name == v660 then
                        if v50(v333) and v668.Inverted then
                            v667.Text = "\226\135\132"
                            v667.TextColor3 = Color3.fromRGB(255, 200, 80)
                        else
                            v667.Text = "\226\156\147"
                            v667.TextColor3 = Color3.fromRGB(235, 200, 105)
                        end
                    end
                    v669 = Instance.new("TextLabel")
                    v669.Size = UDim2.new(1, -8, 0, 26)
                    v669.Position = UDim2.new(0, 4, 1, -30)
                    v669.BackgroundTransparency = 1
                    v669.Text = v660
                    v669.TextColor3 = Color3.fromRGB(232, 226, 212)
                    v669.TextSize = 10
                    v669.Font = Enum.Font.Gotham
                    v669.TextWrapped = true
                    v669.TextXAlignment = Enum.TextXAlignment.Center
                    v669.TextYAlignment = Enum.TextYAlignment.Center
                    v669.ZIndex = 14
                    v669.Parent = v663
                    v663.MouseEnter:Connect(function()
                        v663.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
                        v664.Transparency = 0
                    end)
                    v663.MouseLeave:Connect(function()
                        v663.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
                        v664.Transparency = 0.4
                    end)
                    v663.MouseButton1Click:Connect(function()
                        local v998
                        v998 = v50(v333) and v334
                        v174(v998 and "Applied (inverted)!" or "Applied!")
                        v175(v611, v333, v660, v998)
                        v509()
                    end)
                end
            end
            v509ref = v509
            _G.ZertzRefreshCosmetics = v509
            vConfigRefs.RefreshCosmetics = v509
            vConfigRefs.RefreshCategories = v503
            local function v510()
                for v670, v671 in ipairs(v380:GetChildren()) do
                    if v671:IsA("TextButton") or v671:IsA("Frame") then
                        v671:Destroy()
                    end
                end
                local v614 = (v361.Text or ""):lower()
                local v615 = {}
                local v616 = {}
                local function v617(v672)
                    if type(v672) ~= "string" or v616[v672] then
                        return
                    end
                    if v672 == "MISSING_WEAPON" then
                        return
                    end
                    v616[v672] = true
                    if v614 == "" or v672:lower():find(v614, 1, true) then
                        v615[#v615 + 1] = v672
                    end
                end
                pcall(function()
                    if type(v41.ItemOrder) == "table" then
                        for v1145, v1146 in ipairs(v41.ItemOrder) do
                            v617(v1146)
                        end
                    end
                    if #v615 == 0 and type(v41.Items) == "table" then
                        for v1147 in pairs(v41.Items) do
                            v617(v1147)
                        end
                    end
                end)
                table.sort(v615)
                for v677, v678 in ipairs(v615) do
                    local v679 = ""
                    local v680, v681 = pcall(function()
                        return v41.ViewModels and v41.ViewModels[v678]
                    end)
                    if v680 and v681 and type(v681.Image) == "string" then
                        v679 = v681.Image
                    end
                    local v682 = Instance.new("TextButton")
                    v682.Size = UDim2.new(0, 96, 0, 104)
                    v682.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
                    v682.BorderSizePixel = 0
                    v682.Text = ""
                    v682.AutoButtonColor = false
                    v682.LayoutOrder = v677
                    v682.ZIndex = 13
                    v682.Parent = v380
                    Instance.new("UICorner", v682).CornerRadius = UDim.new(0, 5)
                    local v692 = Instance.new("ImageLabel")
                    v692.Size = UDim2.new(1, -8, 0, 64)
                    v692.Position = UDim2.new(0, 4, 0, 4)
                    v692.BackgroundTransparency = 1
                    v692.Image = v679
                    v692.ScaleType = Enum.ScaleType.Fit
                    v692.ZIndex = 14
                    v692.Parent = v682
                    local v701 = Instance.new("TextLabel")
                    v701.Size = UDim2.new(1, -8, 0, 30)
                    v701.Position = UDim2.new(0, 4, 1, -34)
                    v701.BackgroundTransparency = 1
                    v701.Text = v678
                    v701.TextColor3 = Color3.fromRGB(232, 226, 212)
                    v701.TextSize = 10
                    v701.Font = Enum.Font.Gotham
                    v701.TextWrapped = true
                    v701.TextXAlignment = Enum.TextXAlignment.Center
                    v701.TextYAlignment = Enum.TextYAlignment.Center
                    v701.ZIndex = 14
                    v701.Parent = v682
                    if v678 == v332 then
                        v682.BackgroundColor3 = Color3.fromRGB(58, 48, 22)
                        v701.TextColor3 = Color3.fromRGB(245, 200, 90)
                    end
                    v682.MouseEnter:Connect(function()
                        if v678 ~= v332 then
                            v682.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
                        end
                    end)
                    v682.MouseLeave:Connect(function()
                        if v678 ~= v332 then
                            v682.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
                        end
                    end)
                    v682.MouseButton1Click:Connect(function()
                        v332 = v678
                        v405.Text = v678
                        v510()
                        v509()
                    end)
                end
            end
            v510()
            for v618, v619 in ipairs({ "Skin", "Wrap", "Charm" }) do
                local v621
                v621 = Instance.new("TextButton")
                v621.Size = UDim2.new(0, 68, 1, 0)
                v621.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
                v621.BorderSizePixel = 0
                v621.Text = v619
                v621.TextColor3 = Color3.fromRGB(224, 214, 188)
                v621.TextSize = 11
                v621.Font = Enum.Font.GothamMedium
                v621.AutoButtonColor = false
                v621.ZIndex = 13
                v621.Parent = v416
                Instance.new("UICorner", v621).CornerRadius = UDim.new(0, 4)
                v621.MouseButton1Click:Connect(function()
                    v333 = v619
                    v503()
                    v509()
                end)
                v506[#v506 + 1 + 0] = { name = v619, btn = v621 }
            end
            v503()
            v361:GetPropertyChangedSignal("Text"):Connect(v510)
            v428:GetPropertyChangedSignal("Text"):Connect(v509)
        end
        do
            local v511 = v163["Settings"]
            local v512 = v169(v511, 1)
            local v513, v514 = v168(v512, "Keybind", 1)
            local v515 = Instance.new("TextButton")
            v515.Size = UDim2.new(1, 0, 0, 32)
            v515.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            v515.Text = v44.ToggleKey
            v515.TextColor3 = v56
            v515.TextSize = 14
            v515.Font = Enum.Font.GothamBold
            v515.AutoButtonColor = false
            v515.LayoutOrder = 1
            v515.ZIndex = 13
            v515.Parent = v514
            Instance.new("UICorner", v515).CornerRadius = UDim.new(0, 5)
            vConfigRefs.KeybindButton = v515
            v515.MouseButton1Click:Connect(function()
                local v623
                if v46 then
                    return
                end
                v46 = true
                v515.Text = "Press key..."
                v623 = nil
                v623 = v68.InputBegan:Connect(function(v956, v957)
                    if v956.UserInputType == Enum.UserInputType.Keyboard then
                        v44.ToggleKey = v956.KeyCode.Name
                        v57 = v956.KeyCode
                        v515.Text = v956.KeyCode.Name
                        v46 = false
                        v53()
                        v623:Disconnect()
                    end
                end)
            end)
            local v513, v529 = v168(v512, "Accent Color", 2)
            local v530 = Instance.new("TextBox")
            v530.Size = UDim2.new(1, 0, 0, 32)
            v530.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            v530.BorderSizePixel = 0
            v530.PlaceholderText = "RGB or Hex"
            v530.Text = "212, 175, 55"
            v530.TextColor3 = Color3.fromRGB(238, 232, 218)
            v530.TextSize = 12
            v530.Font = Enum.Font.Gotham
            v530.ClearTextOnFocus = false
            v530.LayoutOrder = 1
            v530.ZIndex = 13
            v530.Parent = v529
            Instance.new("UICorner", v530).CornerRadius = UDim.new(0, 5)
            local v545 = Instance.new("UIPadding", v530)
            v545.PaddingLeft = UDim.new(0, 8)
            vConfigRefs.AccentBox = v530
            v171(v529, "Apply", function()
                local v625
                local v626
                local v627
                local v628
                v625 = v530.Text
                v626, v627, v628 = v625:match("(%d+)%s*,%s*(%d+)%s*,%s*(%d+)")
                if v626 and v627 and v628 then
                    v56 = Color3.fromRGB(tonumber(v626), tonumber(v627), tonumber(v628))
                    v44.Accent = { tonumber(v626), tonumber(v627), tonumber(v628) }
                    v53()
                    return
                end
                if v625:sub(1, 1) == "#" and #v625 >= 7 then
                    local v1002 = v625:gsub("#", "")
                    local v1003 = tonumber(v1002, 16)
                    if v1003 then
                        local v1080
                        v1080 = Color3.fromRGB(bit32.rshift(bit32.band(v1003, 16711680), 16), bit32.rshift(bit32.band(v1003, 65280), 8), bit32.band(v1003, 255))
                        v56 = v1080
                        v44.Accent = {
                            math.floor(v1080.R * 255),
                            math.floor(v1080.G * 255),
                            math.floor(v1080.B * 255)
                        }
                        v53()
                    end
                end
            end, 2)
            local v547 = v169(v511, 2)
            local v513, v548 = v168(v547, "Mobile", 1)
            local v549 = nil
            local v550 = v44.MobileButton
            v172(v548, "Mobile Menu Button", v550, function(v629)
                v44.MobileButton = v629
                if v549 then
                    v549.Visible = v629
                end
                v53()
            end, 1)
            local v513, v551 = v168(v547, "Danger Zone", 2)
            v170(v551, "Clear Saved Config", function()
                v45 = {}
                if v44.ShareSkins then
                    vSyncUnshare()
                end
                v44.Skins = false
                v44.Wraps = false
                v44.Charms = false
                v44.IndividualUnlocks = { Skin = {}, Wrap = {}, Charm = {} }
                pcall(function()
                    if delfile and isfile and isfile(v43) then
                        delfile(v43)
                    elseif writefile then
                        writefile(v43, "{}")
                    end
                end)
                pcall(function()
                    v39.CurrentData:Replicate("CosmeticInventory")
                    v39.CurrentData:Replicate("WeaponInventory")
                end)
                v174("Config cleared!")
            end, 1)
            local vSyncRow = v169(v511, 3)
            local vSyncCard, vSyncCardIn = v168(vSyncRow, "Skin Sync (ZERTZ users)", 1)
            v172(vSyncCardIn, "Share My Skins", v44.ShareSkins, function(v630)
                v44.ShareSkins = v630
                v53()
                if v630 then
                    if not vSyncSupported() then
                        v44.ShareSkins = false
                        if vConfigRefs.ToggleSetters and vConfigRefs.ToggleSetters["Share My Skins"] then
                            vConfigRefs.ToggleSetters["Share My Skins"](false)
                        end
                        v53()
                        v174("This executor does not support HTTP requests.")
                        return
                    end
                    vSyncLastSent = nil
                    task.spawn(function()
                        pcall(vSyncPublish, true)
                    end)
                else
                    task.spawn(function()
                        pcall(vSyncUnshare)
                    end)
                end
            end, 1)
            v172(vSyncCardIn, "See Other Users' Skins", v44.SeeOtherSkins, function(v631)
                v44.SeeOtherSkins = v631
                v53()
                if v631 then
                    if not vSyncSupported() then
                        v44.SeeOtherSkins = false
                        if vConfigRefs.ToggleSetters and vConfigRefs.ToggleSetters["See Other Users' Skins"] then
                            vConfigRefs.ToggleSetters["See Other Users' Skins"](false)
                        end
                        v53()
                        v174("This executor does not support HTTP requests.")
                        return
                    end
                    task.spawn(function()
                        pcall(vSyncFetch)
                    end)
                else
                    local vSharedPlayers = vRemoteSkins
                    vRemoteSkins = {}
                    vSyncSignatures = {}
                    vSyncEquipped = {}
                    for vUserId in pairs(vSharedPlayers) do
                        local vPlayer = game.Players:GetPlayerByUserId(tonumber(vUserId))
                        if vPlayer then
                            task.spawn(function()
                                pcall(vSyncRebuildPeer, vPlayer, true)
                            end)
                        end
                    end
                end
            end, 2)
            local function v552()
                if v47 then
                    return
                end
                v47 = true
                pcall(vSyncUnshare)
                local vSharedPlayers = vRemoteSkins
                vRemoteSkins = {}
                vSyncSignatures = {}
                vSyncEquipped = {}
                for vUserId in pairs(vSharedPlayers) do
                    local vPlayer = game.Players:GetPlayerByUserId(tonumber(vUserId))
                    if vPlayer then
                        pcall(vSyncRebuildPeer, vPlayer, true)
                    end
                end
                _G.ZertzSyncDebug = nil
                for v717, v718 in ipairs(v48) do
                    pcall(v718)
                end
                v48 = {}
                _G.ZertzSkinChangerUnload = nil
                pcall(function()
                    if v70 then
                        v70:Destroy()
                    end
                end)
                pcall(function()
                    if v39.CurrentData and v39.CurrentData.Replicate then
                        v39.CurrentData:Replicate("CosmeticInventory")
                        v39.CurrentData:Replicate("WeaponInventory")
                    end
                end)
            end
            _G.ZertzSkinChangerUnload = v552
            v170(v551, "Unload Script", v552, 2)
            local v553 = Instance.new("TextButton")
            v553.Size = UDim2.new(0, 70, 0, 32)
            v553.Position = UDim2.new(0, 16, 0, 100)
            v553.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
            v553.Text = "MENU"
            v553.TextColor3 = v56
            v553.TextSize = 12
            v553.Font = Enum.Font.GothamBold
            v553.AutoButtonColor = false
            v553.Active = true
            v553.Draggable = true
            v553.Visible = v44.MobileButton
            v553.ZIndex = 20
            v553.Parent = v70
            Instance.new("UICorner", v553).CornerRadius = UDim.new(0, 6)
            v549 = v553
            vConfigRefs.MobileButton = v553
            v553.MouseButton1Click:Connect(function()
                v83.Visible = not v83.Visible
                v76.Visible = v83.Visible
            end)
        end
        do
            local vCfgTab = v163["Configs"]
            local vCfgFile = "zertz_skinchanger_configs.json"
            local vCfgStore = {}
            local vCfgRefreshList
            local vCfgSelected = nil
            local vCfgNameBox

            local vCfgB64Chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
            local vCfgB64Lookup = {}
            for vCfgB64Index = 1, #vCfgB64Chars do
                vCfgB64Lookup[vCfgB64Chars:sub(vCfgB64Index, vCfgB64Index)] = vCfgB64Index - 1
            end

            local function vCfgBase64Encode(vCfgInput)
                local vCfgOut = {}
                for vCfgI = 1, #vCfgInput, 3 do
                    local vCfgA = vCfgInput:byte(vCfgI) or 0
                    local vCfgB = vCfgInput:byte(vCfgI + 1) or 0
                    local vCfgC = vCfgInput:byte(vCfgI + 2) or 0
                    local vCfgN = vCfgA * 65536 + vCfgB * 256 + vCfgC
                    local vCfgC1 = math.floor(vCfgN / 262144) % 64
                    local vCfgC2 = math.floor(vCfgN / 4096) % 64
                    local vCfgC3 = math.floor(vCfgN / 64) % 64
                    local vCfgC4 = vCfgN % 64
                    local vCfgChunk = vCfgB64Chars:sub(vCfgC1 + 1, vCfgC1 + 1) .. vCfgB64Chars:sub(vCfgC2 + 1, vCfgC2 + 1)
                    if vCfgI + 1 <= #vCfgInput then
                        vCfgChunk = vCfgChunk .. vCfgB64Chars:sub(vCfgC3 + 1, vCfgC3 + 1)
                    else
                        vCfgChunk = vCfgChunk .. "="
                    end
                    if vCfgI + 2 <= #vCfgInput then
                        vCfgChunk = vCfgChunk .. vCfgB64Chars:sub(vCfgC4 + 1, vCfgC4 + 1)
                    else
                        vCfgChunk = vCfgChunk .. "="
                    end
                    vCfgOut[#vCfgOut + 1] = vCfgChunk
                end
                return table.concat(vCfgOut)
            end

            local function vCfgBase64Decode(vCfgInput)
                vCfgInput = (vCfgInput or ""):gsub("%s+", "")
                local vCfgOut = {}
                for vCfgI = 1, #vCfgInput, 4 do
                    local vCfgS1 = vCfgInput:sub(vCfgI, vCfgI)
                    local vCfgS2 = vCfgInput:sub(vCfgI + 1, vCfgI + 1)
                    local vCfgS3 = vCfgInput:sub(vCfgI + 2, vCfgI + 2)
                    local vCfgS4 = vCfgInput:sub(vCfgI + 3, vCfgI + 3)
                    local vCfgC1 = vCfgB64Lookup[vCfgS1]
                    local vCfgC2 = vCfgB64Lookup[vCfgS2]
                    if vCfgC1 and vCfgC2 then
                        local vCfgC3 = vCfgB64Lookup[vCfgS3]
                        local vCfgC4 = vCfgB64Lookup[vCfgS4]
                        local vCfgN = vCfgC1 * 262144 + vCfgC2 * 4096 + (vCfgC3 or 0) * 64 + (vCfgC4 or 0)
                        vCfgOut[#vCfgOut + 1] = string.char(math.floor(vCfgN / 65536) % 256)
                        if vCfgC3 then
                            vCfgOut[#vCfgOut + 1] = string.char(math.floor(vCfgN / 256) % 256)
                        end
                        if vCfgC4 then
                            vCfgOut[#vCfgOut + 1] = string.char(vCfgN % 256)
                        end
                    end
                end
                return table.concat(vCfgOut)
            end

            local function vCfgTrim(vCfgText)
                vCfgText = tostring(vCfgText or "")
                return (vCfgText:gsub("^%s+", ""):gsub("%s+$", ""))
            end

            local function vCfgCleanName(vCfgName)
                vCfgName = vCfgTrim(vCfgName):gsub("[%c]", "")
                if vCfgName == "" then
                    vCfgName = "Config"
                end
                if #vCfgName > 32 then
                    vCfgName = vCfgName:sub(1, 32)
                end
                return vCfgName
            end

            local function vCfgUniqueName(vCfgBase)
                vCfgBase = vCfgCleanName(vCfgBase)
                if not vCfgStore[vCfgBase] then
                    return vCfgBase
                end
                local vCfgN = 2
                while vCfgStore[vCfgBase .. " (" .. vCfgN .. ")"] do
                    vCfgN = vCfgN + 1
                end
                return vCfgBase .. " (" .. vCfgN .. ")"
            end

            local function vCfgEncode(vCfgName, vCfgData)
                local vCfgOk, vCfgJson = pcall(function()
                    return v37:JSONEncode({
                        Format = "ZERTZ_CONFIG",
                        Version = 1,
                        Name = vCfgName,
                        Data = vCfgData
                    })
                end)
                if not vCfgOk or type(vCfgJson) ~= "string" then
                    return nil
                end
                return "ZERTZ1:" .. vCfgBase64Encode(vCfgJson)
            end

            local function vCfgDecode(vCfgCode)
                local vCfgText = vCfgTrim(vCfgCode)
                if vCfgText == "" then
                    return nil, "empty code"
                end
                if vCfgText:sub(1, 7) == "ZERTZ1:" then
                    vCfgText = vCfgText:sub(8)
                end
                local vCfgJson
                if vCfgText:sub(1, 1) == "{" then
                    vCfgJson = vCfgText
                else
                    vCfgJson = vCfgBase64Decode(vCfgText)
                end
                local vCfgOk, vCfgData = pcall(function()
                    return v37:JSONDecode(vCfgJson)
                end)
                if not vCfgOk or type(vCfgData) ~= "table" then
                    return nil, "invalid code"
                end
                if type(vCfgData.Data) == "table" then
                    return vCfgData
                end
                if vCfgData.Skins ~= nil or vCfgData.Equipped ~= nil then
                    return {
                        Format = "ZERTZ_CONFIG",
                        Version = 1,
                        Name = "Imported Config",
                        Data = vCfgData
                    }
                end
                return nil, "missing config data"
            end

            local function vCfgDeepCopy(vCfgValue)
                if type(vCfgValue) ~= "table" then
                    return vCfgValue
                end
                local vCfgCopy = {}
                for vCfgKey, vCfgVal in pairs(vCfgValue) do
                    vCfgCopy[vCfgKey] = vCfgDeepCopy(vCfgVal)
                end
                return vCfgCopy
            end

            local function vCfgReadStore()
                if not readfile or not isfile then
                    return
                end
                pcall(function()
                    if not isfile(vCfgFile) then
                        return
                    end
                    local vCfgRaw = readfile(vCfgFile)
                    if not vCfgRaw or vCfgRaw == "" then
                        return
                    end
                    local vCfgData = v37:JSONDecode(vCfgRaw)
                    if type(vCfgData) == "table" then
                        vCfgStore = vCfgData
                    end
                end)
            end

            local function vCfgWriteStore()
                if not writefile then
                    return false
                end
                return pcall(function()
                    writefile(vCfgFile, v37:JSONEncode(vCfgStore))
                end)
            end

            local function vCfgSnapshot()
                return {
                    Skins = v44.Skins,
                    Wraps = v44.Wraps,
                    Charms = v44.Charms,
                    MobileButton = v44.MobileButton,
                    IndividualUnlocks = vCfgDeepCopy(v44.IndividualUnlocks),
                    ToggleKey = v44.ToggleKey,
                    Accent = vCfgDeepCopy(v44.Accent),
                    Equipped = v52()
                }
            end

            local function vCfgReplicate()
                pcall(function()
                    if v39.CurrentData and v39.CurrentData.Replicate then
                        v39.CurrentData:Replicate("CosmeticInventory")
                        v39.CurrentData:Replicate("WeaponInventory")
                    end
                end)
            end

            local function vCfgRefreshHeld()
                task.spawn(function()
                    pcall(function()
                        local vCfgController = require(v21.PlayerScripts.Controllers.FighterController)
                        if vCfgController.LocalFighter and vCfgController.LocalFighter.EquippedItem then
                            local vCfgItem = vCfgController.LocalFighter.EquippedItem
                            local vCfgIndex = vCfgItem.Data and vCfgItem.Data.ItemIndex
                            if vCfgIndex then
                                vCfgController.LocalFighter:EquipItem(vCfgIndex % 3 + 1)
                                task.wait(0.1)
                                vCfgController.LocalFighter:EquipItem(vCfgIndex)
                            end
                        end
                    end)
                end)
            end

            local function vCfgApply(vCfgData)
                if type(vCfgData) ~= "table" then
                    return false
                end
                v44.Skins = vCfgData.Skins == true
                v44.Wraps = vCfgData.Wraps == true
                v44.Charms = vCfgData.Charms == true
                v44.MobileButton = vCfgData.MobileButton ~= false
                if type(vCfgData.IndividualUnlocks) == "table" then
                    v44.IndividualUnlocks = { Skin = {}, Wrap = {}, Charm = {} }
                    for vCfgCat, vCfgList in pairs(vCfgData.IndividualUnlocks) do
                        if type(vCfgList) == "table" and v44.IndividualUnlocks[vCfgCat] then
                            for vCfgName, vCfgOn in pairs(vCfgList) do
                                v44.IndividualUnlocks[vCfgCat][vCfgName] = vCfgOn == true
                            end
                        end
                    end
                end
                if type(vCfgData.ToggleKey) == "string" then
                    v44.ToggleKey = vCfgData.ToggleKey
                end
                if type(vCfgData.Accent) == "table" and #vCfgData.Accent >= 3 then
                    local vCfgR = math.max(0, math.min(255, math.floor(tonumber(vCfgData.Accent[1]) or 212)))
                    local vCfgG = math.max(0, math.min(255, math.floor(tonumber(vCfgData.Accent[2]) or 175)))
                    local vCfgB = math.max(0, math.min(255, math.floor(tonumber(vCfgData.Accent[3]) or 55)))
                    v44.Accent = { vCfgR, vCfgG, vCfgB }
                end
                v45 = {}
                if type(vCfgData.Equipped) == "table" then
                    for vCfgWeapon, vCfgItems in pairs(vCfgData.Equipped) do
                        if type(vCfgItems) == "table" then
                            v45[vCfgWeapon] = {}
                            for vCfgSlot, vCfgItem in pairs(vCfgItems) do
                                local vCfgBase = type(vCfgItem) == "table" and vCfgItem.Name and v38.Cosmetics[vCfgItem.Name]
                                if vCfgBase then
                                    local vCfgCopy = {}
                                    for vCfgK, vCfgV in pairs(vCfgBase) do
                                        vCfgCopy[vCfgK] = vCfgV
                                    end
                                    vCfgCopy.Name = vCfgItem.Name
                                    vCfgCopy.Type = vCfgItem.Type or vCfgSlot
                                    vCfgCopy.Seed = vCfgItem.Seed or math.random(1, 1000000)
                                    if v50(vCfgCopy.Type) or v50(vCfgSlot) then
                                        vCfgCopy.Inverted = vCfgItem.Inverted or false
                                    else
                                        vCfgCopy.Inverted = nil
                                    end
                                    vCfgCopy.OnlyUseFavorites = vCfgItem.OnlyUseFavorites or false
                                    v45[vCfgWeapon][vCfgSlot] = vCfgCopy
                                end
                            end
                            if not next(v45[vCfgWeapon]) then
                                v45[vCfgWeapon] = nil
                            end
                        end
                    end
                end
                v56 = Color3.fromRGB(v44.Accent[1], v44.Accent[2], v44.Accent[3])
                v57 = v51(v44.ToggleKey)
                if vConfigRefs.KeybindButton then
                    vConfigRefs.KeybindButton.Text = v44.ToggleKey
                    vConfigRefs.KeybindButton.TextColor3 = v56
                end
                if vConfigRefs.AccentBox then
                    vConfigRefs.AccentBox.Text = v44.Accent[1] .. ", " .. v44.Accent[2] .. ", " .. v44.Accent[3]
                end
                if vConfigRefs.MobileButton then
                    vConfigRefs.MobileButton.Visible = v44.MobileButton
                end
                if vConfigRefs.ConfigSaveButton then
                    vConfigRefs.ConfigSaveButton.BackgroundColor3 = v56
                end
                if vConfigRefs.PrimaryButtons then
                    for _, vCfgBtn in ipairs(vConfigRefs.PrimaryButtons) do
                        vCfgBtn.BackgroundColor3 = v56
                    end
                end
                if vConfigRefs.ToggleSetters and vConfigRefs.ToggleSetters["Mobile Menu Button"] then
                    vConfigRefs.ToggleSetters["Mobile Menu Button"](v44.MobileButton)
                end
                for _, vCfgTabData in ipairs(v164) do
                    vCfgTabData.btn.TextColor3 = vCfgTabData.data.active and v56 or Color3.fromRGB(196, 188, 168)
                    vCfgTabData.underline.BackgroundColor3 = v56
                end
                if vConfigRefs.RefreshUnlocker then
                    pcall(vConfigRefs.RefreshUnlocker)
                end
                if vConfigRefs.RefreshCategories then
                    pcall(vConfigRefs.RefreshCategories)
                end
                if vConfigRefs.RefreshCosmetics then
                    pcall(vConfigRefs.RefreshCosmetics)
                end
                vCfgReplicate()
                vCfgRefreshHeld()
                v53()
                if v44.ShareSkins then
                    task.spawn(function()
                        pcall(vSyncPublish, true)
                    end)
                end
                return true
            end

            local function vCfgSetClipboard(vCfgText)
                local vCfgCopied = false
                pcall(function()
                    if setclipboard then
                        setclipboard(vCfgText)
                        vCfgCopied = true
                    elseif toclipboard then
                        toclipboard(vCfgText)
                        vCfgCopied = true
                    elseif set_clipboard then
                        set_clipboard(vCfgText)
                        vCfgCopied = true
                    end
                end)
                return vCfgCopied
            end

            local function vCfgModal(vCfgModalTitle, vCfgModalSub)
                local vCfgOverlay = Instance.new("TextButton")
                vCfgOverlay.Size = UDim2.new(1, 0, 1, 0)
                vCfgOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                vCfgOverlay.BackgroundTransparency = 0.5
                vCfgOverlay.BorderSizePixel = 0
                vCfgOverlay.Text = ""
                vCfgOverlay.AutoButtonColor = false
                vCfgOverlay.ZIndex = 5000
                vCfgOverlay.Parent = v70
                vCfgOverlay.MouseButton1Click:Connect(function()
                    vCfgOverlay:Destroy()
                end)

                local vCfgPanel = Instance.new("TextButton")
                vCfgPanel.Size = UDim2.new(1, -40, 0, 0)
                vCfgPanel.AutomaticSize = Enum.AutomaticSize.Y
                vCfgPanel.AnchorPoint = Vector2.new(0.5, 0.5)
                vCfgPanel.Position = UDim2.new(0.5, 0, 0.5, 0)
                vCfgPanel.BackgroundColor3 = Color3.fromRGB(13, 13, 15)
                vCfgPanel.BorderSizePixel = 0
                vCfgPanel.Text = ""
                vCfgPanel.AutoButtonColor = false
                vCfgPanel.ZIndex = 5001
                vCfgPanel.Parent = vCfgOverlay
                Instance.new("UICorner", vCfgPanel).CornerRadius = UDim.new(0, 10)
                local vCfgPanelSize = Instance.new("UISizeConstraint")
                vCfgPanelSize.MinSize = Vector2.new(260, 0)
                vCfgPanelSize.MaxSize = Vector2.new(420, 2000)
                vCfgPanelSize.Parent = vCfgPanel
                local vCfgPanelStroke = Instance.new("UIStroke")
                vCfgPanelStroke.Color = Color3.fromRGB(120, 98, 44)
                vCfgPanelStroke.Thickness = 1
                vCfgPanelStroke.Transparency = 0.25
                vCfgPanelStroke.Parent = vCfgPanel
                local vCfgPanelPad = Instance.new("UIPadding")
                vCfgPanelPad.PaddingLeft = UDim.new(0, 18)
                vCfgPanelPad.PaddingRight = UDim.new(0, 18)
                vCfgPanelPad.PaddingTop = UDim.new(0, 14)
                vCfgPanelPad.PaddingBottom = UDim.new(0, 14)
                vCfgPanelPad.Parent = vCfgPanel
                local vCfgPanelList = Instance.new("UIListLayout")
                vCfgPanelList.SortOrder = Enum.SortOrder.LayoutOrder
                vCfgPanelList.Padding = UDim.new(0, 8)
                vCfgPanelList.Parent = vCfgPanel

                local vCfgTitleLabel = Instance.new("TextLabel")
                vCfgTitleLabel.Size = UDim2.new(1, 0, 0, 24)
                vCfgTitleLabel.BackgroundTransparency = 1
                vCfgTitleLabel.Text = vCfgModalTitle
                vCfgTitleLabel.TextColor3 = Color3.fromRGB(246, 240, 226)
                vCfgTitleLabel.TextSize = 16
                vCfgTitleLabel.Font = Enum.Font.GothamBold
                vCfgTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
                vCfgTitleLabel.LayoutOrder = 1
                vCfgTitleLabel.ZIndex = 5002
                vCfgTitleLabel.Parent = vCfgPanel

                local vCfgSubLabel = Instance.new("TextLabel")
                vCfgSubLabel.Size = UDim2.new(1, 0, 0, 0)
                vCfgSubLabel.AutomaticSize = Enum.AutomaticSize.Y
                vCfgSubLabel.BackgroundTransparency = 1
                vCfgSubLabel.Text = vCfgModalSub or ""
                vCfgSubLabel.TextWrapped = true
                vCfgSubLabel.TextColor3 = Color3.fromRGB(224, 214, 188)
                vCfgSubLabel.TextSize = 12
                vCfgSubLabel.Font = Enum.Font.Gotham
                vCfgSubLabel.TextXAlignment = Enum.TextXAlignment.Left
                vCfgSubLabel.TextYAlignment = Enum.TextYAlignment.Top
                vCfgSubLabel.LayoutOrder = 2
                vCfgSubLabel.ZIndex = 5002
                vCfgSubLabel.Parent = vCfgPanel

                local vCfgContent = Instance.new("Frame")
                vCfgContent.Size = UDim2.new(1, 0, 0, 0)
                vCfgContent.AutomaticSize = Enum.AutomaticSize.Y
                vCfgContent.BackgroundTransparency = 1
                vCfgContent.LayoutOrder = 3
                vCfgContent.ZIndex = 5002
                vCfgContent.Parent = vCfgPanel
                local vCfgContentList = Instance.new("UIListLayout")
                vCfgContentList.SortOrder = Enum.SortOrder.LayoutOrder
                vCfgContentList.Padding = UDim.new(0, 8)
                vCfgContentList.Parent = vCfgContent
                local vCfgContentPad = Instance.new("UIPadding")
                vCfgContentPad.PaddingTop = UDim.new(0, 2)
                vCfgContentPad.Parent = vCfgContent

                return vCfgOverlay, vCfgContent
            end

            local function vCfgModalButton(vCfgParent, vCfgLabel, vCfgPrimary, vCfgOrder, vCfgDanger)
                local vCfgButton = Instance.new("TextButton")
                vCfgButton.Size = UDim2.new(0.5, -5, 0, 32)
                if vCfgDanger then
                    vCfgButton.BackgroundColor3 = Color3.fromRGB(120, 42, 42)
                elseif vCfgPrimary then
                    vCfgButton.BackgroundColor3 = v56
                else
                    vCfgButton.BackgroundColor3 = Color3.fromRGB(32, 32, 37)
                end
                vCfgButton.Text = vCfgLabel
                vCfgButton.TextColor3 = vCfgPrimary and Color3.fromRGB(24, 20, 10) or Color3.fromRGB(238, 232, 218)
                vCfgButton.TextSize = 12
                vCfgButton.Font = Enum.Font.GothamBold
                vCfgButton.AutoButtonColor = false
                vCfgButton.LayoutOrder = vCfgOrder
                vCfgButton.ZIndex = 5003
                vCfgButton.Parent = vCfgParent
                Instance.new("UICorner", vCfgButton).CornerRadius = UDim.new(0, 5)
                return vCfgButton
            end

            local function vCfgOpenExport(vCfgName)
                local vCfgCode = vCfgEncode(vCfgName, vCfgStore[vCfgName])
                if not vCfgCode then
                    v174("Could not create an export code.")
                    return
                end
                local vCfgOverlay, vCfgContent = vCfgModal("Export Config", "\"" .. vCfgName .. "\" - copy this code and share it.")
                local vCfgCodeBox = Instance.new("TextBox")
                vCfgCodeBox.Size = UDim2.new(1, 0, 0, 150)
                vCfgCodeBox.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
                vCfgCodeBox.BorderSizePixel = 0
                vCfgCodeBox.Text = vCfgCode
                vCfgCodeBox.TextColor3 = Color3.fromRGB(224, 214, 188)
                vCfgCodeBox.TextSize = 10
                vCfgCodeBox.Font = Enum.Font.Code
                vCfgCodeBox.TextWrapped = true
                vCfgCodeBox.TextXAlignment = Enum.TextXAlignment.Left
                vCfgCodeBox.TextYAlignment = Enum.TextYAlignment.Top
                vCfgCodeBox.MultiLine = true
                vCfgCodeBox.ClearTextOnFocus = false
                vCfgCodeBox.LayoutOrder = 1
                vCfgCodeBox.ZIndex = 5003
                vCfgCodeBox.Parent = vCfgContent
                Instance.new("UICorner", vCfgCodeBox).CornerRadius = UDim.new(0, 5)
                local vCfgCodePad = Instance.new("UIPadding", vCfgCodeBox)
                vCfgCodePad.PaddingLeft = UDim.new(0, 8)
                vCfgCodePad.PaddingRight = UDim.new(0, 8)
                vCfgCodePad.PaddingTop = UDim.new(0, 6)
                vCfgCodePad.PaddingBottom = UDim.new(0, 6)

                local vCfgCodeHint = Instance.new("TextLabel")
                vCfgCodeHint.Size = UDim2.new(1, 0, 0, 0)
                vCfgCodeHint.AutomaticSize = Enum.AutomaticSize.Y
                vCfgCodeHint.BackgroundTransparency = 1
                vCfgCodeHint.Text = "The code starts with ZERTZ1:. Paste it into the Import box on any setup to add this config."
                vCfgCodeHint.TextWrapped = true
                vCfgCodeHint.TextColor3 = Color3.fromRGB(158, 148, 126)
                vCfgCodeHint.TextSize = 11
                vCfgCodeHint.Font = Enum.Font.Gotham
                vCfgCodeHint.TextXAlignment = Enum.TextXAlignment.Left
                vCfgCodeHint.TextYAlignment = Enum.TextYAlignment.Top
                vCfgCodeHint.LayoutOrder = 2
                vCfgCodeHint.ZIndex = 5003
                vCfgCodeHint.Parent = vCfgContent

                local vCfgModalRow = v169(vCfgContent, 3)
                local vCfgCopyBtn = vCfgModalButton(vCfgModalRow, "Copy Code", true, 1, false)
                local vCfgCloseBtn = vCfgModalButton(vCfgModalRow, "Close", false, 2, false)
                vCfgCopyBtn.MouseButton1Click:Connect(function()
                    if vCfgSetClipboard(vCfgCode) then
                        vCfgCopyBtn.Text = "Copied!"
                        v174("Config code copied.")
                    else
                        v174("Clipboard unavailable - select the code and copy it.")
                    end
                end)
                vCfgCloseBtn.MouseButton1Click:Connect(function()
                    vCfgOverlay:Destroy()
                end)
            end

            local function vCfgOpenRename(vCfgName)
                local vCfgOverlay, vCfgContent = vCfgModal("Rename Config", "Enter a new name for \"" .. vCfgName .. "\".")
                local vCfgRenameBox = Instance.new("TextBox")
                vCfgRenameBox.Size = UDim2.new(1, 0, 0, 32)
                vCfgRenameBox.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
                vCfgRenameBox.BorderSizePixel = 0
                vCfgRenameBox.Text = vCfgName
                vCfgRenameBox.TextColor3 = Color3.fromRGB(238, 232, 218)
                vCfgRenameBox.TextSize = 12
                vCfgRenameBox.Font = Enum.Font.Gotham
                vCfgRenameBox.ClearTextOnFocus = false
                vCfgRenameBox.TextXAlignment = Enum.TextXAlignment.Left
                vCfgRenameBox.LayoutOrder = 1
                vCfgRenameBox.ZIndex = 5003
                vCfgRenameBox.Parent = vCfgContent
                Instance.new("UICorner", vCfgRenameBox).CornerRadius = UDim.new(0, 5)
                local vCfgRenamePad = Instance.new("UIPadding", vCfgRenameBox)
                vCfgRenamePad.PaddingLeft = UDim.new(0, 8)

                local vCfgRenameRow = v169(vCfgContent, 2)
                local vCfgRenameBtn = vCfgModalButton(vCfgRenameRow, "Rename", true, 1, false)
                local vCfgCancelBtn = vCfgModalButton(vCfgRenameRow, "Cancel", false, 2, false)
                vCfgCancelBtn.MouseButton1Click:Connect(function()
                    vCfgOverlay:Destroy()
                end)
                vCfgRenameBtn.MouseButton1Click:Connect(function()
                    local vCfgNew = vCfgTrim(vCfgRenameBox.Text)
                    if vCfgNew == "" then
                        v174("Enter a config name first!")
                        return
                    end
                    if vCfgNew == vCfgName then
                        vCfgOverlay:Destroy()
                        return
                    end
                    vCfgNew = vCfgCleanName(vCfgNew)
                    if vCfgStore[vCfgNew] then
                        v174("A config named \"" .. vCfgNew .. "\" already exists.")
                        return
                    end
                    local vCfgData = vCfgStore[vCfgName]
                    vCfgStore[vCfgName] = nil
                    vCfgStore[vCfgNew] = vCfgData
                    if not vCfgWriteStore() then
                        vCfgStore[vCfgNew] = nil
                        vCfgStore[vCfgName] = vCfgData
                        v174("Could not rename that config.")
                        return
                    end
                    vCfgSelected = vCfgNew
                    vCfgOverlay:Destroy()
                    vCfgNameBox.Text = vCfgNew
                    vCfgRefreshList()
                    v174("Renamed config to: " .. vCfgNew)
                end)
            end

            local function vCfgOpenDelete(vCfgName)
                local vCfgOverlay, vCfgContent = vCfgModal("Delete Config", "\"" .. vCfgName .. "\" will be removed for good.")
                local vCfgModalRow = v169(vCfgContent, 1)
                local vCfgDeleteBtn = vCfgModalButton(vCfgModalRow, "Delete", false, 1, true)
                local vCfgCancelBtn = vCfgModalButton(vCfgModalRow, "Cancel", false, 2, false)
                vCfgCancelBtn.MouseButton1Click:Connect(function()
                    vCfgOverlay:Destroy()
                end)
                vCfgDeleteBtn.MouseButton1Click:Connect(function()
                    local vCfgPrev = vCfgStore[vCfgName]
                    vCfgStore[vCfgName] = nil
                    if not vCfgWriteStore() then
                        vCfgStore[vCfgName] = vCfgPrev
                        v174("Could not delete that config.")
                        return
                    end
                    if vCfgSelected == vCfgName then
                        vCfgSelected = nil
                    end
                    if vCfgNameBox.Text == vCfgName then
                        vCfgNameBox.Text = ""
                    end
                    vCfgOverlay:Destroy()
                    vCfgRefreshList()
                    v174("Deleted config: " .. vCfgName)
                end)
            end

            local vCfgBanner = Instance.new("Frame")
            vCfgBanner.Size = UDim2.new(1, 0, 0, 96)
            vCfgBanner.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
            vCfgBanner.BorderSizePixel = 0
            vCfgBanner.LayoutOrder = 1
            vCfgBanner.ZIndex = 11
            vCfgBanner.Parent = vCfgTab
            Instance.new("UICorner", vCfgBanner).CornerRadius = UDim.new(0, 8)

            local vCfgTitle = Instance.new("TextLabel")
            vCfgTitle.Size = UDim2.new(1, -40, 0, 30)
            vCfgTitle.Position = UDim2.new(0, 20, 0, 14)
            vCfgTitle.BackgroundTransparency = 1
            vCfgTitle.Text = "CONFIGS"
            vCfgTitle.TextColor3 = Color3.fromRGB(246, 240, 226)
            vCfgTitle.TextSize = 24
            vCfgTitle.Font = Enum.Font.GothamBold
            vCfgTitle.TextXAlignment = Enum.TextXAlignment.Left
            vCfgTitle.ZIndex = 12
            vCfgTitle.Parent = vCfgBanner

            local vCfgSub = Instance.new("TextLabel")
            vCfgSub.Size = UDim2.new(1, -40, 0, 34)
            vCfgSub.Position = UDim2.new(0, 20, 0, 50)
            vCfgSub.BackgroundTransparency = 1
            vCfgSub.TextWrapped = true
            vCfgSub.Text = "Create, load and edit named configs, or share setups with export and import codes."
            vCfgSub.TextColor3 = Color3.fromRGB(224, 214, 188)
            vCfgSub.TextSize = 13
            vCfgSub.Font = Enum.Font.Gotham
            vCfgSub.TextXAlignment = Enum.TextXAlignment.Left
            vCfgSub.TextYAlignment = Enum.TextYAlignment.Top
            vCfgSub.ZIndex = 12
            vCfgSub.Parent = vCfgBanner

            local vCfgSaveCard, vCfgSaveIn = v168(vCfgTab, "Save Current Setup", 2)
            vCfgSaveCard.Size = UDim2.new(1, 0, 0, 0)

            local vCfgNameRow = Instance.new("Frame")
            vCfgNameRow.Size = UDim2.new(1, 0, 0, 32)
            vCfgNameRow.BackgroundTransparency = 1
            vCfgNameRow.LayoutOrder = 1
            vCfgNameRow.ZIndex = 13
            vCfgNameRow.Parent = vCfgSaveIn
            local vCfgNameLayout = Instance.new("UIListLayout")
            vCfgNameLayout.FillDirection = Enum.FillDirection.Horizontal
            vCfgNameLayout.SortOrder = Enum.SortOrder.LayoutOrder
            vCfgNameLayout.Padding = UDim.new(0, 8)
            vCfgNameLayout.Parent = vCfgNameRow

            vCfgNameBox = Instance.new("TextBox")
            vCfgNameBox.Size = UDim2.new(1, -126, 1, 0)
            vCfgNameBox.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            vCfgNameBox.BorderSizePixel = 0
            vCfgNameBox.PlaceholderText = "Config name (e.g. Gold Loadout)"
            vCfgNameBox.PlaceholderColor3 = Color3.fromRGB(158, 148, 126)
            vCfgNameBox.Text = ""
            vCfgNameBox.TextColor3 = Color3.fromRGB(238, 232, 218)
            vCfgNameBox.TextSize = 12
            vCfgNameBox.Font = Enum.Font.Gotham
            vCfgNameBox.ClearTextOnFocus = false
            vCfgNameBox.TextXAlignment = Enum.TextXAlignment.Left
            vCfgNameBox.LayoutOrder = 1
            vCfgNameBox.ZIndex = 13
            vCfgNameBox.Parent = vCfgNameRow
            Instance.new("UICorner", vCfgNameBox).CornerRadius = UDim.new(0, 5)
            local vCfgNamePad = Instance.new("UIPadding", vCfgNameBox)
            vCfgNamePad.PaddingLeft = UDim.new(0, 8)

            local vCfgSaveBtn = Instance.new("TextButton")
            vCfgSaveBtn.Size = UDim2.new(0, 118, 1, 0)
            vCfgSaveBtn.BackgroundColor3 = v56
            vCfgSaveBtn.Text = "Save Config"
            vCfgSaveBtn.TextColor3 = Color3.fromRGB(24, 20, 10)
            vCfgSaveBtn.TextSize = 12
            vCfgSaveBtn.Font = Enum.Font.GothamBold
            vCfgSaveBtn.AutoButtonColor = false
            vCfgSaveBtn.LayoutOrder = 2
            vCfgSaveBtn.ZIndex = 13
            vCfgSaveBtn.Parent = vCfgNameRow
            Instance.new("UICorner", vCfgSaveBtn).CornerRadius = UDim.new(0, 5)
            vConfigRefs.ConfigSaveButton = vCfgSaveBtn

            local vCfgStatus = Instance.new("TextLabel")
            vCfgStatus.Size = UDim2.new(1, 0, 0, 18)
            vCfgStatus.BackgroundTransparency = 1
            vCfgStatus.Text = writefile and ("Saved to " .. vCfgFile) or "writefile is unavailable, so configs cannot be saved."
            vCfgStatus.TextColor3 = Color3.fromRGB(158, 148, 126)
            vCfgStatus.TextSize = 11
            vCfgStatus.Font = Enum.Font.Gotham
            vCfgStatus.TextXAlignment = Enum.TextXAlignment.Left
            vCfgStatus.LayoutOrder = 2
            vCfgStatus.ZIndex = 13
            vCfgStatus.Parent = vCfgSaveIn

            local vCfgListCard, vCfgListIn = v168(vCfgTab, "Saved Configs", 3)
            vCfgListCard.Size = UDim2.new(1, 0, 0, 0)

            local vCfgListTop = Instance.new("Frame")
            vCfgListTop.Size = UDim2.new(1, 0, 0, 26)
            vCfgListTop.BackgroundTransparency = 1
            vCfgListTop.LayoutOrder = 1
            vCfgListTop.ZIndex = 13
            vCfgListTop.Parent = vCfgListIn

            local vCfgCount = Instance.new("TextLabel")
            vCfgCount.Size = UDim2.new(1, -90, 1, 0)
            vCfgCount.BackgroundTransparency = 1
            vCfgCount.Text = "0 configs"
            vCfgCount.TextColor3 = Color3.fromRGB(224, 214, 188)
            vCfgCount.TextSize = 12
            vCfgCount.Font = Enum.Font.GothamMedium
            vCfgCount.TextXAlignment = Enum.TextXAlignment.Left
            vCfgCount.ZIndex = 14
            vCfgCount.Parent = vCfgListTop

            local vCfgReloadBtn = Instance.new("TextButton")
            vCfgReloadBtn.Size = UDim2.new(0, 82, 1, -2)
            vCfgReloadBtn.Position = UDim2.new(1, -82, 0, 1)
            vCfgReloadBtn.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            vCfgReloadBtn.Text = "Refresh"
            vCfgReloadBtn.TextColor3 = Color3.fromRGB(224, 214, 188)
            vCfgReloadBtn.TextSize = 11
            vCfgReloadBtn.Font = Enum.Font.GothamMedium
            vCfgReloadBtn.AutoButtonColor = false
            vCfgReloadBtn.ZIndex = 14
            vCfgReloadBtn.Parent = vCfgListTop
            Instance.new("UICorner", vCfgReloadBtn).CornerRadius = UDim.new(0, 4)

            local vCfgScroll = Instance.new("ScrollingFrame")
            vCfgScroll.Size = UDim2.new(1, 0, 0, 190)
            vCfgScroll.BackgroundTransparency = 1
            vCfgScroll.BorderSizePixel = 0
            vCfgScroll.ScrollBarThickness = 4
            vCfgScroll.ScrollBarImageColor3 = v56
            vCfgScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
            vCfgScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
            vCfgScroll.LayoutOrder = 2
            vCfgScroll.ZIndex = 13
            vCfgScroll.Parent = vCfgListIn
            local vCfgScrollLayout = Instance.new("UIListLayout")
            vCfgScrollLayout.SortOrder = Enum.SortOrder.LayoutOrder
            vCfgScrollLayout.Padding = UDim.new(0, 6)
            vCfgScrollLayout.Parent = vCfgScroll

            local vCfgToolRow = v169(vCfgListIn, 3)
            local vCfgToolButtons = {}
            local function vCfgToolButton(vCfgLabel, vCfgPrimary, vCfgOrder, vCfgDanger)
                local vCfgButton = Instance.new("TextButton")
                vCfgButton.Size = UDim2.new(0.2, -7, 0, 30)
                if vCfgDanger then
                    vCfgButton.BackgroundColor3 = Color3.fromRGB(42, 38, 28)
                elseif vCfgPrimary then
                    vCfgButton.BackgroundColor3 = v56
                else
                    vCfgButton.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
                end
                vCfgButton.Text = vCfgLabel
                vCfgButton.TextColor3 = vCfgPrimary and Color3.fromRGB(24, 20, 10) or Color3.fromRGB(238, 232, 218)
                vCfgButton.TextSize = 11
                vCfgButton.Font = Enum.Font.GothamBold
                vCfgButton.AutoButtonColor = false
                vCfgButton.LayoutOrder = vCfgOrder
                vCfgButton.ZIndex = 14
                vCfgButton.Parent = vCfgToolRow
                Instance.new("UICorner", vCfgButton).CornerRadius = UDim.new(0, 4)
                vCfgToolButtons[#vCfgToolButtons + 1] = {
                    btn = vCfgButton,
                    primary = vCfgPrimary,
                    danger = vCfgDanger
                }
                return vCfgButton
            end

            local vCfgLoadSel = vCfgToolButton("Load", true, 1, false)
            local vCfgOverwriteSel = vCfgToolButton("Overwrite", false, 2, false)
            local vCfgRenameSel = vCfgToolButton("Rename", false, 3, false)
            local vCfgExportSel = vCfgToolButton("Export", false, 4, false)
            local vCfgDeleteSel = vCfgToolButton("Delete", false, 5, true)
            vConfigRefs.PrimaryButtons = vConfigRefs.PrimaryButtons or {}
            vConfigRefs.PrimaryButtons[#vConfigRefs.PrimaryButtons + 1] = vCfgLoadSel

            local function vCfgRefreshToolbar()
                if vCfgSelected and not vCfgStore[vCfgSelected] then
                    vCfgSelected = nil
                end
                local vCfgEnabled = vCfgSelected ~= nil
                for _, vCfgEntry in ipairs(vCfgToolButtons) do
                    if vCfgEntry.danger then
                        vCfgEntry.btn.BackgroundColor3 = Color3.fromRGB(42, 38, 28)
                    elseif vCfgEntry.primary then
                        vCfgEntry.btn.BackgroundColor3 = v56
                    else
                        vCfgEntry.btn.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
                    end
                    vCfgEntry.btn.Active = vCfgEnabled
                    vCfgEntry.btn.BackgroundTransparency = vCfgEnabled and 0 or 0.55
                    vCfgEntry.btn.TextTransparency = vCfgEnabled and 0 or 0.55
                end
            end

            vCfgRefreshList = function()
                for _, vCfgChild in ipairs(vCfgScroll:GetChildren()) do
                    if vCfgChild:IsA("GuiObject") then
                        vCfgChild:Destroy()
                    end
                end
                local vCfgNames = {}
                for vCfgName, vCfgValue in pairs(vCfgStore) do
                    if type(vCfgName) == "string" and type(vCfgValue) == "table" then
                        vCfgNames[#vCfgNames + 1] = vCfgName
                    end
                end
                table.sort(vCfgNames, function(vCfgA, vCfgB)
                    return vCfgA:lower() < vCfgB:lower()
                end)
                vCfgCount.Text = #vCfgNames .. (#vCfgNames == 1 and " config" or " configs") .. (vCfgSelected and (" \194\183 " .. vCfgSelected) or " \194\183 tap one to select")
                if #vCfgNames == 0 then
                    local vCfgEmpty = Instance.new("TextLabel")
                    vCfgEmpty.Size = UDim2.new(1, 0, 0, 46)
                    vCfgEmpty.BackgroundTransparency = 1
                    vCfgEmpty.Text = "No saved configs yet. Type a name above and hit Save Config."
                    vCfgEmpty.TextColor3 = Color3.fromRGB(158, 148, 126)
                    vCfgEmpty.TextSize = 12
                    vCfgEmpty.Font = Enum.Font.Gotham
                    vCfgEmpty.TextWrapped = true
                    vCfgEmpty.TextXAlignment = Enum.TextXAlignment.Left
                    vCfgEmpty.ZIndex = 14
                    vCfgEmpty.Parent = vCfgScroll
                    vCfgRefreshToolbar()
                    return
                end
                for vCfgIndex, vCfgName in ipairs(vCfgNames) do
                    local vCfgSelectedRow = vCfgSelected == vCfgName
                    local vCfgRow = Instance.new("TextButton")
                    vCfgRow.Size = UDim2.new(1, 0, 0, 38)
                    vCfgRow.BackgroundColor3 = vCfgSelectedRow and Color3.fromRGB(58, 48, 22) or Color3.fromRGB(27, 27, 31)
                    vCfgRow.BorderSizePixel = 0
                    vCfgRow.Text = ""
                    vCfgRow.AutoButtonColor = false
                    vCfgRow.LayoutOrder = vCfgIndex
                    vCfgRow.ZIndex = 13
                    vCfgRow.Parent = vCfgScroll
                    Instance.new("UICorner", vCfgRow).CornerRadius = UDim.new(0, 5)

                    local vCfgRowName = Instance.new("TextLabel")
                    vCfgRowName.Size = UDim2.new(1, -84, 1, 0)
                    vCfgRowName.Position = UDim2.new(0, 10, 0, 0)
                    vCfgRowName.BackgroundTransparency = 1
                    vCfgRowName.Text = vCfgName
                    vCfgRowName.TextColor3 = vCfgSelectedRow and Color3.fromRGB(245, 200, 90) or Color3.fromRGB(238, 232, 218)
                    vCfgRowName.TextSize = 12
                    vCfgRowName.Font = Enum.Font.GothamMedium
                    vCfgRowName.TextXAlignment = Enum.TextXAlignment.Left
                    vCfgRowName.TextTruncate = Enum.TextTruncate.AtEnd
                    vCfgRowName.ZIndex = 14
                    vCfgRowName.Parent = vCfgRow

                    local vCfgRowBadge = Instance.new("TextLabel")
                    vCfgRowBadge.Size = UDim2.new(0, 64, 1, 0)
                    vCfgRowBadge.Position = UDim2.new(1, -70, 0, 0)
                    vCfgRowBadge.BackgroundTransparency = 1
                    vCfgRowBadge.Text = vCfgSelectedRow and "SELECTED" or ""
                    vCfgRowBadge.TextColor3 = Color3.fromRGB(245, 200, 90)
                    vCfgRowBadge.TextSize = 9
                    vCfgRowBadge.Font = Enum.Font.GothamBold
                    vCfgRowBadge.TextXAlignment = Enum.TextXAlignment.Right
                    vCfgRowBadge.ZIndex = 14
                    vCfgRowBadge.Parent = vCfgRow

                    vCfgRow.MouseEnter:Connect(function()
                        if vCfgSelected ~= vCfgName then
                            vCfgRow.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
                        end
                    end)
                    vCfgRow.MouseLeave:Connect(function()
                        if vCfgSelected ~= vCfgName then
                            vCfgRow.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
                        end
                    end)
                    vCfgRow.MouseButton1Click:Connect(function()
                        vCfgSelected = vCfgName
                        vCfgNameBox.Text = vCfgName
                        vCfgRefreshList()
                    end)
                end
                vCfgRefreshToolbar()
            end

            vCfgSaveBtn.MouseEnter:Connect(function()
                vCfgSaveBtn.BackgroundColor3 = Color3.fromRGB(235, 203, 96)
            end)
            vCfgSaveBtn.MouseLeave:Connect(function()
                vCfgSaveBtn.BackgroundColor3 = v56
            end)
            vCfgReloadBtn.MouseEnter:Connect(function()
                vCfgReloadBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
            end)
            vCfgReloadBtn.MouseLeave:Connect(function()
                vCfgReloadBtn.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            end)
            vCfgLoadSel.MouseEnter:Connect(function()
                if vCfgSelected then
                    vCfgLoadSel.BackgroundColor3 = Color3.fromRGB(235, 203, 96)
                end
            end)
            vCfgLoadSel.MouseLeave:Connect(function()
                vCfgLoadSel.BackgroundColor3 = v56
            end)
            for _, vCfgPlainTool in ipairs({ vCfgOverwriteSel, vCfgRenameSel, vCfgExportSel }) do
                vCfgPlainTool.MouseEnter:Connect(function()
                    if vCfgSelected then
                        vCfgPlainTool.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
                    end
                end)
                vCfgPlainTool.MouseLeave:Connect(function()
                    vCfgPlainTool.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
                end)
            end
            vCfgDeleteSel.MouseEnter:Connect(function()
                if vCfgSelected then
                    vCfgDeleteSel.BackgroundColor3 = Color3.fromRGB(70, 34, 34)
                end
            end)
            vCfgDeleteSel.MouseLeave:Connect(function()
                vCfgDeleteSel.BackgroundColor3 = Color3.fromRGB(42, 38, 28)
            end)

            vCfgLoadSel.MouseButton1Click:Connect(function()
                if not vCfgSelected then
                    return
                end
                if vCfgApply(vCfgStore[vCfgSelected]) then
                    v174("Loaded config: " .. vCfgSelected)
                else
                    v174("That config could not be loaded.")
                end
            end)
            vCfgOverwriteSel.MouseButton1Click:Connect(function()
                if not vCfgSelected then
                    return
                end
                local vCfgPrev = vCfgStore[vCfgSelected]
                vCfgStore[vCfgSelected] = vCfgSnapshot()
                if not vCfgWriteStore() then
                    vCfgStore[vCfgSelected] = vCfgPrev
                    v174("Could not write the config file.")
                    return
                end
                vCfgRefreshList()
                v174("Updated config: " .. vCfgSelected)
            end)
            vCfgRenameSel.MouseButton1Click:Connect(function()
                if vCfgSelected then
                    vCfgOpenRename(vCfgSelected)
                end
            end)
            vCfgExportSel.MouseButton1Click:Connect(function()
                if vCfgSelected then
                    vCfgOpenExport(vCfgSelected)
                end
            end)
            vCfgDeleteSel.MouseButton1Click:Connect(function()
                if vCfgSelected then
                    vCfgOpenDelete(vCfgSelected)
                end
            end)

            vCfgSaveBtn.MouseButton1Click:Connect(function()
                local vCfgName = vCfgTrim(vCfgNameBox.Text)
                if vCfgName == "" then
                    v174("Enter a config name first!")
                    return
                end
                vCfgName = vCfgCleanName(vCfgName)
                local vCfgExisting = vCfgStore[vCfgName] ~= nil
                local vCfgPrev = vCfgStore[vCfgName]
                vCfgStore[vCfgName] = vCfgSnapshot()
                if not vCfgWriteStore() then
                    vCfgStore[vCfgName] = vCfgPrev
                    v174("Could not write the config file.")
                    return
                end
                vCfgSelected = vCfgName
                vCfgRefreshList()
                v174((vCfgExisting and "Updated config: " or "Saved config: ") .. vCfgName)
            end)

            vCfgReloadBtn.MouseButton1Click:Connect(function()
                vCfgReadStore()
                vCfgRefreshList()
                v174("Config list refreshed.")
            end)

            local vCfgShareCard, vCfgShareIn = v168(vCfgTab, "Import / Share", 4)
            vCfgShareCard.Size = UDim2.new(1, 0, 0, 0)

            local vCfgImportBox = Instance.new("TextBox")
            vCfgImportBox.Size = UDim2.new(1, 0, 0, 32)
            vCfgImportBox.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            vCfgImportBox.BorderSizePixel = 0
            vCfgImportBox.PlaceholderText = "Paste a config code (ZERTZ1:...)"
            vCfgImportBox.PlaceholderColor3 = Color3.fromRGB(158, 148, 126)
            vCfgImportBox.Text = ""
            vCfgImportBox.TextColor3 = Color3.fromRGB(238, 232, 218)
            vCfgImportBox.TextSize = 12
            vCfgImportBox.Font = Enum.Font.Gotham
            vCfgImportBox.ClearTextOnFocus = false
            vCfgImportBox.TextXAlignment = Enum.TextXAlignment.Left
            vCfgImportBox.LayoutOrder = 1
            vCfgImportBox.ZIndex = 13
            vCfgImportBox.Parent = vCfgShareIn
            Instance.new("UICorner", vCfgImportBox).CornerRadius = UDim.new(0, 5)
            local vCfgImportPad = Instance.new("UIPadding", vCfgImportBox)
            vCfgImportPad.PaddingLeft = UDim.new(0, 8)

            local vCfgShareHint = Instance.new("TextLabel")
            vCfgShareHint.Size = UDim2.new(1, 0, 0, 0)
            vCfgShareHint.AutomaticSize = Enum.AutomaticSize.Y
            vCfgShareHint.BackgroundTransparency = 1
            vCfgShareHint.Text = "Select a saved config and hit Export to get its code. Paste a code here to add it - imported configs are loaded right away."
            vCfgShareHint.TextWrapped = true
            vCfgShareHint.TextColor3 = Color3.fromRGB(158, 148, 126)
            vCfgShareHint.TextSize = 11
            vCfgShareHint.Font = Enum.Font.Gotham
            vCfgShareHint.TextXAlignment = Enum.TextXAlignment.Left
            vCfgShareHint.TextYAlignment = Enum.TextYAlignment.Top
            vCfgShareHint.LayoutOrder = 2
            vCfgShareHint.ZIndex = 13
            vCfgShareHint.Parent = vCfgShareIn

            local vCfgImportRow = v169(vCfgShareIn, 3)
            local vCfgPasteBtn = Instance.new("TextButton")
            vCfgPasteBtn.Size = UDim2.new(0.5, -5, 0, 32)
            vCfgPasteBtn.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            vCfgPasteBtn.Text = "Paste Code"
            vCfgPasteBtn.TextColor3 = Color3.fromRGB(238, 232, 218)
            vCfgPasteBtn.TextSize = 12
            vCfgPasteBtn.Font = Enum.Font.GothamMedium
            vCfgPasteBtn.AutoButtonColor = false
            vCfgPasteBtn.LayoutOrder = 1
            vCfgPasteBtn.ZIndex = 14
            vCfgPasteBtn.Parent = vCfgImportRow
            Instance.new("UICorner", vCfgPasteBtn).CornerRadius = UDim.new(0, 5)

            local vCfgImportBtn = Instance.new("TextButton")
            vCfgImportBtn.Size = UDim2.new(0.5, -5, 0, 32)
            vCfgImportBtn.BackgroundColor3 = v56
            vCfgImportBtn.Text = "Import Config"
            vCfgImportBtn.TextColor3 = Color3.fromRGB(24, 20, 10)
            vCfgImportBtn.TextSize = 12
            vCfgImportBtn.Font = Enum.Font.GothamBold
            vCfgImportBtn.AutoButtonColor = false
            vCfgImportBtn.LayoutOrder = 2
            vCfgImportBtn.ZIndex = 14
            vCfgImportBtn.Parent = vCfgImportRow
            Instance.new("UICorner", vCfgImportBtn).CornerRadius = UDim.new(0, 5)
            vConfigRefs.PrimaryButtons = vConfigRefs.PrimaryButtons or {}
            vConfigRefs.PrimaryButtons[#vConfigRefs.PrimaryButtons + 1] = vCfgImportBtn

            vCfgPasteBtn.MouseEnter:Connect(function()
                vCfgPasteBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
            end)
            vCfgPasteBtn.MouseLeave:Connect(function()
                vCfgPasteBtn.BackgroundColor3 = Color3.fromRGB(27, 27, 31)
            end)
            vCfgImportBtn.MouseEnter:Connect(function()
                vCfgImportBtn.BackgroundColor3 = Color3.fromRGB(235, 203, 96)
            end)
            vCfgImportBtn.MouseLeave:Connect(function()
                vCfgImportBtn.BackgroundColor3 = v56
            end)

            vCfgPasteBtn.MouseButton1Click:Connect(function()
                local vCfgClip = nil
                pcall(function()
                    if getclipboard then
                        vCfgClip = getclipboard()
                    elseif get_clipboard then
                        vCfgClip = get_clipboard()
                    end
                end)
                if type(vCfgClip) == "string" and vCfgClip ~= "" then
                    vCfgImportBox.Text = vCfgClip
                    v174("Pasted code from clipboard.")
                else
                    v174("Clipboard is empty or unavailable.")
                end
            end)

            vCfgImportBtn.MouseButton1Click:Connect(function()
                local vCfgPayload, vCfgError = vCfgDecode(vCfgImportBox.Text)
                if not vCfgPayload then
                    v174("Invalid config code (" .. tostring(vCfgError) .. ").")
                    return
                end
                if type(vCfgPayload.Data) ~= "table" then
                    v174("That code has no config data.")
                    return
                end
                local vCfgImportName = vCfgUniqueName(vCfgPayload.Name or "Imported Config")
                local vCfgPrev = vCfgStore[vCfgImportName]
                vCfgStore[vCfgImportName] = vCfgDeepCopy(vCfgPayload.Data)
                if not vCfgWriteStore() then
                    vCfgStore[vCfgImportName] = vCfgPrev
                    v174("Could not write the imported config.")
                    return
                end
                vCfgSelected = vCfgImportName
                vCfgImportBox.Text = ""
                vCfgRefreshList()
                if vCfgApply(vCfgStore[vCfgImportName]) then
                    v174("Imported and loaded: " .. vCfgImportName)
                else
                    v174("Imported config: " .. vCfgImportName)
                end
            end)

            vCfgReadStore()
            vCfgRefreshList()
        end
        for v569, v570 in ipairs(v164) do
            if v570.name == "Home" then
                v570.data.active = true
                v570.btn.TextColor3 = v56
                v570.underline.Visible = true
                v163["Home"].Visible = true
            end
        end
        v68.InputBegan:Connect(function(v571, v572)
            if v572 then
                return
            end
            if v47 then
                return
            end
            if v46 then
                return
            end
            if v571.KeyCode == v57 then
                v83.Visible = not v83.Visible
                v76.Visible = v83.Visible
            end
        end)
        pcall(function()
            if v39.CurrentData and v39.CurrentData.Replicate then
                v39.CurrentData:Replicate("WeaponInventory")
                v39.CurrentData:Replicate("CosmeticInventory")
            end
        end)
        print("ZERTZ SKIN CHANGER \194\183 originally by apollo, edited by ZERTZ")
    end)
    if not v23 then

    end
end)
