package game.ui.settings
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.systems.AudioSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.TextFormat;
   import game.components.ui.Button;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.dlc.TransactionRequestData;
   import game.managers.LanguageManager;
   import game.ui.elements.ConfirmationDialogBox;
   import game.ui.elements.ProgressBox;
   import game.ui.hud.Hud;
   import game.ui.popup.Popup;
   import game.util.ClassUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.TextUtils;
   import game.util.Utils;
   
   public class SettingsPopup extends Popup
   {
      
      public static const GROUP_ID:String = "settings_panel";
      
      private static const RESTORE_PURCHASE_ID:String = "restore_purchase";
      
      private static const DIALOG_SPEED_CHANGED:String = "DialogSpeedChanged";
      
      private static const GRAPHICS_QUALITY_CHANGED:String = "GraphicsQualityChanged";
      
      private var debugUnlockCombo:Array = [1,2,3,4];
      
      private var debugUnlockIndex:int = 0;
      
      private var _musicOnButton:Entity;
      
      private var _musicOffButton:Entity;
      
      private var _sfxOnButton:Entity;
      
      private var _sfxOffButton:Entity;
      
      private var _dialogSlowButton:Entity;
      
      private var _dialogMedButton:Entity;
      
      private var _dialogFastButton:Entity;
      
      private var _qualityLowButton:Entity;
      
      private var _qualityMedButton:Entity;
      
      private var _qualityHighButton:Entity;
      
      private var _dialogHilite:MovieClip;
      
      private var _qualityHilite:MovieClip;
      
      private var _logoutButton:Entity;
      
      private var _restoreButton:Entity;
      
      private var _accountButton:Entity;
      
      private var _helpButton:Entity;
      
      private var _audioSystem:AudioSystem;
      
      private var _newQuality:int;
      
      public function SettingsPopup(param1:DisplayObjectContainer = null)
      {
         super(param1);
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         this.groupPrefix = "ui/settings/";
         this.screenAsset = "settingsPanel.swf";
         this.id = "settings_panel";
         super.init(param1);
         this.load();
      }
      
      override public function destroy() : void
      {
         super.shellApi.setGeneralSettings();
         super.destroy();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this.loadCloseButton("topRight",0,0,false,this.screen);
         this.screen.x = this.shellApi.viewportWidth * 0.5 - this.screen.width * 0.5;
         this.screen.y = this.shellApi.viewportHeight * 0.5 - this.screen.height * 0.5;
         this._audioSystem = this.getSystem(AudioSystem) as AudioSystem;
         this.setupDebugModeUnlock();
         TextUtils.refreshText(this.screen["settings"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.settings","Settings");
         TextUtils.refreshText(this.screen["loggedIn"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.loggedIn","Logged in as");
         if(this.shellApi.profileManager.active.avatarFirstName)
         {
            this.screen["avatarName"].text = this.shellApi.profileManager.active.avatarFirstName + " " + this.shellApi.profileManager.active.avatarLastName;
         }
         this.screen["buildInfo"].text = AppConfig.appVersionString;
         this.setupSounds();
         this.setupDialog();
         this.setupQuality();
         this.setupLogOut();
         this.setupRestorePurchases();
         this.setupAccountSettings();
         this.setupHelp();
      }
      
      private function setupDebugModeUnlock() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Number = NaN;
         if(!AppConfig.debug)
         {
            _loc2_ = 80;
            _loc1_ = _loc2_ / 2;
            this.createSquareDebugButton(_loc1_,_loc1_,_loc2_,1);
            this.createSquareDebugButton(this.shellApi.viewportWidth - _loc1_,_loc1_,_loc2_,2);
            this.createSquareDebugButton(this.shellApi.viewportWidth - _loc1_,this.shellApi.viewportHeight - _loc1_,_loc2_,3);
            this.createSquareDebugButton(_loc1_,this.shellApi.viewportHeight - _loc1_,_loc2_,4);
         }
      }
      
      private function createSquareDebugButton(param1:Number, param2:Number, param3:Number, param4:int) : void
      {
         var _loc5_:MovieClip = new MovieClip();
         _loc5_.graphics.beginFill(6684672,0);
         _loc5_.graphics.drawRect(-param3 / 2,-param3 / 2,param3,param3);
         _loc5_.graphics.endFill();
         _loc5_.x = param1;
         _loc5_.y = param2;
         this.groupContainer.addChild(_loc5_);
         var _loc6_:Entity = ButtonCreator.createButtonEntity(_loc5_,this,onDebugButtonClicked);
         ToolTipCreator.removeFromEntity(_loc6_);
         Button(_loc6_.get(Button)).value = param4;
      }
      
      private function onDebugButtonClicked(param1:Entity) : void
      {
         if(!AppConfig.debug)
         {
            this.checkDebugIndex(Button(param1.get(Button)).value);
         }
      }
      
      private function checkDebugIndex(param1:int) : void
      {
         trace("SettingsPopup :: Debug Unlock Step =",param1,"/ 4");
         if(param1 == this.debugUnlockCombo[this.debugUnlockIndex])
         {
            ++this.debugUnlockIndex;
            if(this.debugUnlockIndex == this.debugUnlockCombo.length)
            {
               this.debugUnlockIndex = 0;
               AppConfig.debug = true;
               trace("SettingsPopup :: Debug Mode Unlocked");
               this.shellApi.triggerEvent("debug_mode_unlocked");
            }
         }
         else
         {
            this.debugUnlockIndex = 0;
            if(param1 == 1)
            {
               this.checkDebugIndex(param1);
            }
         }
      }
      
      private function setupSounds() : void
      {
         TextUtils.refreshText(this.screen["sounds"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.sounds","Sounds");
         TextUtils.refreshText(this.screen["music"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.music","Music");
         TextUtils.refreshText(this.screen["effects"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.effects","Effects");
         this._musicOnButton = ButtonCreator.createButtonEntity(this.screen["musicOn"],this,Command.create(this.onMusicClicked,false));
         this._musicOffButton = ButtonCreator.createButtonEntity(this.screen["musicOff"],this,Command.create(this.onMusicClicked,true));
         var _loc1_:Number = this._audioSystem.getVolume("music");
         if(_loc1_ == 0)
         {
            this._musicOnButton.get(Display).visible = false;
         }
         else
         {
            this._musicOffButton.get(Display).visible = false;
         }
         this._sfxOnButton = ButtonCreator.createButtonEntity(this.screen["soundfxOn"],this,Command.create(this.onEffectsClicked,false));
         this._sfxOffButton = ButtonCreator.createButtonEntity(this.screen["soundfxOff"],this,Command.create(this.onEffectsClicked,true));
         _loc1_ = this._audioSystem.getVolume("effects");
         if(_loc1_ == 0)
         {
            this._sfxOnButton.get(Display).visible = false;
         }
         else
         {
            this._sfxOffButton.get(Display).visible = false;
         }
      }
      
      private function setupDialog() : void
      {
         TextUtils.refreshText(this.screen["dialog"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.dialog","Dialog Speed");
         TextUtils.refreshText(this.screen["slow"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.slow","Slow");
         TextUtils.refreshText(this.screen["medium"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.medium","Medium");
         TextUtils.refreshText(this.screen["fast"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.fast","Fast");
         this._dialogSlowButton = ButtonCreator.createButtonEntity(this.screen["dialogSlow"],this,Command.create(this.onDialogClicked,"slow"));
         this._dialogMedButton = ButtonCreator.createButtonEntity(this.screen["dialogMed"],this,Command.create(this.onDialogClicked,"med"));
         this._dialogFastButton = ButtonCreator.createButtonEntity(this.screen["dialogFast"],this,Command.create(this.onDialogClicked,"fast"));
         var _loc1_:Number = shellApi.profileManager.active.dialogSpeed;
         if(isNaN(_loc1_))
         {
            _loc1_ = 2;
         }
         var _loc2_:Number = Utils.toDecimal(_loc1_,0.5,3);
         _dialogHilite = this.screen["dialogHilite"];
         _dialogHilite.mouseEnabled = false;
         if(_loc2_ <= 0.33)
         {
            _dialogHilite.x = this._dialogFastButton.get(Spatial).x;
         }
         else if(_loc2_ <= 0.66)
         {
            _dialogHilite.x = this._dialogMedButton.get(Spatial).x;
         }
         else
         {
            _dialogHilite.x = this._dialogSlowButton.get(Spatial).x;
         }
      }
      
      private function setupQuality() : void
      {
         TextUtils.refreshText(this.screen["quality"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.quality","Graphics Quality");
         TextUtils.refreshText(this.screen["lowq"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.lowq","Low");
         TextUtils.refreshText(this.screen["mediumq"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.mediumq","Medium");
         TextUtils.refreshText(this.screen["highq"]).text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.highq","High");
         this._qualityLowButton = ButtonCreator.createButtonEntity(this.screen["qualityLow"],this,Command.create(this.onQualityClicked,"low"));
         this._qualityMedButton = ButtonCreator.createButtonEntity(this.screen["qualityMed"],this,Command.create(this.onQualityClicked,"med"));
         this._qualityHighButton = ButtonCreator.createButtonEntity(this.screen["qualityHigh"],this,Command.create(this.onQualityClicked,"high"));
         var _loc1_:Number = shellApi.profileManager.active.qualityOverride;
         if(isNaN(_loc1_) || _loc1_ < 0)
         {
            _loc1_ = PerformanceUtils.qualityLevel;
         }
         var _loc2_:Number = Utils.toDecimal(_loc1_,AppConfig.minimumQuality,100);
         _qualityHilite = this.screen["qualityHilite"];
         _qualityHilite.mouseEnabled = false;
         if(_loc2_ <= 0.33)
         {
            _qualityHilite.x = this._qualityLowButton.get(Spatial).x;
         }
         else if(_loc2_ <= 0.66)
         {
            _qualityHilite.x = this._qualityMedButton.get(Spatial).x;
         }
         else
         {
            _qualityHilite.x = this._qualityHighButton.get(Spatial).x;
         }
      }
      
      private function setupLogOut() : void
      {
         if(!PlatformUtils.isMobileOS)
         {
            this.screen.removeChild(this.screen["logOutButton"]);
            return;
         }
         _logoutButton = ButtonCreator.createButtonEntity(this.screen["logOutButton"],this,this.onLogOutClicked);
         var _loc1_:String = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.logOut","Log Out");
         ButtonCreator.addLabel(this.screen["logOutButton"],_loc1_,new TextFormat("CreativeBlock BB",17,16777215),"centered");
      }
      
      private function setupRestorePurchases() : void
      {
         if(!PlatformUtils.isMobileOS || !AppConfig.iapOn)
         {
            this.screen.removeChild(this.screen["restorePurchasesButton"]);
            return;
         }
         _restoreButton = ButtonCreator.createButtonEntity(this.screen["restorePurchasesButton"],this,this.onRestorePurchasesClicked);
         var _loc1_:String = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.restorePurchases","Restore Purchases");
         ButtonCreator.addLabel(this.screen["restorePurchasesButton"],_loc1_,new TextFormat("CreativeBlock BB",17,16777215),"centered");
      }
      
      private function setupAccountSettings() : void
      {
         if(PlatformUtils.isMobileOS)
         {
            this.screen.removeChild(this.screen["accountSettingsButton"]);
            return;
         }
         _accountButton = ButtonCreator.createButtonEntity(this.screen["accountSettingsButton"],this,this.onAccountSettingsClicked);
         var _loc1_:String = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.accountSettings","Account Settings");
         ButtonCreator.addLabel(this.screen["accountSettingsButton"],_loc1_,new TextFormat("CreativeBlock BB",17,16777215),"centered");
      }
      
      private function setupHelp() : void
      {
         _helpButton = ButtonCreator.createButtonEntity(this.screen["helpButton"],this,this.onHelpClicked);
         var _loc1_:String = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.help","Help & Support");
         ButtonCreator.addLabel(this.screen["helpButton"],_loc1_,new TextFormat("CreativeBlock BB",17,16777215),"centered");
      }
      
      private function onMusicClicked(param1:Entity, param2:Boolean) : void
      {
         var _loc3_:Number = NaN;
         this.playClick();
         if(param2)
         {
            _loc3_ = 0.5;
            _musicOnButton.get(Display).visible = true;
            _musicOffButton.get(Display).visible = false;
         }
         else
         {
            _loc3_ = 0;
            _musicOnButton.get(Display).visible = false;
            _musicOffButton.get(Display).visible = true;
         }
         this._audioSystem.setVolume(_loc3_,"music");
         this._audioSystem.setVolume(_loc3_,"ambient");
         this.shellApi.profileManager.active.musicVolume = _loc3_;
         this.shellApi.profileManager.active.ambientVolume = _loc3_;
      }
      
      private function onEffectsClicked(param1:Entity, param2:Boolean) : void
      {
         var _loc3_:Number = NaN;
         this.playClick();
         if(param2)
         {
            _loc3_ = 0.5;
            _sfxOnButton.get(Display).visible = true;
            _sfxOffButton.get(Display).visible = false;
         }
         else
         {
            _loc3_ = 0;
            _sfxOnButton.get(Display).visible = false;
            _sfxOffButton.get(Display).visible = true;
         }
         this._audioSystem.setVolume(_loc3_,"effects");
         this.shellApi.profileManager.active.effectsVolume = _loc3_;
      }
      
      private function onDialogClicked(param1:Entity, param2:String) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         this.playClick();
         switch(param2)
         {
            case "slow":
               _loc4_ = 1;
               _loc3_ = 3;
               _dialogHilite.x = this._dialogSlowButton.get(Spatial).x;
               break;
            case "med":
               _loc4_ = 0.5;
               _loc3_ = Utils.fromDecimal(_loc4_,0.5,3);
               _dialogHilite.x = this._dialogMedButton.get(Spatial).x;
               break;
            case "fast":
               _loc4_ = 0;
               _loc3_ = 0.5;
               _dialogHilite.x = this._dialogFastButton.get(Spatial).x;
         }
         if(this.shellApi.profileManager.active.dialogSpeed != _loc3_)
         {
            this.shellApi.profileManager.active.dialogSpeed = _loc3_;
            this.shellApi.track("DialogSpeedChanged",_loc4_,null,"uiEvent");
         }
      }
      
      private function onLogOutClicked(param1:Entity) : void
      {
         this.playClick();
         var _loc4_:String = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.logOutText","Are you sure you want to log out?");
         var _loc2_:Class = ClassUtils.getClassByName("game.scenes.start.startScreen.StartScreen");
         var _loc3_:ConfirmationDialogBox = new ConfirmationDialogBox(1,"\r" + _loc4_,Command.create(this.shellApi.loadScene,_loc2_),null,true,true);
         _loc3_.pauseParent = true;
         this.addChildGroup(_loc3_);
         _loc3_.init(this.groupContainer);
      }
      
      private function onHelpClicked(param1:Entity) : void
      {
         this.playClick();
         var _loc2_:String = this.shellApi.siteProxy.secureHost + "/Poptropica-FAQ.html?source=POP_text_Help_HomeNavTop-pop&medium=Text&campaign=POPHelp";
         navigateToURL(new URLRequest(_loc2_),"_blank");
      }
      
      private function onAccountSettingsClicked(param1:Entity) : void
      {
         this.playClick();
         this.close();
         var _loc3_:Popup = new AccountSettingsPopup();
         var _loc2_:Hud = Hud(super.getGroupById("hud"));
         _loc3_.popupRemoved.addOnce(_loc2_.closeSettings);
         _loc2_.addChildGroup(_loc3_);
         _loc3_.init(_loc2_.groupContainer);
         _loc2_.enableHUDButtons(false,true);
      }
      
      private function onQualityClicked(param1:Entity, param2:String) : void
      {
         var _loc3_:String = null;
         var _loc5_:String = null;
         var _loc4_:ConfirmationDialogBox = null;
         this.playClick();
         switch(param2)
         {
            case "low":
               _newQuality = AppConfig.minimumQuality;
               _qualityHilite.x = this._dialogSlowButton.get(Spatial).x;
               break;
            case "med":
               _newQuality = Utils.fromDecimal(0.5,AppConfig.minimumQuality,100);
               _newQuality = Math.round(_newQuality / 10) * 10;
               _qualityHilite.x = this._dialogMedButton.get(Spatial).x;
               break;
            case "high":
               _newQuality = 100;
               _qualityHilite.x = this._dialogFastButton.get(Spatial).x;
         }
         if(_newQuality != PerformanceUtils.qualityLevel)
         {
            _loc3_ = "Are you sure you\'d like to change your graphics quality?  This will require the current scene to reload.";
            _loc5_ = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.changeGraphicsQualityText",_loc3_);
            _loc4_ = new ConfirmationDialogBox(2,_loc5_,saveQualityChange,cancelQualityChange,false,true);
            _loc4_.pauseParent = true;
            this.addChildGroup(_loc4_);
            _loc4_.init(this.groupContainer);
         }
      }
      
      private function saveQualityChange() : void
      {
         PerformanceUtils.qualityLevel = _newQuality;
         PerformanceUtils.determineAndSetVectorQuality();
         PerformanceUtils.determineAndSetDefaultBitmapQuality();
         super.shellApi.profileManager.active.qualityOverride = _newQuality;
         super.shellApi.profileManager.save();
         super.shellApi.track("GraphicsQualityChanged",_newQuality,null,"uiEvent");
         var _loc2_:Spatial = this.shellApi.player.get(Spatial);
         var _loc3_:String = _loc2_.scaleX > 0 ? "left" : "right";
         var _loc1_:Class = ClassUtils.getClassByObject(this.shellApi.currentScene);
         this.shellApi.loadScene(_loc1_,_loc2_.x,_loc2_.y,_loc3_);
      }
      
      private function cancelQualityChange() : void
      {
         var _loc1_:Number = Utils.toDecimal(PerformanceUtils.qualityLevel,AppConfig.minimumQuality,100);
         if(_loc1_ <= 0.33)
         {
            _qualityHilite.x = this._qualityLowButton.get(Spatial).x;
         }
         else if(_loc1_ <= 0.66)
         {
            _qualityHilite.x = this._qualityMedButton.get(Spatial).x;
         }
         else
         {
            _qualityHilite.x = this._qualityHighButton.get(Spatial).x;
         }
      }
      
      private function onRestorePurchasesClicked(param1:Entity) : void
      {
         var _loc5_:* = null;
         var _loc2_:String = null;
         var _loc3_:String = null;
         this.playClick();
         var _loc4_:String = "Purchase Restore";
         if(shellApi.networkAvailable())
         {
            _loc2_ = "Please wait while your purchases restore...";
            _loc3_ = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.waitRestore",_loc2_);
            createRestoreDialogBox("waiting",_loc4_,_loc3_);
            shellApi.dlcManager.restoreAllPurchases(restoreComplete,restoreFailure);
         }
         else
         {
            _loc2_ = "You must be connected to the internet to restore purchases.";
            _loc3_ = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.settings.connectRestore",_loc2_);
            createRestoreDialogBox("none",_loc4_,_loc3_);
         }
      }
      
      private function createRestoreDialogBox(param1:String, param2:String, param3:String) : void
      {
         var _loc4_:ProgressBox = new ProgressBox(this.groupContainer);
         _loc4_.setup(param1,param2,param3,true,true);
         _loc4_.id = "restore_purchase";
         this.addChildGroup(_loc4_);
      }
      
      public function restoreComplete(param1:TransactionRequestData) : void
      {
         trace(this,"restoreComplete",param1.message);
         var _loc2_:ProgressBox = super.getGroupById("restore_purchase") as ProgressBox;
         _loc2_.message = param1.message;
         _loc2_.setState("none",true);
      }
      
      public function restoreFailure(param1:TransactionRequestData) : void
      {
         trace(this,"restoreFailure",param1.message);
         var _loc2_:ProgressBox = super.getGroupById("restore_purchase") as ProgressBox;
         _loc2_.message = param1.message;
         _loc2_.setState("none",true);
      }
   }
}

