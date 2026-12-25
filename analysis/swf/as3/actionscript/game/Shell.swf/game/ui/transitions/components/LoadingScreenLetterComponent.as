package game.ui.transitions.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Spatial;
   
   public class LoadingScreenLetterComponent extends Component
   {
      
      public var hitEntity:Entity;
      
      public var idNumber:int;
      
      public var waveTime:Number;
      
      public var waveSpeed:Number = 0.08;
      
      public var waveMag:Number = 5;
      
      public var damp:Number = 0.8;
      
      public var k:Number = 0.025;
      
      public var maxRepelDistance:Number = 100;
      
      public var startX:Number;
      
      public var startY:Number;
      
      public var baseX:Number;
      
      public var baseY:Number;
      
      public var ax:Number = 0;
      
      public var ay:Number = 0;
      
      public var vx:Number = 0;
      
      public var vy:Number = 0;
      
      public var dist:Number = 0;
      
      public var radians:Number = 0;
      
      public var dx:Number = 0;
      
      public var dy:Number = 0;
      
      public var doWave:Boolean;
      
      public var hasExtrusion:Boolean;
      
      public var hasOutline:Boolean;
      
      public function LoadingScreenLetterComponent(param1:Spatial, param2:int, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean = false)
      {
         super();
         startX = param1.x;
         startY = param1.y;
         baseX = param1.x;
         baseY = param1.y;
         if(param6)
         {
            baseY = -100;
         }
         idNumber = param2;
         waveTime = param2 * 0.6;
         this.doWave = param3;
         this.hasExtrusion = param4;
         this.hasOutline = param5;
      }
   }
}

