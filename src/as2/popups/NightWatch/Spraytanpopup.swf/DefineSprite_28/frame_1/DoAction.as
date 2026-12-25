function getColor()
{
   _parent.getColor(this.mc_colorPicker.colors);
}
stop();
mc_colorPicker.colors.onPress = function()
{
   dragger.startDrag(true, 1.5, 5, 117, 5);
   this.onMouseMove = function()
   {
      getColor();
   };
};
mc_colorPicker.colors.onRelease = function()
{
   delete this.onMouseMove;
   getColor();
   stopDrag();
};
mc_colorPicker.colors.onReleaseOutside = mc_colorPicker.colors.onRelease;
