function getColor()
{
   dragamt = 116;
   if(dragger._x < dragamt / 2)
   {
      draginc = 100 / (dragamt / 2);
      bright = Math.ceil(101 - dragger._x * draginc);
   }
   else if(dragger._x > dragamt / 2)
   {
      draginc = 100 / (dragamt / 1.5);
      bright = Math.ceil((58 - dragger._x) * draginc);
   }
   else
   {
      bright = 0;
   }
   _parent.setBrightness(bright);
}
stop();
stop();
mc_colorPicker.onPress = function()
{
   dragger.startDrag(true, 1.5, 5, 117, 5);
   this.onMouseMove = function()
   {
      getColor();
   };
};
mc_colorPicker.onRelease = function()
{
   delete this.onMouseMove;
   getColor();
   stopDrag();
};
mc_colorPicker.onReleaseOutside = mc_colorPicker.onRelease;
