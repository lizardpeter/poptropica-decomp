package game.scenes.examples.characterPopup
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.ui.TransitionData;
   import game.scene.template.CharacterGroup;
   import game.ui.popup.Popup;
   
   public class CharacterPopupScreen extends Popup
   {
      
      private var _player2:Entity;
      
      public function CharacterPopupScreen(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.config(null,null,true);
         super.groupPrefix = "scenes/examples/characterPopup/popup/";
         super.screenAsset = "characterPopupScreen.swf";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles([this.screenAsset,"npcs.xml"],false,true,this.loaded);
      }
      
      override public function loaded() : void
      {
         super.preparePopup();
         super.loadCloseButton();
         super.layout.centerUI(super.screen.content);
         var charGroup:CharacterGroup = new CharacterGroup();
         charGroup.setupGroup(this,super.screen,super.getData("npcs.xml"),allCharactersLoaded);
         _player2 = charGroup.createNpcPlayer(null,null,new Point(MovieClip(super.screen).width / 2,MovieClip(super.screen).height / 2));
      }
      
      private function allCharactersLoaded() : void
      {
         super.groupReady();
      }
   }
}

