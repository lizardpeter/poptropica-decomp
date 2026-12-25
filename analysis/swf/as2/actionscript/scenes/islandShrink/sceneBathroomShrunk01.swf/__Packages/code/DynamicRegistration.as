class code.DynamicRegistration
{
   var _parent;
   var _rotation;
   var _x;
   var _xmouse;
   var _xscale;
   var _y;
   var _ymouse;
   var _yscale;
   var localToGlobal;
   var xreg;
   var yreg;
   function DynamicRegistration()
   {
   }
   static function initialize(target_mc)
   {
      var p = _global.code.DynamicRegistration.prototype;
      target_mc.xreg = 0;
      target_mc.yreg = 0;
      target_mc.setRegistration = p.setRegistration;
      target_mc.setPropRel = p.setPropRel;
      with(target_mc)
      {
         addProperty("_x2",p.get_x2,p.set_x2);
         addProperty("_y2",p.get_y2,p.set_y2);
         addProperty("_xscale2",p.get_xscale2,p.set_xscale2);
         addProperty("_yscale2",p.get_yscale2,p.set_yscale2);
         addProperty("_rotation2",p.get_rotation2,p.set_rotation2);
         addProperty("_xmouse2",p.get_xmouse2,null);
         addProperty("_ymouse2",p.get_ymouse2,null);
      }
   }
   function setRegistration(x, y)
   {
      this.xreg = x;
      this.yreg = y;
   }
   function get_x2()
   {
      var _loc2_ = {x:this.xreg,y:this.yreg};
      this.localToGlobal(_loc2_);
      this._parent.globalToLocal(_loc2_);
      return _loc2_.x;
   }
   function set_x2(value)
   {
      var _loc2_ = {x:this.xreg,y:this.yreg};
      this.localToGlobal(_loc2_);
      this._parent.globalToLocal(_loc2_);
      this._x += value - _loc2_.x;
   }
   function get_y2()
   {
      var _loc2_ = {x:this.xreg,y:this.yreg};
      this.localToGlobal(_loc2_);
      this._parent.globalToLocal(_loc2_);
      return _loc2_.y;
   }
   function set_y2(value)
   {
      var _loc2_ = {x:this.xreg,y:this.yreg};
      this.localToGlobal(_loc2_);
      this._parent.globalToLocal(_loc2_);
      this._y += value - _loc2_.y;
   }
   function set_xscale2(value)
   {
      this.setPropRel("_xscale",value);
   }
   function get_xscale2()
   {
      return this._xscale;
   }
   function set_yscale2(value)
   {
      this.setPropRel("_yscale",value);
   }
   function get_yscale2()
   {
      return this._yscale;
   }
   function set_rotation2(value)
   {
      this.setPropRel("_rotation",value);
   }
   function get_rotation2()
   {
      return this._rotation;
   }
   function get_xmouse2()
   {
      return this._xmouse - this.xreg;
   }
   function get_ymouse2()
   {
      return this._ymouse - this.yreg;
   }
   function setPropRel(property, amount)
   {
      var _loc3_ = {x:this.xreg,y:this.yreg};
      this.localToGlobal(_loc3_);
      this._parent.globalToLocal(_loc3_);
      this[property] = amount;
      var _loc2_ = {x:this.xreg,y:this.yreg};
      this.localToGlobal(_loc2_);
      this._parent.globalToLocal(_loc2_);
      this._x -= _loc2_.x - _loc3_.x;
      this._y -= _loc2_.y - _loc3_.y;
   }
}
