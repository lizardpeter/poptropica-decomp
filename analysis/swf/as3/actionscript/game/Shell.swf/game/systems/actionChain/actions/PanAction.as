package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.systems.CameraSystem;
   import flash.geom.Rectangle;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class PanAction extends ActionCommand
   {
      
      private var moveRate:Number;
      
      private var minDist:Number = 30;
      
      private var _target:Spatial;
      
      private var _camera:CameraSystem;
      
      private var _cameraBounds:Rectangle;
      
      private var _saveRate:Number;
      
      private var _callback:Function;
      
      public function PanAction(param1:Entity, param2:Number = 0.2, param3:Number = 30)
      {
         super();
         super.entity = param1;
         this.moveRate = param2;
         this.minDist = param3;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         this.update = this.checkPan;
         if(super.entity)
         {
            this._target = super.entity.get(Spatial);
            if(this._target)
            {
               this._camera = param2.getSystem(CameraSystem) as CameraSystem;
               this._camera.jumpToTarget = false;
               this._cameraBounds = (param2 as Scene).sceneData.cameraLimits;
               this._camera.target = this._target;
               this._saveRate = this._camera.rate;
               this._camera.rate = moveRate;
               this._callback = param1;
               return;
            }
         }
         param1();
      }
      
      public function checkPan(param1:Number) : void
      {
         var _loc3_:Number = this._camera.viewportWidth * 0.5 / this._camera.scale;
         var _loc2_:Number = this._camera.viewportHeight * 0.5 / this._camera.scale;
         var _loc4_:Number = this._target.x;
         if(_loc4_ < this._cameraBounds.left + _loc3_)
         {
            _loc4_ = this._cameraBounds.left + _loc3_ - this._camera.viewportWidth / 2;
         }
         else if(_loc4_ > _cameraBounds.right - _loc3_)
         {
            _loc4_ = this._cameraBounds.right - _loc3_ - this._camera.viewportWidth / 2;
         }
         else
         {
            _loc4_ -= this._camera.viewportWidth / 2;
         }
         _loc4_ = -_loc4_ - this._camera.viewport.width * 0.5 - this._camera.x;
         var _loc5_:Number = _target.y;
         if(_loc5_ < this._cameraBounds.top + _loc2_)
         {
            _loc5_ = this._cameraBounds.top + _loc2_ - this._camera.viewportHeight / 2;
         }
         else if(_loc5_ > this._cameraBounds.bottom - _loc2_)
         {
            _loc5_ = this._cameraBounds.bottom - _loc2_ - this._camera.viewportHeight / 2;
         }
         else
         {
            _loc5_ -= this._camera.viewportHeight / 2;
         }
         _loc5_ = -_loc5_ - this._camera.viewportHeight * 0.5 - this._camera.y;
         if(_loc4_ * _loc4_ + _loc5_ * _loc5_ < this.minDist * this.minDist)
         {
            this._camera.rate = this._saveRate;
            this._callback();
         }
      }
   }
}

