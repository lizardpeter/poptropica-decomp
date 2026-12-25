package game.systems.entity.character.part
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.creators.entity.EmitterCreator;
   import game.nodes.entity.character.part.DripPartNode;
   import game.particles.emitter.Drip;
   import game.systems.GameSystem;
   import game.util.DisplayUtils;
   import org.flintparticles.common.counters.Blast;
   
   public class DripPartSystem extends GameSystem
   {
      
      private var emitter:Entity;
      
      private var randomInterval:Number = 1;
      
      private var counter:Number = 0;
      
      public function DripPartSystem()
      {
         super(DripPartNode,updateNode);
         this._defaultPriority = 92;
      }
      
      private function updateNode(param1:DripPartNode, param2:Number) : void
      {
         var _loc6_:Motion = null;
         var _loc4_:Number = NaN;
         var _loc5_:Drip = null;
         var _loc3_:Point = null;
         counter += param2;
         if(counter > randomInterval)
         {
            randomInterval = Math.random() * 2 + 0.5;
            counter = 0;
            _loc6_ = param1.parent.parent.get(Motion);
            if(_loc6_)
            {
               _loc4_ = -_loc6_.velocity.x * 0.5;
            }
            this.group.removeEntity(emitter);
            _loc5_ = new Drip();
            _loc3_ = DisplayUtils.localToLocalPoint(new Point(param1.dripPart.location.x,param1.dripPart.location.y),param1.display.displayObject,param1.parent.parent.get(Display).container);
            _loc5_.init(new Blast(2),2.5,param1.dripPart.dripColor,new Rectangle(_loc3_.x,_loc3_.y,500,130),_loc4_);
            emitter = EmitterCreator.create(this.group,param1.parent.parent.get(Display).container,_loc5_,0,0,param1.parent.parent);
         }
      }
   }
}

