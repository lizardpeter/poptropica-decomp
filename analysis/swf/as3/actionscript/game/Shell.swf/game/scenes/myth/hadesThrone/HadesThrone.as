package game.scenes.myth.hadesThrone
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.particles.FlameCreator;
   import game.scenes.myth.shared.MythScene;
   
   public class HadesThrone extends MythScene
   {
      
      private var _flameCreator:FlameCreator;
      
      public function HadesThrone()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/hadesThrone/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         setupTorches();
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
         for(i = 1; i < 8; )
         {
            clip = super._hitContainer["flame" + i];
            _flameCreator.createFlame(this,clip,true);
            i++;
         }
      }
   }
}

