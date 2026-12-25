package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.motion.Destination;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.CharUtils;
   
   public class MoveAction extends ActionCommand
   {
      
      public var target:*;
      
      public var directionX:Number;
      
      public var minDist:Point;
      
      private var callback:Function;
      
      public var restoreControl:Boolean = true;
      
      public var ignorePlatformTarget:Boolean = false;
      
      public var waitForCompletion:Boolean = true;
      
      public function MoveAction(param1:Entity, param2:*, param3:Point = null, param4:Number = NaN, param5:Boolean = false)
      {
         super();
         this.entity = param1;
         this.target = param2;
         this.minDist = param3;
         this.directionX = param4;
         this.ignorePlatformTarget = param5;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc6_:Spatial = null;
         var _loc5_:Display = null;
         var _loc4_:DisplayObjectContainer = null;
         this.callback = param1;
         if(this.target is Entity)
         {
            _loc6_ = this.target.get(Spatial);
            if(_loc6_ == null)
            {
               _loc5_ = this.target.get(Display);
               if(_loc5_ == null)
               {
                  param1();
                  return;
               }
               beginMove(_loc5_.displayObject.x,_loc5_.displayObject.y);
            }
            else
            {
               beginMove(_loc6_.x,_loc6_.y);
            }
         }
         else if(target is Point || target.hasOwnProperty("x") && target.hasOwnProperty("y"))
         {
            beginMove(target.x,target.y);
         }
         else if(target is Display)
         {
            _loc4_ = (target as Display).displayObject;
            beginMove(_loc4_.x,_loc4_.y);
         }
         else if(target is Vector.<Point>)
         {
            CharUtils.followPath(entity,target,moveDone,true,false,minDist,ignorePlatformTarget).setDirectionOnReached("",directionX);
         }
         else
         {
            param2.shellApi.log("Error: Unexpected move target: " + target);
            param1();
         }
      }
      
      public function beginMove(param1:Number, param2:Number) : void
      {
         var _loc3_:Destination = CharUtils.moveToTarget(entity,param1,param2,true,moveDone,minDist);
         _loc3_.setDirectionOnReached("",directionX);
         _loc3_.ignorePlatformTarget = this.ignorePlatformTarget;
      }
      
      public function moveDone(param1:Entity) : void
      {
         if(restoreControl)
         {
         }
         callback();
      }
   }
}

