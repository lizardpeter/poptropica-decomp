class game3d.World extends MovieClip
{
   function World(b, u)
   {
      super();
   }
   static function Create(mc, u, x0, x1, y0, y1, z0, z1) /*: 9 1 3 8 6 7 4 5 2 */
   {
      mc.__proto__ = game3d.World.prototype;
      mc.constructor = game3d.World;
      mc.init(u, new game3d.Box(x0, x1, y0, y1, z0, z1));
   }
   function init(u, b)
   {
      this.bounds = b;
      this.user = u;
      this.view = new game3d.View();
      this.objects = [];
      this.gravity = new game3d.ConstForce(0, 1.5, 0);
   }
   function doRun()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function setBounds(x0, x1, y0, y1, z0, z1) /*: 8 7 5 6 3 4 2 */
   {
      this.bounds.set(x0, x1, y0, y1, z0, z1);
   }
   function getBounds()
   {
      return this.bounds;
   }
   function doUpdate()
   {
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      var _loc7_ = undefined;
      var _loc8_ = undefined;
      for(var _loc5_ = this.objects.length - 1; _loc5_ >= 0; _loc5_--)
      {
         _loc2_ = this.objects[_loc5_];
         _loc2_.doUpdate();
         for(_loc4_ = _loc5_ - 1; _loc4_ >= 0; _loc4_--)
         {
            _loc3_ = this.objects[_loc4_];
            if(_loc3_.hitCode & _loc2_.hitType | _loc3_.hitType & _loc2_.hitCode && _loc2_.testHit(_loc3_))
            {
               this.user.onCollide(_loc2_, _loc3_);
            }
         }
         _loc6_ = this.bounds.constrain(_loc2_);
         if(_loc6_ != 0)
         {
            this.user.onWallHit(_loc2_, _loc6_);
         }
         this.view.showClip(_loc2_, _loc2_.pos);
      }
   }
   function addClip(mc, g, x, y, z, hitCode) /*: 8 2 3 6 5 4 7 */
   {
      if(!(mc instanceof game3d.Entity))
      {
         mc.__proto__ = game3d.Entity.prototype;
         mc.constructor = game3d.Entity;
         mc.constructor.call(mc, x, y, z, hitCode);
      }
      else
      {
      }
      if(g == true)
      {
         mc.addForce(this.gravity);
      }
      else if(!isNaN(g))
      {
         mc.addForce(new game3d.ConstForce(0, Number(g), 0));
      }
      this.objects.push(mc);
      this.view.showClip(mc, mc.pos);
   }
   function updateClip(mc)
   {
      this.view.showClip(mc, mc.pos);
   }
   function removeClip(o)
   {
      var _loc3_ = this.objects.length - 1;
      for(var _loc2_ = 0; _loc2_ <= _loc3_; _loc2_++)
      {
         if(this.objects[_loc2_] == o)
         {
            this.objects[_loc2_] = this.objects[_loc3_];
            this.objects.length = _loc3_;
            return;
         }
      }
   }
   function getGravity()
   {
      return this.gravity;
   }
   function getView()
   {
      return this.view;
   }
}
