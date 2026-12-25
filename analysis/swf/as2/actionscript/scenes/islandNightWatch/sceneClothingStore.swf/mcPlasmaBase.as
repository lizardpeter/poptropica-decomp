function mcPlasmaBase()
{
   this.mask = this._parent.mc_mask;
   this.setMask(this.mask);
   this.wo = this.mask._width;
   this.ho = this.mask._height;
   var _loc2_ = 0;
   _loc2_ = 0;
   var _loc4_;
   var _loc3_;
   var _loc5_;
   var _loc6_;
   var _loc9_;
   while(_loc2_ < this.bubles)
   {
      _loc4_ = random(this.wo);
      _loc3_ = random(this.ho);
      _loc5_ = "mc_bubble_" + _loc2_;
      _loc6_ = {xo:_loc4_,yo:_loc3_};
      _loc9_ = this.attachMovie("mcPlasmaBubble",_loc5_,this.getNextHighestDepth(),_loc6_);
      _loc2_ = _loc2_ + 1;
   }
   return undefined;
}
mcPlasmaBase.prototype = new MovieClip();
mcPlasmaBase.prototype._start = function()
{
};
Object.registerClass("mcPlasmaBase",mcPlasmaBase);
