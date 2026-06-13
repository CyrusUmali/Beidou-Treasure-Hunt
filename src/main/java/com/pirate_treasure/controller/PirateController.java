package com.pirate_treasure.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.pirate_treasure.model.Location;
import com.pirate_treasure.model.LogEntry;

import jakarta.servlet.http.HttpSession;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

@Controller
public class PirateController {

    private static final Random RNG = new Random();
    private static final int MAROONED_THRESHOLD = -50;

    private static final List<Location> LOCATIONS = new ArrayList<>();

    static {
        LOCATIONS.add(new Location("island", "Island", "/island.png",
                "A sun-drenched tropical island brimming with buried chests and forgotten pirate stashes.",
                10, 20, "Set Sail"));

        LOCATIONS.add(new Location("cave", "Cave", "/cave.png",
                "A damp sea cave with glinting coins embedded in the rock.",
                5, 10, "Explore Cave"));

        LOCATIONS.add(new Location("tavern", "Tavern", "/tavern.png",
                "A rowdy dockside tavern where pirates gamble, brag, and occasionally drop their coin purses.",
                2, 5, "Enter Tavern"));

        LOCATIONS.add(new Location("seas", "High Seas", "/sea.png",
                "The open ocean — plunder a merchant vessel or lose everything to a violent storm.",
                -50, 50, "Take to the Seas"));

        LOCATIONS.add(new Location("reef", "Haunted Reef", "/reef.png",
                "Cursed waters haunted by the ghosts of drowned pirates.",
                -20, -5, "Enter the Reef"));
    }

    /*
     * DOCU: Displays the main game page. Initializes session attributes if they do not exist,
     * redirects to the "marooned" page if the player has too few coins, 
     * @param {HttpSession} session - The HTTP session object storing player data.
     * @param {Model} model - The Spring Model object used to pass attributes to the  view.
     * @returns {String} - The JSP view name ("index.jsp") for the main game page, or redirects to "/marooned" if the player is marooned.
     * Last Updated: 2026-03-12
     * Author: Cyrus
     */
    @GetMapping("/")
    public String showGame(HttpSession session, Model model) {

        if (session.getAttribute("coins") == null) {
            session.setAttribute("coins", 0);
            session.setAttribute("log", new ArrayList<LogEntry>());
        }

        int coins = (int) session.getAttribute("coins");

        if (coins <= MAROONED_THRESHOLD) {
            return "redirect:/marooned";
        }

        model.addAttribute("coins", coins);
        model.addAttribute("log", session.getAttribute("log"));
        model.addAttribute("locations", LOCATIONS);
        model.addAttribute("maroonedThreshold", MAROONED_THRESHOLD);

        return "index.jsp";
    }

    /*
     * DOCU: Handles exploration of a selected location by the player.
     * Updates the player's coin count, logs the exploration activity.
     * 
     * @param {String} location - The key representing the location to explore.
     * 
     * @param {HttpSession} session - The HTTP session object storing player data.
     * 
     * @param {RedirectAttributes} redirectAttrs - Used to pass flash attributes to
     * the redirect.
     * 
     * @returns {String} - Redirects to "/" after exploration, or to "/marooned"
     * if the player's coin count falls below the marooned threshold.
     * 
     * Last Updated: 2026-03-12
     * Author: Cyrus
     */
    @PostMapping("/explore")
    public String explore(
            @RequestParam("location") String location,
            HttpSession session,
            RedirectAttributes redirectAttrs) {

        int coins = (int) session.getAttribute("coins");

        Location selectedLocation = null;

        for (Location loc : LOCATIONS) {
            if (loc.getKey().equals(location)) {
                selectedLocation = loc;
                break;
            }
        }

        if (selectedLocation == null) {
            return "redirect:/";
        }

        int coinsChange = calculateCoinsChange(selectedLocation);
        String locationName = selectedLocation.getName();

        coins += coinsChange;
        session.setAttribute("coins", coins);

        @SuppressWarnings("unchecked")

        List<LogEntry> log = (List<LogEntry>) session.getAttribute("log");
        String time = LocalDateTime.now().format(DateTimeFormatter.ofPattern("hh:mm:ss a"));
        if (log == null) {
            log = new ArrayList<>();
            session.setAttribute("log", log);
        }

        log.add(0, new LogEntry(time, locationName, coinsChange));
        session.setAttribute("log", log);

        redirectAttrs.addFlashAttribute("lastCoinsChange", coinsChange);

        if (coins <= MAROONED_THRESHOLD) {
            return "redirect:/marooned";
        }

        return "redirect:/";
    }

    /*
     * DOCU: Resets the game session by clearing the player's coins and activity
     * log.
     * After resetting, it redirects the user to the main page.
     * 
     * @param {HttpSession} session - The HTTP session object storing player data.
     * 
     * @returns {String} - A redirect string to the main page ("/").
     * 
     * Last Updated: 2026-03-12
     * Author: Cyrus
     */
    @PostMapping("/reset")
    public String resetGame(HttpSession session) {
        session.setAttribute("coins", 0);
        session.setAttribute("log", new ArrayList<LogEntry>());
        return "redirect:/";
    }

    /*
     * DOCU: Loads the "marooned" page and populates it with the current player's
     * coin count.
     * If no coins are stored in the session, defaults to 0.
     * 
     * @param {HttpSession} session - The HTTP session object storing player data.
     * 
     * @param {Model} model - The Spring Model object used to pass attributes to the
     * view.
     * 
     * @returns {String} - The JSP view name for the marooned page ("marooned.jsp").
     * 
     * Last Updated: 2026-03-12
     * Author: Cyrus
     */
    @GetMapping("/marooned")
    public String maroonedPage(HttpSession session, Model model) {
        int coins = session.getAttribute("coins") != null
                ? (int) session.getAttribute("coins")
                : 0;
        model.addAttribute("coins", coins);
        return "marooned.jsp";
    }

    /*
     * DOCU: Determines the coin change for a player based on the selected Location
     * object.Each Location has a minimum and maximum coin range
     * 
     * @param {Location} loc - The Location object representing the selected
     * location.
     * 
     * @returns {int} - The number of coins gained or lost for this turn.
     * If loc.canLose() is true, the result may be negative. Otherwise, the result
     * is always positive.
     * 
     * Last Updated: 2026-03-11
     * Author: Cyrus
     */

    private int calculateCoinsChange(Location loc) {
        return rand(loc.getMinCoins(), loc.getMaxCoins());
    }

    /*
     * DOCU: Generates a random integer within a specified inclusive range.
     * 
     * @param {int} min - The minimum value of the random range.
     * 
     * @param {int} max - The maximum value of the random range.
     * 
     * @returns {int} - A randomly generated integer between min and max
     * Last Updated: 2026-03-11
     * Author: Cyrus
     */
    private int rand(int min, int max) {
        return RNG.nextInt(max - min + 1) + min;
    }

}