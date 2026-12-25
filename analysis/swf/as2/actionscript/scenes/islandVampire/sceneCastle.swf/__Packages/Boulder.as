class Boulder extends MovieClip
{
   var radius;
   var vx;
   var vy;
   static var char;
   static var grid;
   static var DEG_PER_RAD = 57.29577951308232;
   function Boulder()
   {
      super();
      this.radius = Math.min(this._width,this._height) / 2;
      this.vx = this.vy = 0;
   }
   function enable()
   {
      grid.addBoulder(this);
   }
   function disable()
   {
      grid.removeBoulder(this);
   }
}
