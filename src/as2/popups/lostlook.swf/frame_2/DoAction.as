function hideButtons()
{
   takeClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
}
_root.popupBack.btnClose._visible = false;
a = _root.avatar;
c = _root.char;
gender = a.FunBrain_so.data.gender;
_root.useArrow();
btnGirl.onRelease = function()
{
   hideButtons();
   _root.trackCampaign("", "LookLost", "Reset as Girl", gender);
   a.createRandomParts(0, "both");
   a.savePartsToSO();
   c.loadScene(_root.desc, c._x, c._y);
};
btnBoy.onRelease = function()
{
   hideButtons();
   _root.trackCampaign("", "LookLost", "Reset as Boy", gender);
   a.createRandomParts(1, "both");
   a.savePartsToSO();
   c.loadScene(_root.desc, c._x, c._y);
};
btnHome.onRelease = function()
{
   hideButtons();
   _root.trackCampaign("", "LookLost", "Returned Home", gender);
   getURL("index.php", "_self");
};
