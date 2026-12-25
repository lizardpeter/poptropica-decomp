pantsColor = null;
questOnly = true;
if(_parent._parent._parent._name == "char")
{
   _parent._parent.pantsFrame = 1;
   _parent._parent.savePartsToSO();
   gotoAndStop(1);
}
