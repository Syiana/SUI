local Module = SUI:NewModule("General.Cinematic");

function Module:OnEnable()
    local db = SUI.db.profile.general
    if (db.automation.cinematic) then
        local cinematic = CreateFrame("Frame")
        cinematic:RegisterEvent("CINEMATIC_START")
        cinematic:SetScript("OnEvent", function(_, event)
            if event == "CINEMATIC_START" then
                if not IsControlKeyDown() then
                    CinematicFrame_CancelCinematic()
                end
            end
        end)
        local PlayMovie_hook = MovieFrame_PlayMovie
        MovieFrame_PlayMovie = function(...)
            -- GameMovieFinished is not defined in Classic Era's (nor current Retail's) Blizzard UI: then let the movie play
            if IsControlKeyDown() or not GameMovieFinished then
                PlayMovie_hook(...)
            else
                GameMovieFinished()
            end
        end
    end
end
