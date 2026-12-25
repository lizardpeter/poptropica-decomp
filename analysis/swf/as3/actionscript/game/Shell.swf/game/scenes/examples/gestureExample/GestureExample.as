package game.scenes.examples.gestureExample
{
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.TransformGestureEvent;
   import flash.ui.Multitouch;
   import game.util.SceneUtil;
   
   public class GestureExample extends Scene
   {
      
      private var _pacDizzle:MovieClip;
      
      public function GestureExample()
      {
         Multitouch.inputMode = "gesture";
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         super.groupPrefix = "scenes/examples/gestureExample/";
         load();
      }
      
      override public function load() : void
      {
         shellApi.fileLoadComplete.addOnce(loaded);
         loadFiles(["background.swf","hits.swf"]);
      }
      
      override public function loaded() : void
      {
         var background:MovieClip = this.groupContainer.addChild(getAsset("background.swf",true)) as MovieClip;
         background.width = this.shellApi.viewportWidth;
         background.height = this.shellApi.viewportHeight;
         var hits:MovieClip = this.groupContainer.addChild(getAsset("hits.swf",true)) as MovieClip;
         _pacDizzle = hits["pacdizzle"];
         _pacDizzle.x = 20;
         _pacDizzle.y = shellApi.viewportHeight - 20;
         this.container.addEventListener("gestureSwipe",swipeHandler);
         background.addEventListener("gestureSwipe",swipeHandler);
         SceneUtil.hideCustomCursor(shellApi.inputEntity);
         super.loaded();
      }
      
      private function swipeHandler(evt:TransformGestureEvent) : void
      {
         trace(evt.phase);
         _pacDizzle.alpha = Math.random() - 0.5;
      }
   }
}

