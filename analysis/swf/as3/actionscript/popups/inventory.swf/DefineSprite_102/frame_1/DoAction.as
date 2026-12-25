function drop()
{
   dropped = true;
   dropArrow._yscale = -100;
   box.onEnterFrame = function()
   {
      this._y += (boxHeight - this._y) / factor;
      if(this._y > boxHeight - 0.5)
      {
         this._y = boxHeight;
         delete this.onEnterFrame;
      }
   };
}
function retract()
{
   dropped = false;
   dropArrow._yscale = 100;
   box.onEnterFrame = function()
   {
      this._y += (- this._y) / factor;
      if(this._y < 0.5)
      {
         this._y = 0;
         delete this.onEnterFrame;
      }
   };
}
stop();
boxHeight = 62;
factor = 2;
dropped = false;
btnDrop.onPress = function()
{
   if(dropped)
   {
      retract();
   }
   else
   {
      drop();
   }
};
box.btnStoreItems.onRelease = function()
{
   retract();
   _root.camera.scene.char.avatar.FunBrain_so.data.StoreSortBy = "type_store";
   _root.camera.scene.char.avatar.FunBrain_so.data.StorePage = 0;
   _parent.showItems("Store");
};
box.btnRentalItems.onRelease = function()
{
   retract();
   _root.camera.scene.char.avatar.FunBrain_so.data.StoreSortBy = "type_rental";
   _root.camera.scene.char.avatar.FunBrain_so.data.StorePage = 0;
   _parent.showItems("Store");
};
