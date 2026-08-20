local Assets = {
    Images = {};
    Sounds = {};
    Skyboxes = {};
};

local FontManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/shloopyp/s.win/main/Fonts/FontManager.lua"))();
do -- Fonts
    Assets.Fonts = {
        Montserrat    = FontManager:register("s.win/Fonts", { name = "MontserratBlack", link = "https://raw.githubusercontent.com/shloopyp/s.win/main/Fonts/Montserrat-Black.ttf" });
        SmallestPixel = FontManager:register("s.win/Fonts", { name = "SmallestPixel", link = "https://raw.githubusercontent.com/shloopyp/s.win/main/Fonts/SmallestPixel.ttf" });
        Templeos      = FontManager:register("s.win/Fonts", { name = "Templeos", link = "https://raw.githubusercontent.com/shloopyp/s.win/main/Fonts/Templeos.ttf" });
        ProggyTiny    = FontManager:register("s.win/Fonts", { name = "ProggyTiny", link = "https://raw.githubusercontent.com/shloopyp/s.win/main/Fonts/ProggyTiny.ttf" });
        ProggyClean   = FontManager:register("s.win/Fonts", { name = "ProggyClean", link = "https://raw.githubusercontent.com/shloopyp/s.win/main/Fonts/ProggyClean.ttf" });
        Retro         = FontManager:register("s.win/Fonts", { name = "Retro", link = "https://raw.githubusercontent.com/shloopyp/s.win/main/Fonts/Retro.ttf" });
        QuinqueFive   = FontManager:register("s.win/Fonts", { name = "QuinqueFive", link = "https://raw.githubusercontent.com/shloopyp/s.win/main/Fonts/QuinqueFive.ttf" });
        Micro         = FontManager:register("s.win/Fonts", { name = "Micro", link = "https://raw.githubusercontent.com/shloopyp/s.win/main/Fonts/Micro.ttf" });
        Elektr        = FontManager:register("s.win/Fonts", { name = "Elektr", link = "https://raw.githubusercontent.com/shloopyp/s.win/main/Fonts/Elektr.ttf" });
    };
end;

do -- Skyboxes
    local cache = {};
    function Assets.Skyboxes:Require(folder, face)
        if not cache[folder] then
            cache[folder] = tostring(os.time())
        end
        local tag = cache[folder]
        local path = ("s.win/Skyboxes/%s/%s_%s.tex"):format(folder, face, tag)
        local url  = ("https://raw.githubusercontent.com/shloopyp/s.win/main/Skyboxes/%s/%s.tex"):format(folder, face)
        writefile(path, game:HttpGet(url))
        return getcustomasset(path)
    end;
end;

do -- Images
    function Assets.Images:Require(name)
        local f = "s.win/Images/" .. name .. ".png";
        if not isfile(f) then
            writefile(f, game:HttpGet("https://raw.githubusercontent.com/shloopyp/s.win/main/Images/" .. name .. ".png", true));
        end;
        return getcustomasset(f);
    end;
end;

do -- Sounds
    function Assets.Sounds:Require(name)
        local f = "s.win/Sounds/" .. name .. ".mp3"
        if not isfile(f) then
            writefile(f, game:HttpGet("https://raw.githubusercontent.com/shloopyp/s.win/main/Sounds/" .. name .. ".mp3", true))
        end
        return getcustomasset(f)
    end
    function Assets.Sounds:Play(name, volume, pitch)
        local sound = Instance.new("Sound")
        sound.SoundId = self:Require(name)
        sound.Parent = cloneref(workspace)
        sound.Volume = volume or 1
        sound.PlaybackSpeed = pitch or 1
        sound:Play()
        sound.Ended:Connect(function() sound:Destroy() end)
    end
end;

return Assets;
