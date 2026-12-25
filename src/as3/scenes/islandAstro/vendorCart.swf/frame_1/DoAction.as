function update()
{
   gFloatingLabel.update(_root.camera.scene._xmouse, _root.camera.scene._ymouse);
}
var gCampaignName = "PoptropicaBooksAstroKnightsVendorCart";
var gClickURL = "http://www.amazon.com/gp/product/0448461994/ref=as_li_tf_tl?ie=UTF8&camp=1789&creative=9325&creativeASIN=0448461994&linkCode=as2&tag=poptropica-20";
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
storeBtn.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "ClickedCart");
   getURL(gClickURL, "_blank");
   gFloatingLabel.hide();
};
this.onEnterFrame = Delegate.create(this, update);
storeBtn.onRollOver = function()
{
   _root.useArrow();
   gFloatingLabel.show("CLICK HERE TO LEARN MORE");
};
storeBtn.onRollOut = storeBtn.onDragOut = function()
{
   gFloatingLabel.hide();
};
