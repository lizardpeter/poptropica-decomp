class entity.Weapon extends entity.DisplayEntity
{
   var lifespan = 30;
   var source = 0;
   var damage = 5;
   var size = 100;
   var cooldown = 0;
   var color = 0;
   var muzzleFlash = null;
   var unstoppable = false;
   var fireDelay = 0;
   var target = null;
   var homing = false;
   var active = true;
   var rotationOffset = 0;
   var secondary = false;
   var _level = 0;
   function Weapon(container, x, y, asset) /*: 6 4 5 3 2 */
   {
      super();
      super.__set__container(container);
      super.__set__x(x);
      super.__set__y(y);
      super.__set__asset(asset);
   }
   function init()
   {
      super.display(this.__get__container());
      if(!utils.Utils.isNull(this.color))
      {
         utils.ColorUtils.setClipColor(super.__get__clip(), utils.ColorUtils.convertHexToRGB(this.color));
      }
   }
   function update()
   {
   }
   function updateWait()
   {
      if(this.wait > 0)
      {
         this.wait--;
      }
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function set level(level)
   {
      this._level = level;
   }
   function get level()
   {
      return this._level;
   }
}
