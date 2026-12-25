function update()
{
   gFloatingLabel.update(_root.camera.scene._xmouse, _root.camera.scene._ymouse);
}
var gCampaignName = "PoptropicaBooksLunarColonyVendorCart";
var gClickURL1 = "http://www.amazon.com/gp/product/0448463547/ref=as_li_tf_tl?ie=UTF8&camp=1789&creative=9325&creativeASIN=0448463547&linkCode=as2&tag=poptropica-20";
var gClickURL2 = "http://www.amazon.com/gp/product/0448477947/ref=as_li_tf_tl?ie=UTF8&camp=1789&creative=9325&creativeASIN=0448477947&linkCode=as2&tag=poptropica-20";
bg._x = bgVector._x;
bg._y = bgVector._y;
var bgBitmap = new flash.display.BitmapData(bgVector._width + 10, bgVector._height + 10, true, 16777215);
bg.attachBitmap(bgBitmap, bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
var loader = new MovieClipLoader();
var gFloatingLabel;
gFloatingLabel = new ui.FloatingLabel(_root.camera.scene, "externalAssets/popupLabel.swf");
_root.trackCampaign(gCampaignName, "Impressions");
storeBtn1.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "ClickedCart", "Lunar Colony");
   getURL(gClickURL1, "_blank");
   gFloatingLabel.hide();
};
storeBtn2.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "ClickedCart", "Space Travel");
   getURL(gClickURL2, "_blank");
   gFloatingLabel.hide();
};
this.onEnterFrame = Delegate.create(this, update);
storeBtn1.onRollOver = storeBtn2.onRollOver = function()
{
   _root.useArrow();
   gFloatingLabel.show("CLICK HERE TO LEARN MORE");
};
storeBtn1.onRollOut = storeBtn2.onRollOut = storeBtn1.onDragOut = storeBtn2.onDragOut = function()
{
   gFloatingLabel.hide();
};
