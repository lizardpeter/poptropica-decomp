package game.creators.render
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import game.components.render.Light;
   import game.components.render.LightOverlay;
   import game.components.render.LightRange;
   import game.systems.render.LightRangeSystem;
   import game.systems.render.LightSystem;
   
   public class LightCreator
   {
      
      public function LightCreator()
      {
         super();
      }
      
      public function addSimpleLight(param1:Entity, param2:Number = 200, param3:Number = 0, param4:Boolean = true, param5:uint = 0, param6:Boolean = false, param7:Number = NaN, param8:Number = NaN, param9:Boolean = false) : void
      {
         var _loc12_:LightOverlay = null;
         var _loc10_:uint = 0;
         var _loc13_:Number = 0.9;
         var _loc11_:Entity = param1.group.getEntityById("lightOverlay");
         if(_loc11_ != null)
         {
            _loc12_ = _loc11_.get(LightOverlay);
            if(_loc12_ != null)
            {
               _loc10_ = _loc12_.color;
               _loc13_ = _loc12_.darkAlpha;
            }
         }
         addLight(param1,param2,_loc13_,param3,param4,_loc10_,param5,param6,param7,param8,param9);
      }
      
      public function addLight(param1:Entity, param2:Number = 200, param3:Number = 0.9, param4:Number = 0, param5:Boolean = true, param6:uint = 0, param7:uint = 0, param8:Boolean = false, param9:Number = NaN, param10:Number = NaN, param11:Boolean = false) : void
      {
         if(param8)
         {
            param3 *= 2;
            param2 *= 2;
            param4 *= 2;
            if(isNaN(param10))
            {
               param10 = 0;
            }
            if(isNaN(param9))
            {
               if(param1.group != null)
               {
                  if(param1.group is Scene)
                  {
                     if(param11)
                     {
                        param9 = Number(Scene(param1.group).sceneData.cameraLimits.right);
                     }
                     else
                     {
                        param9 = Number(Scene(param1.group).sceneData.cameraLimits.bottom);
                     }
                  }
               }
            }
            param1.add(new LightRange(param10,param9,param2,param3,param4,param11));
         }
         param1.add(new Light(param2,param3,param4,param5,param7,param6));
      }
      
      public function setupLight(param1:Group = null, param2:DisplayObjectContainer = null, param3:Number = 0.9, param4:Boolean = false, param5:uint = 0) : void
      {
         var _loc6_:Sprite = null;
         var _loc7_:Display = null;
         var _loc8_:Entity = param1.getEntityById("lightOverlay");
         if(_loc8_ == null)
         {
            param1.addSystem(new LightSystem());
            _loc6_ = new Sprite();
            param2.addChildAt(_loc6_,0);
            _loc6_.mouseEnabled = false;
            _loc6_.mouseChildren = false;
            _loc6_.graphics.clear();
            _loc6_.graphics.beginFill(param5,param3);
            _loc6_.graphics.drawRect(0,0,param1.shellApi.viewportWidth,param1.shellApi.viewportHeight);
            _loc7_ = new Display(_loc6_);
            _loc7_.isStatic = true;
            _loc8_ = new Entity();
            _loc8_.add(new Spatial());
            _loc8_.add(_loc7_);
            _loc8_.add(new Id("lightOverlay"));
            _loc8_.add(new LightOverlay(param3,param5));
            param1.addEntity(_loc8_);
            if(param4)
            {
               param1.addSystem(new LightRangeSystem());
            }
         }
      }
   }
}

