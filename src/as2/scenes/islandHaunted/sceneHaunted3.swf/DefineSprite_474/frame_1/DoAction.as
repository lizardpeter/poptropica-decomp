function init()
{
   onEnterFrame = function()
   {
      if(this.hit.hitTest(_parent.char.hit))
      {
         delete onEnterFrame;
         _root.hauntedIface.getItem(this);
      }
   };
}
function fall()
{
   fallen = true;
   onEnterFrame = function()
   {
      vel -= 0.5;
      this._rotation += vel;
      if(this._rotation <= -70)
      {
         this._rotation = -70;
         init();
      }
   };
}
num = 3;
vel = 0;
