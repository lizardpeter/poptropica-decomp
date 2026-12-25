package com.poptropica.shells.browser.steps
{
   import com.poptropica.AppConfig;
   import flash.net.SharedObject;
   import game.data.PlayerLocation;
   import game.data.character.LookConverter;
   import game.data.character.part.PartKeyLibrary;
   import game.data.profile.ProfileData;
   import game.managers.ProfileManager;
   import game.managers.ads.AdManager;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.util.ProxyUtils;
   import game.util.TribeUtils;
   
   public class BrowserStepSyncProfileFromLSO extends ShellStep
   {
      
      public function BrowserStepSyncProfileFromLSO()
      {
         super();
         stepDescription = "Gathering local profile data";
      }
      
      override protected function build() : void
      {
         if(shellApi.networkAvailable() && AppConfig.retrieveFromExternal)
         {
            trace("BrowserShell :: BrowserStepSyncProfileFromLSO :: network IS available, sync profile from as2LSO.");
            syncActiveProfileFromLSO(shellApi.profileManager,shellApi.adManager as AdManager,(shellApi.siteProxy as DataStoreProxyPopBrowser).partKeyLibrary);
            shellApi.profileManager.save();
         }
         else
         {
            trace("BrowserShell :: BrowserStepSyncProfileFromLSO :: network NOT available, skip profile sync from as2LSO.");
         }
         built();
      }
      
      private function syncActiveProfileFromLSO(profileManager:ProfileManager, adManager:AdManager, partKeyLibrary:PartKeyLibrary) : void
      {
         var lookConverter:LookConverter = null;
         var tribeObj:Object = null;
         var tribeServerIndex:int = 0;
         var item:Number = NaN;
         var charLSO:SharedObject = ProxyUtils.as2lso;
         var transitTokenLSO:SharedObject = ProxyUtils.getAS2LSO("TransitToken");
         var profile:ProfileData = profileManager.active;
         profile.avatarFirstName = charLSO.data.firstName;
         profile.avatarLastName = charLSO.data.lastName;
         profile.age = charLSO.data.age;
         profile.gender = charLSO.data.gender == 0 ? "female" : "male";
         profile.isGuest = !charLSO.data.Registred;
         profile.pass_hash = transitTokenLSO.data.pass_hash;
         profile.dbid = transitTokenLSO.data.dbid;
         syncScores(charLSO.data,profile);
         analyzeOrigin(charLSO.data,transitTokenLSO.data,profile);
         if(transitTokenLSO.data.look != null)
         {
            lookConverter = new LookConverter();
            profile.look = lookConverter.playerLookFromLookString(shellApi,transitTokenLSO.data.look,null,partKeyLibrary,profile);
            trace("AS3Embassy :: restoring player look from lso : " + profile.look);
         }
         if(charLSO.data.userData != null)
         {
            tribeObj = charLSO.data.userData["Tribe"];
            trace("BrowserStepSyncProfileFromLSO :: Tribe Obj : " + tribeObj);
            if(tribeObj != null)
            {
               tribeServerIndex = int(tribeObj);
               if(!isNaN(tribeServerIndex))
               {
                  profile.tribeData = TribeUtils.getTribeDataByIndex(tribeServerIndex);
               }
            }
            for(var p:String in charLSO.data.userData)
            {
               if("Tribe" != p)
               {
                  profile.userFields[p] = charLSO.data.userData[p];
               }
            }
            if(charLSO.data.userData.hasOwnProperty("specialAbilities"))
            {
               if(charLSO.data.userData.specialAbilities is Array)
               {
                  profile.specialAbilities = charLSO.data.userData.specialAbilities.concat();
               }
            }
         }
         if(charLSO.data.inventory != null)
         {
            if(charLSO.data.inventory.Store != null)
            {
               if(profile.items["store"] == null)
               {
                  profile.items["store"] = [];
               }
               for each(item in charLSO.data.inventory.Store)
               {
                  if(profile.items["store"].indexOf(item) < 0)
                  {
                     profile.items["store"].push(item);
                  }
               }
            }
            if(charLSO.data.inventory.Early != null)
            {
               if(adManager != null)
               {
                  adManager.AddCampaignCardsToProfile(charLSO.data.inventory.Early,charLSO.data.currentcampaigns);
               }
            }
         }
      }
      
      private function syncScores(data:Object, profile:ProfileData) : void
      {
         var gameName:String = null;
         var gameNames:Array = [];
         for(var p:String in data)
         {
            if("Score" == p.slice(-5))
            {
               gameNames.push(p.slice(0,-5));
            }
         }
         while(gameNames.length)
         {
            gameName = gameNames.pop();
            profile.scores[gameName] = {
               "score":data[gameName + "Score"],
               "wins":data[gameName + "Wins"],
               "losses":data[gameName + "Losses"]
            };
         }
      }
      
      private function analyzeOrigin(char:Object, token:Object, profile:ProfileData) : void
      {
         var islandName:String = null;
         var sceneName:String = null;
         if(!(char.last_island && char.last_room))
         {
            return;
         }
         var firstChar:Number = (char.last_island as String).charCodeAt(0);
         var firstLetterIsUppercase:Boolean = 64 < firstChar && firstChar < 91;
         var islandNameStyleIsAS2:Boolean = (char.last_island as String).slice(-4) == "_as3" || firstLetterIsUppercase;
         var fromAS2:Boolean = islandNameStyleIsAS2 ? (char.last_island as String).slice(-4) != "_as3" : ProxyUtils.isAS2Island(char.last_island);
         trace("\n><><><><><><><><><><><><><><><    CHAR");
         trace(" last_room",char.last_room);
         trace(" last_island",char.last_island,"AS" + (fromAS2 ? "2" : "3"));
         trace(" r2g",char.r2g);
         trace("><><><><><><><><><><><><><><><    TOKEN");
         trace(" prevSection",token.prevSection);
         trace(" prevIsland",token.prevIsland);
         trace(" prevScene",token.prevScene);
         trace(" nextSection",token.nextSection);
         trace(" nextIsland",token.nextIsland);
         trace(" nextScene",token.nextScene);
         trace(" punched",token.punched);
         trace("><><><><><><><><><><><><><><><    PROFILE");
         trace(" previousIsle",profile.previousIsland);
         trace("><><><><><><><><><><><><><><><");
         if(fromAS2)
         {
            if("Hub" != char.last_island)
            {
               if("Home" != char.last_island)
               {
                  if("Home" != char.last_room)
                  {
                     profile.previousIsland = ["pop://gameplay",char.last_island,char.last_room,char.last_x,char.last_y].join("/");
                     profile.lastScene[char.last_island] = PlayerLocation.instanceFromPopURL(profile.previousIsland);
                  }
               }
            }
         }
         else
         {
            islandName = islandNameStyleIsAS2 ? ProxyUtils.convertIslandFromServerFormat(char.last_island) : char.last_island;
            profile.previousIsland = islandName;
            sceneName = char.last_room;
            if(sceneName.indexOf(".") == -1)
            {
               sceneName = ProxyUtils.getSceneClassName(sceneName,islandName);
            }
            profile.lastScene[islandName] = PlayerLocation.instanceFromInitializer({
               "type":2,
               "island":islandName,
               "scene":sceneName,
               "locX":char.last_x,
               "locY":char.last_y
            });
         }
         trace("your previous island has been set to",profile.previousIsland);
      }
   }
}

