char = _root.camera.scene.char;
btnColor1.eColor = 12076612;
btnColor2.eColor = 6824864;
btnColor3.eColor = 15300159;
btnColor4.eColor = 2657598;
btnColor5.eColor = 1471460;
btnColor6.eColor = 16566607;
btnColor1.col = "Red";
btnColor2.col = "Purple";
btnColor3.col = "Orange";
btnColor4.col = "Green";
btnColor5.col = "Blue";
btnColor6.col = "Yellow";
i = 1;
while(i <= 6)
{
   this["btnColor" + i].onRelease = function()
   {
      _root.FrootLoopsColor = this.eColor;
      _root.FrootLoopsChoice = "Colored Character " + this.col;
      i = 1;
      while(i <= 6)
      {
         this._parent["btnColor" + i].gotoAndStop(1);
         i++;
      }
      this.gotoAndStop(2);
   };
   i++;
}
btnColor1.onRelease();
btnUse.onRelease = function()
{
   _root.selectCharacter = function()
   {
      delete char.onPress;
      if(!this.camera.scene.common)
      {
         delete char.onRollOver;
      }
      this.useWardrobe = false;
      this.useSelectCharacter = false;
      this.navBar.wardrobeSelect._visible = false;
      var _loc3_ = new flash.geom.ColorTransform();
      _loc3_.rgb = _root.FrootLoopsColor;
      _loc3_.redMultiplier = _loc3_.redOffset / 255;
      _loc3_.greenMultiplier = _loc3_.greenOffset / 255;
      _loc3_.blueMultiplier = _loc3_.blueOffset / 255;
      _loc3_.redOffset /= 4;
      _loc3_.greenOffset /= 4;
      _loc3_.blueOffset /= 4;
      var _loc4_ = new flash.geom.Transform(_root.selectedCharacter);
      _loc4_.colorTransform = _loc3_;
      trace("color picked : " + _root.FrootLoopsChoice);
      this.selectedCharacter.action("pop");
      _root.trackCampaign("FrootLoopsPhase1_2010","Clicked",_root.FrootLoopsChoice);
   };
   char.onPress = function()
   {
      _root.selectedCharacter = this;
      _root.selectCharacter();
   };
   if(!_root.camera.scene.common)
   {
      char.onRollOver = _root.useArrow;
   }
   _root.useWardrobe = true;
   _root.useSelectCharacter = true;
   _root.navBar.wardrobeSelect._visible = true;
   _root.navBar.wardrobeSelect.gotoAndPlay(1);
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
btnVisitWebsite.onRelease = function()
{
   getURL(gClickURL,"_blank");
   _root.trackCampaign(gCampaignName,"ClickToSponsor","Color Card");
};
interactive = true;
