package game.scenes.poptropolis.skiing
{
   import ash.core.Entity;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.Sprite;
   import game.scenes.poptropolis.skiing.components.ObstacleType;
   
   public class SkiingObstacleSystem extends System
   {
      
      private var _active:Boolean;
      
      private var _gateIndex:int;
      
      private var _obstacles:Vector.<Entity>;
      
      private var _xml:XML;
      
      private var _indexByType:Object;
      
      private var _obstaclesByType:Object;
      
      private var _spritesForPooling:Object;
      
      public function SkiingObstacleSystem()
      {
         super();
      }
      
      public function get active() : Boolean
      {
         return _active;
      }
      
      public function set active(value:Boolean) : void
      {
         _active = value;
      }
      
      public function init(__obstacles:Vector.<Entity>, __spritesForPooling:Object) : void
      {
         _obstacles = __obstacles;
         _active = true;
         _spritesForPooling = __spritesForPooling;
         _gateIndex = 0;
         _indexByType = {};
         _obstaclesByType = {};
      }
      
      override public function update(time:Number) : void
      {
         var type:String = null;
         var spr:Sprite = null;
         var d:Display = null;
         var e:Entity = null;
         var e2:Entity = null;
         var sp:Spatial = null;
         var j:int = 0;
         var spr2:Sprite = null;
         if(_active)
         {
            for(j = 0; j < _obstacles.length; )
            {
               e = _obstacles[j];
               d = e.get(Display);
               sp = e.get(Spatial);
               type = e.get(ObstacleType).type;
               if(sp.x < 1100 && sp.x > -100)
               {
                  if(!d.displayObject)
                  {
                     if(_spritesForPooling[type].length > 0)
                     {
                        spr = _spritesForPooling[type].pop();
                        d = new Display(spr);
                        e.add(d);
                        if(type == "gate" && e.get(GatePartner))
                        {
                           e2 = e.get(GatePartner).partner;
                           if(e2.get(Display).displayObject == null)
                           {
                              spr2 = _spritesForPooling[type].pop();
                              e2.add(new Display(spr2));
                           }
                        }
                     }
                     else
                     {
                        trace("[SkiingObstacleSystem] ERROR: no sprites left in the pool of type:" + type);
                     }
                  }
               }
               else if(sp.x < -300)
               {
                  if(d.displayObject)
                  {
                     spr = Sprite(d.displayObject);
                     _spritesForPooling[type].push(spr);
                     d.displayObject = null;
                  }
               }
               j++;
            }
         }
      }
   }
}

