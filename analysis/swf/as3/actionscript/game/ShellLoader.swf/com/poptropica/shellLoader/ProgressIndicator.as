package com.poptropica.shellLoader
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol5")]
   public class ProgressIndicator extends Sprite implements IShellLoaderIndicator
   {
      
      public var fluid:MovieClip;
      
      public function ProgressIndicator()
      {
         super();
         this.fluid.scaleX = 0.001;
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
      }
      
      private function randInRange(param1:Number, param2:Number) : int
      {
         return Math.floor(param1) + Math.floor(Math.random() * (param2 + 1 - param1));
      }
      
      public function start() : void
      {
      }
      
      public function stop() : void
      {
      }
      
      public function showPercent(param1:Number) : void
      {
         this.fluid.scaleX = param1 / 100;
      }
   }
}

