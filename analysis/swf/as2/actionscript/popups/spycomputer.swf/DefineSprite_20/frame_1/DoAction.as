stop();
onRollOver = _root.useArrow;
onRelease = function()
{
   if(_parent.numLetters > 0)
   {
      _parent.numLetters = _parent.numLetters - 1;
      _parent.fldScreen.lastLength = _parent.fldScreen.length - 1;
      _parent.fldScreen.replaceText(_parent.fldScreen.lastLength,_parent.fldScreen.length,"");
   }
};
fldLetter.text = this._name;
