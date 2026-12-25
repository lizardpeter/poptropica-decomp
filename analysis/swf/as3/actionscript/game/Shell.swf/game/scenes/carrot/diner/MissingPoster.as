package game.scenes.carrot.diner
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.data.ui.TransitionData;
   import game.scene.template.CharacterGroup;
   import game.scenes.carrot.CarrotEvents;
   import game.ui.popup.Popup;
   import game.util.CharUtils;
   
   public class MissingPoster extends Popup
   {
      
      public function MissingPoster(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/carrot/diner/missingPopup/";
         super.init(container);
         super.autoOpen = false;
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["missing.swf","npcs.xml"]);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("missing.swf",true) as MovieClip;
         this.letterbox(this.screen.content,new Rectangle(0,0,608,376),false);
         super.loadCloseButton();
         super.loaded();
         var events:CarrotEvents = shellApi.islandEvents as CarrotEvents;
         var found:MovieClip = this.screen.content.found;
         if(!super.shellApi.checkEvent("destroyed_rabbot"))
         {
            found.parent.removeChild(found);
         }
         var characterGroup:CharacterGroup = new CharacterGroup();
         characterGroup.setupGroup(this,super.screen,super.getData("npcs.xml"),allCharactersLoaded);
      }
      
      private function allCharactersLoaded() : void
      {
         var i:uint = 0;
         var npc:Entity = null;
         var clip:MovieClip = null;
         for(i = 1; i <= 4; )
         {
            npc = super.getEntityById("missing" + i);
            clip = MovieClip(super.screen.content).getChildByName("char" + i) as MovieClip;
            Display(npc.get(Display)).setContainer(clip);
            CharUtils.freeze(npc);
            i++;
         }
         super.open();
      }
   }
}

