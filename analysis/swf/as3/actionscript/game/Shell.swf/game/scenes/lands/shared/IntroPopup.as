package game.scenes.lands.shared
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.scenes.map.map.Map;
   import game.scenes.virusHunter.joesCondo.util.SimpleUtils;
   import game.ui.hud.HudPopBrowser;
   import game.ui.popup.Popup;
   
   public class IntroPopup extends Popup
   {
      
      private var content:MovieClip;
      
      private var btnStart:Entity;
      
      private var btnTour:Entity;
      
      private var btnExit:Entity;
      
      private var isMember:Boolean;
      
      public function IntroPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         darkenBackground = true;
         groupPrefix = "scenes/lands/shared/";
         super.screenAsset = "introPopup.swf";
         super.init(container);
         load();
      }
      
      override public function loaded() : void
      {
         super.preparePopup();
         this.content = this.screen.content;
         isMember = super.shellApi.profileManager.active.isMember;
         this.btnExit = SimpleUtils.makeUIBtn(this.content.btnExit,this.onClickExit,this);
         super.shellApi.track("IntroPopup","Impression","TechnicalDifficulties","Realms");
         super.groupReady();
      }
      
      public function onClickStart(e:Entity) : void
      {
         super.shellApi.track("IntroPopup","Started",null,"Realms");
         this.close(true);
      }
      
      override public function close(removeOnClose:Boolean = true, onClosedHandler:Function = null) : void
      {
         remove();
         super.shellApi.defaultCursor = "navigationArrow";
      }
      
      private function onClickExit(e:Entity) : void
      {
         shellApi.loadScene(Map);
      }
      
      private function onClickMembership(e:Entity) : void
      {
         super.shellApi.track("IntroPopup","Clicked Membership","Realms");
         HudPopBrowser.buyMembership();
      }
   }
}

