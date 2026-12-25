class game3d.World extends MovieClip
{
   var bounds;
   var gravity;
   var objects;
   var onEnterFrame;
   var user;
   var view;
   function World(b, u)
   {
      super();
   }
   static function Create(mc, u, x0, x1, y0, y1, z0, z1)
   {
      mc.__proto__ = game3d.World.prototype;
      mc.constructor = game3d.World;
      mc.init(u,new game3d.Box(x0,x1,y0,y1,z0,z1));
   }
   function init(u, b)
   {
      this.bounds = b;
      this.user = u;
      this.view = new game3d.View();
      this.objects = [];
      this.gravity = new game3d.ConstForce(0,1.5,0);
   }
   function doRun()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function setBounds(x0, x1, y0, y1, z0, z1)
   {
      this.bounds["set"](x0,x1,y0,y1,z0,z1);
   }
   function getBounds()
   {
      return this.bounds;
   }
   function doUpdate()
   {
      var _loc2_;
      var _loc3_;
      var _loc7_;
      var _loc8_;
      var _loc5_ = this.objects.length - 1;
      var _loc4_;
      var _loc6_;
      while(_loc5_ >= 0)
      {
         _loc2_ = this.objects[_loc5_];
         _loc2_.doUpdate();
         _loc4_ = _loc5_ - 1;
         while(_loc4_ >= 0)
         {
            _loc3_ = this.objects[_loc4_];
            if(_loc3_.hitCode & _loc2_.hitType | _loc3_.hitType & _loc2_.hitCode && _loc2_.testHit(_loc3_))
            {
               this.user.onCollide(_loc2_,_loc3_);
            }
            _loc4_ = _loc4_ - 1;
         }
         _loc6_ = this.bounds.constrain(_loc2_);
         if(_loc6_ != 0)
         {
            this.user.onWallHit(_loc2_,_loc6_);
         }
         this.view.showClip(_loc2_,_loc2_.pos);
         _loc5_ = _loc5_ - 1;
      }
   }
   function addClip(mc, g, x, y, z, hitCode)
   {
      if(!(mc instanceof game3d.Entity))
      {
         mc.__proto__ = game3d.Entity.prototype;
         mc.constructor = game3d.Entity;
         mc.constructor.call(mc,x,y,z,hitCode);
      }
      if(g == true)
      {
         mc.addForce(this.gravity);
      }
      else if(!isNaN(g))
      {
         mc.addForce(new game3d.ConstForce(0,Number(g),0));
      }
      this.objects.push(mc);
      this.view.showClip(mc,mc.pos);
   }
   function updateClip(mc)
   {
      this.view.showClip(mc,mc.pos);
   }
   function removeClip(o)
   {
      var _loc3_ = this.objects.length - 1;
      var _loc2_ = 0;
      while(_loc2_ <= _loc3_)
      {
         if(this.objects[_loc2_] == o)
         {
            this.objects[_loc2_] = this.objects[_loc3_];
            this.objects.length = _loc3_;
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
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
