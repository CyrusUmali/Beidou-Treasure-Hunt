 
const serverData = document.getElementById("server-data");
const MAROONED_THRESHOLD = Number(serverData.getAttribute("maroonedThreshold"));

const resultModal = document.getElementById('resultModal'); 
const mapPins = document.querySelectorAll(".map-pin"); 
const closeBtn = document.getElementById("resultCloseBtn");
const modal = document.getElementById("sailingModal");
const flash = document.getElementById("flash-data");
const el = document.getElementById("resultQuote");
const sidebarItems = document.querySelectorAll("aside ul li");
const panel = document.getElementById('infoPanel');

const exploreForm = document.getElementById("exploreForm");
const exploreButton = document.getElementById("exploreButton");
const selectedLocationInput = document.getElementById("selectedLocation"); 

const LOCATIONS = {};
serverData.querySelectorAll(".loc-data").forEach(el => {
    LOCATIONS[el.getAttribute("data-key")] = {
        name: el.getAttribute("data-name"),
        image: el.getAttribute("data-image"),
        desc: el.getAttribute("data-desc"),
        range: el.getAttribute("data-range"),
        buttonText: el.getAttribute("data-button"),
    };
});

const locationKeys = Object.keys(LOCATIONS);


const SOUNDS = {
    gain: new Audio('/fx/laugh.mp3'),  
	sail: new Audio('/fx/sail.mp3'),
	fail: new Audio('/fx/fail.ogg')  
};

const QUOTES = {
    gain: [
        '"The sea rewards the bold."',
        '"Gold speaks louder than cannons."',
        '"Fortune favours the fearless captain."',
        '"Another chest opened, another legend written."',
        '"Hah! The crew drinks well tonight."',
    ],
    loss: [
        '"The sea taketh what she giveth."',
        '"Even the mightiest captain bleeds, says the reef."',
        '"Tides care nothing for bravery."',
        '"Note to self: avoid this cursed place."',
        '"Every pirate\'s purse has a hole eventually."',
    ],
};

const SAILING_LABELS = [
    "Setting Sail",
    "Navigating Currents",
    "Charting Course",
    "Braving the Waves",
    "Searching…",
];

 
function playSound(type) {
    const sound = SOUNDS[type];
    if (sound) {
        // Reset the sound to start if it's already playing
        sound.currentTime = 0;
        sound.play().catch(e => console.log('Sound play failed:', e));
    }
}
 

/*  
 * DOCU: Returns a random element from a given array.  
 * @param {Array} arr - The array from which a random element will be selected.  
 * @returns {*} - A randomly selected element from the provided array.  
 *  
 * Last Updated: 2026-03-10  
 * Author: Cyrus  
 */
function pickRandom(arr) {
    return arr[Math.floor(Math.random() * arr.length)];
}

/*  
 * DOCU: Handles location selection from the sidebar
 * @param {HTMLElement} el - The clicked list element representing the selected location.  
 * @param {string} key - The unique key identifying the selected location.  
 * 
 * Last Updated: 2026-03-10  
 * Author: Cyrus  
 */
function selectLocation(el, key) {
    document.querySelectorAll("aside ul li").forEach(li => {
        li.classList.remove("active");
        li.querySelector(".diamond").classList.remove("active-diamond");
    });

    el.classList.add("active");
    el.querySelector(".diamond").classList.add("active-diamond");

    mapPins.forEach((p, i) => 
        p.classList.toggle("selected", locationKeys[i] === key)
    );

    updatePanel(key);
}
 
/*  
 * DOCU: Handles map pin selection
 * @param {HTMLElement} el - The clicked map pin element.
 * @param {string} key - The unique identifier of the selected location. 
 *  
 * Last Updated: 2026-03-10  
 * Author: Cyrus  
 */
function selectPinLocation(el, key) {
    document.querySelectorAll(".map-pin").forEach(p => p.classList.remove("selected"));
    el.classList.add("selected");
 
    document.querySelectorAll("aside ul li").forEach((li, i) => {
        const isActive = locationKeys[i] === key;
        li.classList.toggle("active", isActive);
        li.querySelector(".diamond").classList.toggle("active-diamond", isActive);
    });

    updatePanel(key);
}


/*  
 * DOCU: Updates the information panel 
 * @param {string} key - The unique identifier used to retrieve location data. 
 *  
 * Last Updated: 2026-03-10  
 * Author: Cyrus  
 */
function updatePanel(key) { 
    const loc = LOCATIONS[key];

    document.getElementById("panelTitle").textContent = loc.name;
    document.getElementById("panelDesc").textContent = loc.desc;
    document.getElementById("rewardRange").textContent = loc.range;

    const base = document.querySelector("img#panelImage").src.replace(/\/[^/]+\.png$/, "");
    document.getElementById("panelImage").src = base + "/" + loc.image;
 
	selectedLocationInput.value = key;
	exploreButton.textContent = loc.buttonText;

    panel.style.animation = 'none';
    void panel.offsetWidth;
    panel.style.animation = 'panelIn 0.25s ease';
}

function stopAllSounds() {
    Object.values(SOUNDS).forEach(sound => {
        sound.pause();
        sound.currentTime = 0;
    });
}
 
 
 
document.addEventListener("DOMContentLoaded", () => {  
    if (flash) {
        const change = parseInt(flash.getAttribute('data-change')); 

        change > 0 ? playSound('gain') : playSound('fail');
        
        if (el) el.textContent = pickRandom(change > 0 ? QUOTES.gain : QUOTES.loss);
        resultModal?.classList.add("show"); 
    }else{
        console.log('error');
    }
	
	const defaultKey = serverData.getAttribute("data-default-location") || locationKeys[0];
	const defaultIndex = locationKeys.indexOf(defaultKey);
	    
    if (defaultIndex !== -1) {
        // Set both sidebar and pin to default
        selectLocation(sidebarItems[defaultIndex], defaultKey);
    }
	
    sidebarItems.forEach((item, index) => {
        item.addEventListener("click", () => {
            const key = locationKeys[index];
            selectLocation(item, key);
        });
    });
    mapPins.forEach((pin, index) => {
        pin.addEventListener("click", () => {
            const key = locationKeys[index];
            selectPinLocation(pin, key);
        });
    }); 
 	
	if (exploreForm) {
	        exploreForm.addEventListener("submit", function (e) {
	            e.preventDefault(); // hold the form
	             
	            if (!selectedLocationInput.value) {
	                console.error("No location selected");
	                return;
	            }
				
				playSound('sail');
	            
	            document.getElementById("sailingLabel").textContent = pickRandom(SAILING_LABELS);
	            modal.classList.add("show");

	            // After 1.5 s actually submit
	            setTimeout(() => {
	                exploreForm.submit();
	            }, 1500);
	        });
	}
 
    if (closeBtn) {
        closeBtn.addEventListener("click", () => resultModal.classList.remove("show"));
		
    }
 
});