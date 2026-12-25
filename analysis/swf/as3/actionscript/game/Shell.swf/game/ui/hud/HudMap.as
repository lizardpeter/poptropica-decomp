package game.ui.hud
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Sleep;
   import game.components.ui.Button;
   import game.components.ui.HUDIcon;
   import game.creators.ui.ButtonCreator;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.ui.elements.ConfirmationDialogBox;
   import game.ui.settings.SettingsPopup;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   
   public class HudMap extends Hud
   {
      
      public function HudMap(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function loaded() : void
      {
         super.setupScreen();
         initHud();
         super.groupReady();
      }
      
      override protected function initHud() : void
      {
         var topRowClip:MovieClip = screen.topRow as MovieClip;
         _topRow = EntityUtils.createSpatialEntity(this,topRowClip);
         topRowClip.removeChild(topRowClip.hudBtn);
         topRowClip.removeChild(topRowClip.realmsBtn);
         topRowClip.removeChild(topRowClip.friendsBtn);
         topRowClip.removeChild(topRowClip.costumizerBtn);
         topRowClip.removeChild(topRowClip.inventoryBtn);
         topRowClip.removeChild(topRowClip.mapBtn);
         topRowClip.removeChild(topRowClip.audioBtn);
         screen.removeChild(screen.bottomRow);
         screen.removeChild(screen.cameraIcon);
         _settingsBtn = createHudButton(topRowClip.settingsBtn,0,"Settings",null,onSettingsClick);
         var btnClip:MovieClip = topRowClip.storeBtn;
         btnClip.x = super.shellApi.viewportWidth - (80 / 2 + 10);
         _storeBtn = createHudButton(btnClip,0,"Store",null,onStoreClick);
         btnClip = topRowClip.homeBtn;
         btnClip.x = super.shellApi.viewportWidth - (80 * 1.5 + 10);
         _homeBtn = createHudButton(btnClip,0,"Home",null,onHomeClick);
         _background = new Entity();
         var bgClip:MovieClip = new MovieClip();
         bgClip.graphics.beginFill(0);
         bgClip.graphics.drawRect(0,0,shellApi.viewportWidth,shellApi.viewportHeight);
         bgClip.graphics.endFill();
         _backgroundTint = super.convertToBitmap(bgClip);
         bgClip.alpha = darkenAlpha;
         super.groupContainer.addChildAt(bgClip,0);
         _background.add(new Display(bgClip));
         bgClip.visible = false;
         var interaction:Interaction = InteractionCreator.addToEntity(_background,["click"],bgClip);
         interaction.click.add(onBGClicked);
         super.addEntity(_background);
      }
      
      override protected function createHudButton(displayObject:DisplayObjectContainer, index:int, name:String, startSpatial:Spatial, handler:Function = null, bitmap:Boolean = true) : Entity
      {
         var btnEntity:Entity = ButtonCreator.createButtonEntity(displayObject,this,handler,null,null,null,false,bitmap);
         btnEntity.name = name + "_button";
         btnEntity.add(new Sleep(false,true));
         btnEntity.add(new HUDIcon());
         _buttons.push(btnEntity);
         return btnEntity;
      }
      
      override public function enableHUDButtons(isEnable:Boolean = true, includeBG:Boolean = true, excludeButton:Entity = null) : void
      {
         var buttonEntity:Entity = null;
         var hudButton:HUDIcon = null;
         var i:int = 0;
         disableBottomBtns(!isEnable);
         if(includeBG && _background)
         {
            EntityUtils.getDisplayObject(_background).mouseEnabled = isEnable;
            hideDarken(isEnable);
         }
         for(i = 0; i < _buttons.length; )
         {
            buttonEntity = _buttons[i];
            if(buttonEntity != excludeButton)
            {
               hudButton = buttonEntity.get(HUDIcon);
               if(hudButton && !hudButton.disabled)
               {
                  Button(buttonEntity.get(Button)).isDisabled = !isEnable;
                  Interaction(buttonEntity.get(Interaction)).lock = !isEnable;
               }
            }
            i++;
         }
      }
      
      override protected function createHudDialogBox(numButtons:int = 2, dialogText:String = "", confirmHandler:Function = null, cancelHandler:Function = null, createClose:Boolean = true) : ConfirmationDialogBox
      {
         var dialogBox:ConfirmationDialogBox = this.parent.addChildGroup(new ConfirmationDialogBox(numButtons,dialogText,confirmHandler,cancelHandler,createClose)) as ConfirmationDialogBox;
         dialogBox.darkenBackground = false;
         dialogBox.pauseParent = true;
         dialogBox.popupRemoved.addOnce(enableHUDButtons);
         dialogBox.init(super.groupContainer);
         enableHUDButtons(false);
         return dialogBox;
      }
      
      override protected function onSettingsClick(btn:Entity) : void
      {
         if(!_settingsPanel)
         {
            super.playClick();
            shellApi.track("Settings" + "Opened",null,null,"uiEvent");
            _settingsPanel = new SettingsPopup();
            _settingsPanel.darkenBackground = false;
            _settingsPanel.pauseParent = true;
            _settingsPanel.popupRemoved.addOnce(super.closeSettings);
            this.parent.addChildGroup(_settingsPanel);
            _settingsPanel.init(super.groupContainer);
            enableHUDButtons(false,true,_settingsBtn);
         }
         else
         {
            super.playCancel();
            shellApi.track("Settings" + "Closed",null,null,"uiEvent");
            _settingsPanel.close();
         }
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
   }
}

