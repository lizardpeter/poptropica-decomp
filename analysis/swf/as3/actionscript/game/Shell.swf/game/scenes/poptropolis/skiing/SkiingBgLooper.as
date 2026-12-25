package game.scenes.poptropolis.skiing
{
   import ash.core.Entity;
   import ash.core.System;
   import engine.components.Spatial;
   
   public class SkiingBgLooper extends System
   {
      
      private var _entities:Vector.<Entity>;
      
      private var _active:Boolean;
      
      private var _minX:Number;
      
      public function SkiingBgLooper()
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
      
      public function init(__entities:Vector.<Entity>) : void
      {
         _entities = __entities;
         _minX = -600;
         _active = true;
      }
      
      override public function update(time:Number) : void
      {
         var e:Entity = null;
         var sp:Spatial = null;
         var i:int = 0;
         if(_active)
         {
            for(i = 0; i < _entities.length; )
            {
               e = _entities[i];
               sp = e.get(Spatial) as Spatial;
               if(sp.x < _minX)
               {
                  sp.x += 700 * 2;
                  sp.y += 403.2 * 2;
               }
               i++;
            }
         }
      }
      
      public function start() : void
      {
      }
   }
}

