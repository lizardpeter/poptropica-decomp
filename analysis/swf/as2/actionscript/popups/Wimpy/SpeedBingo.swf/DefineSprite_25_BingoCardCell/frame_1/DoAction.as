var isMarked = false;
this.onPress = function()
{
   this._parent._parent._parent.troll._y += 20;
   this._parent.addStar();
   var _loc2_;
   if(this._parent._parent._parent.numberAvailable(Number(label_txt.text)))
   {
      this._parent._parent._parent.correctMatches++;
      _loc2_ = Math.round(Math.random() * 10);
      _loc2_ < 5 ? bg.gotoAndStop(3) : bg.gotoAndStop(2);
      this.label_txt.text = "";
      this.isMarked = true;
      this._parent.checkForWin();
      delete this.onPress;
   }
   else if(this._name == "cell12")
   {
      bg.gotoAndStop(2);
      delete this.onPress;
      this.onPress = null;
   }
};
