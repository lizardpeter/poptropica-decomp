class FPS_World
{
   var cursorDepth = 70000;
   var name = "test";
   function FPS_World(sc, xmax, ymax, zmax, viewY, groundY) /*: 8 2 5 6 4 7 3 */
   {
      if(FPS_World.Inst != null)
      {
         return;
      }
      FPS_World.Inst = this;
      this.scene = sc;
      this.initView(xmax, ymax, zmax, viewY, groundY);
      this.objects = [];
      this.cursor = <FPS_Cursor>(sc.attachMovie("Cursor", "cursor", this.cursorDepth));
      this.cursor.init(this.view);
   }
   function initView(xmax, ymax, zmax, viewY, groundY) /*: 7 5 3 2 6 4 */
   {
      FPS_World.Bounds = this.bounds = new Box(0, xmax, -ymax, 0, 0, zmax);
      this.view = new FPS_View(this.scene, viewY, ymax / 2, zmax);
      this.view.computeFocus(groundY);
   }
   function doStart()
   {
      this.cursor.enableFire();
   }
   function doStop()
   {
      this.cursor.disableFire();
   }
   function doUpdate()
   {
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      var _loc5_ = this.objects.length - 1;
      while(_loc5_ >= 0)
      {
         _loc2_ = this.objects[_loc5_];
         if(_loc2_.active == true)
         {
            _loc2_.doUpdate();
         }
         if(_loc2_.deleted == true)
         {
            this.cutObject(_loc5_);
         }
         else
         {
            _loc4_ = _loc5_ - 1;
            for(; _loc4_ >= 0; _loc4_--)
            {
               _loc3_ = this.objects[_loc4_];
               if((_loc2_.hitMask & _loc3_.hitType) != 0 || (_loc3_.hitMask & _loc2_.hitType) != 0)
               {
                  if(_loc2_.hitType > _loc3_.hitType)
                  {
                     if(_loc2_.testHit(_loc3_) == false)
                     {
                        continue;
                     }
                     else
                     {
                        _loc2_.onCollide(_loc3_);
                     }
                  }
                  else if(_loc3_.testHit(_loc2_) == false)
                  {
                     continue;
                  }
                  else
                  {
                     _loc3_.onCollide(_loc2_);
                  }
                  if(_loc2_.deleted == true)
                  {
                     this.cutObject(_loc5_);
                     break;
                  }
                  if(_loc3_.deleted == true)
                  {
                     this.cutObject(_loc4_);
                  }
               }
            }
            if(_loc2_.active == true)
            {
               if(_loc2_.z < 2)
               {
               }
               else if(_loc2_.z > this.bounds.zmax)
               {
                  _loc2_.z = this.bounds.zmax;
               }
               this.view.display(_loc2_);
            }
         }
         _loc5_--;
      }
      this.cursor.doUpdate();
   }
   function removeObject(obj)
   {
      for(var _loc2_ = this.objects.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.objects[_loc2_] == obj)
         {
            this.objects[_loc2_] = this.objects[this.objects.length - 1];
            this.objects.pop();
            return;
         }
      }
   }
   function getCursor()
   {
      return this.cursor;
   }
   function getBounds()
   {
      return this.bounds;
   }
   function getObjects()
   {
      return this.objects;
   }
   function cutObject(i)
   {
      this.objects[i] = this.objects[this.objects.length - 1];
      this.objects.pop();
   }
   function getView()
   {
      return this.view;
   }
   function addObject(obj)
   {
      this.objects.push(obj);
   }
}
