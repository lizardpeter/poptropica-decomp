package game.scenes.myth.labyrinthRoom
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Dialog;
   import game.particles.FlameCreator;
   import game.scenes.myth.shared.MythScene;
   import game.util.CharUtils;
   
   public class LabyrinthRoom extends MythScene
   {
      
      private static const RANDOM:String = "random";
      
      private var _flameCreator:FlameCreator;
      
      public function LabyrinthRoom()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/labyrinthRoom/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var entity:Entity = null;
         var spatial:Spatial = null;
         super.loaded();
         setupTorches();
         if(super.shellApi.checkEvent("completed_labyrinth"))
         {
            if(!super.shellApi.checkEvent("gotItem_" + "minotaurRing"))
            {
               CharUtils.moveToTarget(player,325,524,false,askForRing);
            }
            else
            {
               entity = super.getEntityById("minotaur");
               spatial = entity.get(Spatial);
               spatial.scaleX *= -1;
            }
         }
      }
      
      private function setupTorches() : void
      {
         _flameCreator = new FlameCreator();
         _flameCreator.setup(this,_hitContainer["flame1"],null,onFlameLoaded);
      }
      
      private function onFlameLoaded() : void
      {
         var clip:MovieClip = null;
         var i:uint = 1;
         for(i = 1; i < 5; )
         {
            clip = super._hitContainer["flame" + i];
            _flameCreator.createFlame(this,clip,true);
            i++;
         }
      }
      
      private function askForRing(entity:Entity) : void
      {
         entity = super.getEntityById("minotaur");
         var dialog:Dialog = entity.get(Dialog);
         dialog.sayCurrent();
      }
   }
}

