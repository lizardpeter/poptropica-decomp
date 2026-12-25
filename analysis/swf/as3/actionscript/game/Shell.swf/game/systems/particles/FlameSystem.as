package game.systems.particles
{
   import flash.display.Sprite;
   import game.components.particles.Flame;
   import game.data.particles.FlameData;
   import game.nodes.particles.FlameNode;
   import game.systems.GameSystem;
   import game.util.BitmapUtils;
   import game.util.Utils;
   
   public class FlameSystem extends GameSystem
   {
      
      public function FlameSystem()
      {
         super(FlameNode,updateNode);
         super._defaultPriority = 114;
      }
      
      public function updateNode(param1:FlameNode, param2:Number) : void
      {
         param1.flame.time += param2;
         if(param1.flame.time >= param1.flame.wait)
         {
            param1.flame.time = 0;
            param1.flame.wait = Utils.randNumInRange(0.05,0.1);
            this.addFlame(param1);
         }
         this.updateFlames(param1,param2);
      }
      
      private function addFlame(param1:FlameNode) : void
      {
         var _loc2_:FlameData = null;
         var _loc3_:Sprite = null;
         var _loc4_:Flame = param1.flame;
         if(_loc4_.pool.length > 0)
         {
            _loc2_ = _loc4_.pool.pop();
            _loc2_.reset();
         }
         else
         {
            _loc3_ = BitmapUtils.createBitmapSprite(_loc4_.clip,1,null,true,0,_loc4_.data);
            _loc3_.mouseChildren = false;
            _loc3_.mouseEnabled = false;
            _loc2_ = new FlameData(_loc3_);
         }
         _loc2_.sprite.rotation = Math.random() * 180 - 90;
         _loc2_.sprite.x = Math.random() * 40 - 20;
         _loc2_.sprite.y = 0;
         _loc2_.sprite.scaleX = _loc2_.sprite.scaleY = 0.1;
         _loc2_.sprite.alpha = 0.7;
         if(_loc4_.isFront)
         {
            _loc4_.container.addChild(_loc2_.sprite);
         }
         else
         {
            _loc4_.container.addChildAt(_loc2_.sprite,0);
         }
         _loc4_.flames.push(_loc2_);
      }
      
      private function updateFlames(param1:FlameNode, param2:Number) : void
      {
         var _loc4_:int = 0;
         var _loc3_:FlameData = null;
         var _loc5_:Flame = param1.flame;
         _loc4_ = _loc5_.flames.length - 1;
         while(_loc4_ >= 0)
         {
            _loc3_ = param1.flame.flames[_loc4_];
            _loc3_.velocityY -= 9 * param2;
            _loc3_.sprite.y += _loc3_.velocityY;
            _loc3_.sprite.rotation -= _loc3_.sprite.rotation / 0.4 * param2;
            _loc3_.sprite.x -= _loc3_.sprite.x / 1.25 * param2;
            if(_loc3_.isShrinking)
            {
               _loc3_.sprite.scaleX = _loc3_.sprite.scaleY += _loc3_.velocityY * param2;
               if(_loc3_.sprite.scaleX < 0.1)
               {
                  _loc5_.container.removeChild(_loc3_.sprite);
                  _loc5_.flames.splice(_loc4_,1);
                  _loc5_.pool.push(_loc3_);
               }
            }
            else
            {
               _loc3_.sprite.scaleX = _loc3_.sprite.scaleY += 4 * param2;
               if(_loc3_.sprite.scaleX > _loc3_.targetScale)
               {
                  _loc3_.isShrinking = true;
               }
            }
            _loc4_--;
         }
      }
   }
}

