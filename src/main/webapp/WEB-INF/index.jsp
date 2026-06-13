 
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Beidou's Treasure Hunt</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@400;600;700&family=Crimson+Text:ital,wght@0,400;0,600;1,400&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
 
    <div class="map-bg">
        <img src="/images/map.png" alt="" />
    </div>
 
    <header>
        <div class="game-title">
            <img class="compass-icon" src="/images/beidou.png" alt="" />
            <h3>Beidou's Treasure Hunt</h3>
        </div>
        <div class="coin-counter">
            <img src="/images/coin.png" alt=""> Gold Coins:
            <span class="coin-amount ${coins < 0 ? 'negative' : ''}">${coins}</span>
 
            <form action="${pageContext.request.contextPath}/reset" method="post" style="display:inline">
                <button type="submit">Reset</button>
            </form>
        </div>
    </header>
 
    <aside>
	    <ul>
	        <c:forEach var="loc" items="${locations}" varStatus="status">
	            <li class="${status.first ? 'active' : ''}">
	                <span class="diamond ${status.first ? 'active-diamond' : ''}"></span>
	                <c:out value="${loc.name}" />
	            </li>
	        </c:forEach>
	    </ul>
	</aside>
 
    <ul class="pins-layer">
        <li class="map-pin selected"  >
            <div class="pin-circle"><i class="fa-solid fa-plus"></i></div>
            <div class="pin-stem"></div><div class="pin-dot"></div>
        </li>
        <li class="map-pin" >
            <div class="pin-circle"><i class="fa-solid fa-plus"></i></div>
            <div class="pin-stem"></div><div class="pin-dot"></div>
        </li>
        <li class="map-pin" >
            <div class="pin-circle"><i class="fa-solid fa-plus"></i></div>
            <div class="pin-stem"></div><div class="pin-dot"></div>
        </li>
        <li class="map-pin">
            <div class="pin-circle"><i class="fa-solid fa-plus"></i></div>
            <div class="pin-stem"></div><div class="pin-dot"></div>
        </li>
        <li class="map-pin">
            <div class="pin-circle"><i class="fa-solid fa-plus"></i></div>
            <div class="pin-stem"></div><div class="pin-dot"></div>
        </li>
    </ul>
 
    <section class="info-panel" id="infoPanel"> 
        <c:set var="firstLoc" value="${locations[0]}" />
        <h4 id="panelTitle"><c:out value="${firstLoc.name}" /></h4>
        <img id="panelImage" src="/images/<c:out value='${firstLoc.image}'/>" alt="Location" />

        <div class="panel-body">
            <p id="panelDesc"><c:out value="${firstLoc.description}" /></p>
            <label>POSSIBLE REWARD</label>
            <div class="rewards-row" id="rewardsRow">
                <img class="reward-icon" src="/images/coin.png" alt="">
                <span id="rewardRange">${firstLoc.rewardRange}</span>
            </div> 
 
           <form id="exploreForm" action="${pageContext.request.contextPath}/explore" method="post">
	            <input type="hidden" name="location" id="selectedLocation" value="" />
	            <button type="submit" id="exploreButton">Explore</button>
	        </form>
        </div>
    </section>
 
   <section class="log-panel">
	    <h5 class="log-title-small">📜 Ship's Log</h5>
	    <ul class="log-entries">
	        <c:choose>
	            <c:when test="${empty log}">
	                <li class="no-voyage">No voyages yet...</li>
	            </c:when>
	            <c:otherwise>
	                <c:forEach var="entry" items="${log}" varStatus="status">
	                    <c:if test="${status.index < 8}">
	                        <li class="${status.index == 0 ? 'new' : ''}"> 
	                            <span class="log-t"><c:out value="${entry.time}" /></span>
	                            <span class="log-name"><c:out value="${entry.location}" /></span>
	                            <span class="log-d ${entry.coins >= 0 ? 'gain' : 'loss'}">
	                                <c:out value="${entry.coins >= 0 ? '+' : ''}${entry.coins}" />
	                            </span>
	                        </li>
	                    </c:if>
	                </c:forEach>
	            </c:otherwise>
	        </c:choose>
	    </ul>
	</section>
 
    <div id="sailingModal">
        <div class="sailing-box">
            <div class="ocean-scene">
                <div class="s-moon"></div>
                <div class="s-moon-reflect"></div>
                <div class="s-boat">
                    <svg viewBox="0 0 140 100" width="160" xmlns="http://www.w3.org/2000/svg" overflow="visible">
                        <path d="M 15 62 Q 70 78 125 62 L 118 72 Q 70 86 22 72 Z" fill="#3a2a10" stroke="#c8a84b" stroke-width="1.2"/>
                        <path d="M 22 64 Q 70 76 118 64" fill="none" stroke="rgba(200,168,75,0.3)" stroke-width="0.8"/>
                        <rect x="30" y="56" width="80" height="8" rx="2" fill="#4a3618" stroke="#c8a84b" stroke-width="1"/>
                        <line x1="68" y1="10" x2="68" y2="58" stroke="#c8a84b" stroke-width="2" stroke-linecap="round"/>
                        <line x1="68" y1="55" x2="100" y2="60" stroke="#9a7a38" stroke-width="1.2" stroke-linecap="round"/>
                        <path class="sail-main" d="M 68 13 L 68 54 L 100 46 Z" fill="rgba(232,212,154,0.88)" stroke="#c8a84b" stroke-width="0.8"/>
                        <line x1="68" y1="25" x2="92" y2="32" stroke="rgba(160,130,70,0.4)" stroke-width="0.5"/>
                        <line x1="68" y1="38" x2="96" y2="40" stroke="rgba(160,130,70,0.4)" stroke-width="0.5"/>
                        <path d="M 68 18 L 50 56 L 68 54 Z" fill="rgba(210,190,130,0.7)" stroke="#c8a84b" stroke-width="0.6"/>
                        <g class="s-flag" transform="translate(68, 10)">
                            <rect x="0" y="-8" width="18" height="11" rx="1" fill="#1a1208" stroke="#c8a84b" stroke-width="0.8"/>
                            <text x="2" y="1" font-size="8" fill="#c8a84b">☠</text>
                        </g>
                        <rect x="90" y="62" width="10" height="6" rx="1" fill="#2a1e0a" stroke="rgba(200,168,75,0.4)" stroke-width="0.6"/>
                        <circle cx="32" cy="56" r="4" fill="#f0d060" opacity="0.85"/>
                        <circle cx="32" cy="56" r="4" fill="none" stroke="#c8a84b" stroke-width="0.8"/>
                        <line x1="32" y1="52" x2="32" y2="49" stroke="#c8a84b" stroke-width="0.8"/>
                        <circle cx="32" cy="56" r="9" fill="rgba(240,208,80,0.12)"/>
                    </svg>
                </div>
                <div class="s-ocean">
                    <svg class="s-wave1" viewBox="0 0 720 64" preserveAspectRatio="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M0 32 C60 16 120 48 180 32 C240 16 300 48 360 32 C420 16 480 48 540 32 C600 16 660 48 720 32 L720 64 L0 64 Z" fill="#0d2a44"/>
                    </svg>
                    <svg class="s-wave2" viewBox="0 0 720 64" preserveAspectRatio="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M0 38 C80 22 160 54 240 38 C320 22 400 54 480 38 C560 22 640 54 720 38 L720 64 L0 64 Z" fill="#0a2038"/>
                    </svg>
                    <div class="s-foam"></div>
                    <div class="s-foam"></div>
                    <div class="s-foam"></div>
                    <div class="s-foam"></div>
                    <div class="s-foam"></div>
                </div>
            </div>
            <div class="sailing-label" id="sailingLabel">Setting Sail</div>
            <div class="sailing-dots">
                <span></span><span></span><span></span>
            </div>
        </div>
    </div>
 
    <c:if test="${not empty lastCoinsChange}">
    <c:set var="isGain" value="${lastCoinsChange >= 0}" />
    
    <section id="resultModal" class="show">
        <div class="result-box ${isGain ? 'gain' : 'loss'}">
            <img class="result-img" src="/images/${isGain ? 'cheer' : 'cry'}.png" alt="" />
            <div class="result-body">
                <h6>${isGain ? '⚓ TREASURE FOUND' : '💀 ILL FORTUNE'}</h6>
                <div class="result-coins-change-row">
                    <img class="result-coin-icon" src="/images/coin.png" alt="">
                    <div class="result-coins-change">${isGain ? '+' : ''}${lastCoinsChange}</div>
                </div>
                <span id="resultQuote" class="result-quote-text"></span>
                <button id="resultCloseBtn">CONTINUE SAILING</button>
            </div>
        </div>
    </section>
     
    </c:if>
    <c:if test="${empty lastCoinsChange}">
    <section id="resultModal">
        <div class="result-box">
            <img class="result-img" src="" alt="" />
            <div class="result-body">
                <h6></h6>
                <div class="result-coins-change-row">
                    <img class="result-coin-icon" src="/images/coin.png" alt="">
                    <div class="result-coins-change"></div>
                </div>
                <span id="resultQuote"></span>
                <button id="resultCloseBtn">CONTINUE SAILING</button>
            </div>
        </div>
    </section>
    </c:if>
  
    <div id="server-data"
         data-marooned-threshold="${maroonedThreshold}"
         style="display:none">
         <c:forEach var="loc" items="${locations}">
            <span class="loc-data"
                  data-default-location="${locations[0].key}"
                  data-key="<c:out value='${loc.key}'/>"
                  data-name="<c:out value='${loc.name}'/>"
                  data-desc="<c:out value='${loc.description}'/>" 
                  data-image="<c:out value='${loc.image}'/>"
                  data-range="<c:out value='${loc.rewardRange}'/>"
                  data-button="<c:out value='${loc.buttonText}'/>" >
            </span>
        </c:forEach>
    </div>


    <c:if test="${not empty lastCoinsChange}">
        <span id="flash-data"  
            data-change="${lastCoinsChange}"
            style="display:none">
        </span>
    </c:if>
    
    
    <script src="/js/app.js"></script>

</body>
</html>
