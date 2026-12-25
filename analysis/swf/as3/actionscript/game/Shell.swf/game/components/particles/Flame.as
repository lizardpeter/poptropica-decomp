package game.components.particles
{
   import ash.core.Component;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.data.particles.FlameData;
   import game.util.BitmapUtils;
   
   public class Flame extends Component
   {
      
      public var clip:MovieClip;
      
      public var data:BitmapData;
      
      public var container:DisplayObjectContainer;
      
      public var isFront:Boolean;
      
      public var flames:Vector.<FlameData> = new Vector.<FlameData>();
      
      public var pool:Vector.<FlameData> = new Vector.<FlameData>();
      
      public var time:Number;
      
      public var wait:Number;
      
      public function Flame(param1:MovieClip, param2:Boolean, param3:Number = 0.2)
      {
         super();
         this.data = BitmapUtils.createBitmapData(param1);
         this.clip = param1;
         this.container = param1.parent;
         this.container.removeChild(param1);
         this.isFront = param2;
         this.time = 0;
         this.wait = param3;
      }
      
      override public function destroy() : void
      {
         this.flames = null;
         this.pool = null;
         this.clip = null;
         this.container = null;
         this.data.dispose();
         this.data = null;
         super.destroy();
      }
   }
}

