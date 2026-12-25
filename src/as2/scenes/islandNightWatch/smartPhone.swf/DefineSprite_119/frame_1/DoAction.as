function displaceImage()
{
   var _loc3_ = bg.image._width / (bg.image._xscale / 100) - bg.image.bg._width;
   var _loc2_ = bg.image._height / (bg.image._yscale / 100) - bg.image.bg._height;
   var _loc1_ = bg.image.getBounds();
   offset = new flash.geom.Point(-bg.image._x - _loc1_.xMin * (bg.image._xscale / 100), -bg.image._y - _loc1_.yMin * (bg.image._yscale / 100));
   displacement_map = new flash.filters.DisplacementMapFilter(bmp, offset, channel1, channel2, x_mult, y_mult, mode);
   bmp.draw(displace);
   bg.image.filters = [displacement_map];
}
channel1 = 1;
channel2 = 2;
x_mult = 40;
y_mult = 40;
mode = "clamp";
offset = new flash.geom.Point(-bg.image._x + (bg.image._width - bg.image.bg._width), -bg.image._y + (bg.image._height - bg.image.bg._height));
bmp = new flash.display.BitmapData(425, 245);
displacement_map = new flash.filters.DisplacementMapFilter(bmp, offset, channel1, channel2, x_mult, y_mult, mode);
bmp.draw(displace);
bg.image.filters = [displacement_map];
displace._visible = false;
displace.onEnterFrame = function()
{
   displaceImage();
};
