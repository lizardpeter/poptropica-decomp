stop();
onRollOver = _root.useArrow;
onRelease = function()
{
   _parent.fldScreen.text += this._name;
   _parent.numLetters = _parent.numLetters + 1;
};
fldLetter.text = this._name;
