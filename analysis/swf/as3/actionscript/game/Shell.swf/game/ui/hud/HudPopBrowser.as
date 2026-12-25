package game.ui.hud
{
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.net.SharedObject;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import game.components.entity.Sleep;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.data.profile.ProfileData;
   import game.managers.LanguageManager;
   import game.proxy.ITrackingManager;
   import game.proxy.TrackingManager;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.scene.template.ads.AdInteriorScene;
   import game.scenes.lands.lab1.Lab1;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   
   public class HudPopBrowser extends Hud
   {
      
      private static const GO_TO_FRIENDS:String = "go to Friends?";
      
      private static const GO_TO_REALMS:String = "\rleave this island and\rgo to Poptropica Realms?";
      
      private static const GO_TO_SAVE:String = "save?";
      
      private static const GO_TO_REALMS_REGISTER:String = "To enter Poptropica Realms\ryou must save your game.\r";
      
      private const REGISTER_FOR_RELAMS:String = "RegisterForRealms";
      
      private var _flashBulbEntity:Entity;
      
      public function HudPopBrowser(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      public static function buyMembership(query:String = null) : void
      {
         var path:String = "/store/buy-membership.html";
         if(query && query != "")
         {
            path += "?" + query;
         }
         navigateToURL(new URLRequest(path),"_blank");
      }
      
      private function goToTravelMap() : void
      {
         super.shellApi.loadScene(shellApi.sceneManager.gameData.mapClass);
      }
      
      override protected function createRealmsButton(btnClip:MovieClip, index:int, name:String, startSpatial:Spatial) : void
      {
         btnClip.x = startSpatial.x - (80 * 6 - 10);
         _friendsBtn = createHudButton(btnClip,index++,name,startSpatial,onRealmsClick);
      }
      
      private function onRealmsClick(btn:Entity = null) : void
      {
         this.openRealms();
      }
      
      public function openRealms() : void
      {
         var text:String = null;
         if(!shellApi.profileManager.active.isGuest)
         {
            text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.hud.realms","Are you sure you want to " + "\rleave this island and\rgo to Poptropica Realms?");
         }
         else
         {
            text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.hud.realms","To enter Poptropica Realms\ryou must save your game.\r" + "Are you sure you want to " + "save?");
         }
         createHudDialogBox(1,text,goToRealms);
      }
      
      private function goToRealms() : void
      {
         var charLSO:SharedObject = null;
         var siteProxy:DataStoreProxyPopBrowser = null;
         if(!shellApi.profileManager.active.isGuest)
         {
            shellApi.track("Realms" + "Opened",null,null,"uiEvent");
            shellApi.loadScene(Lab1,2100,1000);
            charLSO = ProxyUtils.as2lso;
            charLSO.data.last_room = "Lab1";
            charLSO.data.last_island = "Lands";
            charLSO.flush();
         }
         else
         {
            siteProxy = shellApi.siteProxy as DataStoreProxyPopBrowser;
            siteProxy.outboundToken.oldLogin = shellApi.profileManager.active.login;
            siteProxy.loadAS2Section("gameplay","Lands","RedirectToRegistration");
         }
      }
      
      override protected function goToFriends() : void
      {
         if(!shellApi.profileManager.active.isGuest)
         {
            shellApi.track("Friends" + "Opened",null,null,"uiEvent");
         }
         (shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section("friendshub","");
      }
      
      override protected function openStore() : void
      {
         shellApi.track("Store" + "Opened",null,null,"uiEvent");
         if(PlatformUtils.inBrowser)
         {
            (shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section("stats","");
         }
         else
         {
            super.shellApi.loadScene(shellApi.sceneManager.gameData.storeClass);
         }
      }
      
      override protected function goToHome() : void
      {
         var profile:ProfileData = shellApi.profileManager.active;
         var profileIsland:String = profile.island;
         var curIsland:String = shellApi.island;
         if(curIsland)
         {
            if("hub" != curIsland)
            {
               profile.previousIsland = curIsland;
            }
         }
         super.shellApi.loadScene(shellApi.sceneManager.gameData.homeClass);
      }
      
      override protected function setupSaveButton(btnClip:MovieClip) : void
      {
         if(shellApi.profileManager.active.isGuest && !(this.shellApi.currentScene is AdInteriorScene))
         {
            btnClip.x += super.shellApi.viewportDeltaX;
            _saveBtn = ButtonCreator.createButtonEntity(btnClip,this,onSaveClick);
            _saveBtn.name = "Save" + "_button";
         }
         else
         {
            super.removeClip(btnClip);
         }
      }
      
      private function onSaveClick(btn:Entity) : void
      {
         var trackingManager:TrackingManager = shellApi.getManager(ITrackingManager) as TrackingManager;
         if(trackingManager)
         {
            trackingManager.trackEvent("uiEvent",{
               "cluster":shellApi.island,
               "choice":"Click Save"
            });
         }
         showRegistrationForm();
      }
      
      public function showRegistrationForm() : void
      {
         var siteProxy:DataStoreProxyPopBrowser = shellApi.siteProxy as DataStoreProxyPopBrowser;
         siteProxy.outboundToken.oldLogin = shellApi.profileManager.active.login;
         siteProxy.loadAS2Section("popup","register");
      }
      
      override protected function setupPhotoIcon(clip:MovieClip) : void
      {
         clip.x -= 80;
         _flashBulbEntity = EntityUtils.createSpatialEntity(this,clip);
         _flashBulbEntity.add(new Sleep(true,true));
         TimelineUtils.convertClip(clip.flashAnim,this,_flashBulbEntity,null,false);
      }
      
      override public function showPhotoNotification(callback:Function = null) : void
      {
         if(callback != null)
         {
            photoNotificationCompleted.addOnce(callback);
         }
         this.slideCameraIn(true);
      }
      
      private function slideCameraIn(slideIn:Boolean = true) : void
      {
         var destX:Number = NaN;
         var spatial:Spatial = _flashBulbEntity.get(Spatial);
         if(spatial != null)
         {
            destX = spatial.x + (slideIn ? 1 : -1) * 80;
            if(slideIn)
            {
               (_flashBulbEntity.get(Sleep) as Sleep).sleeping = false;
               TweenUtils.entityTo(_flashBulbEntity,Spatial,0.25,{
                  "x":destX,
                  "onComplete":activateStrobeFlash
               });
            }
            else
            {
               TweenUtils.entityTo(_flashBulbEntity,Spatial,0.25,{
                  "x":destX,
                  "onComplete":onPhotoNotificationComplete
               });
            }
         }
      }
      
      public function activateStrobeFlash() : void
      {
         AudioUtils.play(this,"effects/camera_01.mp3");
         var tl:Timeline = _flashBulbEntity.get(Timeline) as Timeline;
         tl.gotoAndPlay("home");
         TimelineUtils.onLabel(_flashBulbEntity,"pop",strobePop);
         TimelineUtils.onLabel(_flashBulbEntity,"maxed",whitenScreen);
      }
      
      private function strobePop() : void
      {
         AudioUtils.play(this,"effects/small_pow_05.mp3");
      }
      
      private function whitenScreen() : void
      {
         var whiteRect:Sprite = new Sprite();
         whiteRect.name = "whiteRect";
         with(whiteRect.graphics)
         {
            beginFill(16777215);
            drawRect(0,0,shellApi.viewportWidth,shellApi.viewportHeight);
         }
         screen.addChild(whiteRect);
         TweenMax.to(whiteRect,1.125,{
            "alpha":0,
            "onComplete":requestPhotoSpin
         });
      }
      
      private function rewindFlash() : void
      {
         (_flashBulbEntity.get(Timeline) as Timeline).gotoAndStop("home");
      }
      
      private function requestPhotoSpin() : void
      {
         var whiteRect:DisplayObject = null;
         if(screen != null)
         {
            whiteRect = screen.getChildByName("whiteRect");
            if(whiteRect != null)
            {
               screen.removeChild(whiteRect);
            }
         }
         slideCameraIn(false);
      }
      
      private function onPhotoNotificationComplete() : void
      {
         (_flashBulbEntity.get(Sleep) as Sleep).sleeping = true;
         photoNotificationCompleted.dispatch();
      }
   }
}

