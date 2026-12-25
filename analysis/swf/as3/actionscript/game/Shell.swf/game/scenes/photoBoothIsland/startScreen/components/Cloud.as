package game.scenes.photoBoothIsland.startScreen.components
{
   import ash.core.Component;
   import flash.display.DisplayObjectContainer;
   import game.scenes.start.startScreen.classes.BaseCloud;
   import game.scenes.start.startScreen.classes.CloudParticle;
   
   public class Cloud extends Component
   {
      
      public var burst:Boolean = false;
      
      public var burstTime:Number = 0;
      
      public var burstDelay:Number = 0;
      
      public var numParticles:int;
      
      public var front:DisplayObjectContainer;
      
      public var frontColor:uint = 14873592;
      
      public var back:DisplayObjectContainer;
      
      public var backColor:uint = 15661563;
      
      public var clouds:Vector.<BaseCloud> = new Vector.<BaseCloud>();
      
      public var cloudRate:Number = 0.5;
      
      public var cloudRadius:Number = 12;
      
      public var cloudHeight:Number = 640;
      
      public var particles:Vector.<CloudParticle> = new Vector.<CloudParticle>();
      
      public function Cloud(front:DisplayObjectContainer, back:DisplayObjectContainer, numParticles:int = 40)
      {
         super();
         this.front = front;
         this.back = back;
         this.numParticles = numParticles;
      }
   }
}

