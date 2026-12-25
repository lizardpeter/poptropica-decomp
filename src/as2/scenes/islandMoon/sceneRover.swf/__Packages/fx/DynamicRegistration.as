class fx.DynamicRegistration
{
   function DynamicRegistration()
   {
   }
   function setRegistration(clip, x, y) /*: 4 1 3 2 */
   {
      clip.xreg = x;
      clip.yreg = y;
   }
   function setPropRel(clip, property, amount) /*: 8 1 6 7 */
   {
      var _loc3_ = {x: clip.xreg, y: clip.yreg};
      clip.localToGlobal(_loc3_);
      clip._parent.globalToLocal(_loc3_);
      clip[property] = amount;
      var _loc2_ = {x: clip.xreg, y: clip.yreg};
      clip.localToGlobal(_loc2_);
      clip._parent.globalToLocal(_loc2_);
      clip._x -= _loc2_.x - _loc3_.x;
      clip._y -= _loc2_.y - _loc3_.y;
   }
   function get_x2(clip) /*: 5 2 */
   {
      var _loc1_ = {x: clip.xreg, y: clip.yreg};
      clip.localToGlobal(_loc1_);
      clip._parent.globalToLocal(_loc1_);
      return _loc1_.x;
   }
   function set_x2(clip, value) /*: 6 1 5 */
   {
      var _loc2_ = {x: clip.xreg, y: clip.yreg};
      clip.localToGlobal(_loc2_);
      clip._parent.globalToLocal(_loc2_);
      clip._x += value - _loc2_.x;
   }
   function get_y2(clip) /*: 5 2 */
   {
      var _loc1_ = {x: clip.xreg, y: clip.yreg};
      clip.localToGlobal(_loc1_);
      clip._parent.globalToLocal(_loc1_);
      return _loc1_.y;
   }
   function set_y2(clip, value) /*: 6 1 5 */
   {
      var _loc2_ = {x: clip.xreg, y: clip.yreg};
      clip.localToGlobal(_loc2_);
      clip._parent.globalToLocal(_loc2_);
      clip._y += value - _loc2_.y;
   }
   function set_xscale2(clip, value) /*: 4 3 2 */
   {
      this.setPropRel(clip, "_xscale", value);
   }
   function get_xscale2(clip)
   {
      return clip._xscale;
   }
   function set_yscale2(clip, value) /*: 4 3 2 */
   {
      this.setPropRel(clip, "_yscale", value);
   }
   function get_yscale2(clip)
   {
      return clip._yscale;
   }
   function set_width(clip, value) /*: 4 3 2 */
   {
      this.setPropRel(clip, "_width", value);
   }
   function set_height(clip, value) /*: 4 3 2 */
   {
      this.setPropRel(clip, "_height", value);
   }
   function set_rotation2(clip, value) /*: 4 3 2 */
   {
      this.setPropRel(clip, "_rotation", value);
   }
   function get_rotation2(clip)
   {
      return clip._rotation;
   }
   function get_xmouse2(clip)
   {
      return clip._xmouse - clip.xreg;
   }
   function get_ymouse2(clip)
   {
      return clip._ymouse - clip.yreg;
   }
}
