stop();
onRollOver = _root.useArrow;
onRelease = function()
{
   _parent.fldScreen.text += this._name;
   _parent.numLetters++;
};
fldLetter.text = this._name;
