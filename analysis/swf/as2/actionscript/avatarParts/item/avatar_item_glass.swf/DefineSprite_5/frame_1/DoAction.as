this.setMask(_parent.drinkMask);
setColor = new Color(this);
setColor.setRGB(_parent._parent.newHairColor);
onEnterFrame = function()
{
   this._rotation = - _parent._rotation;
};
