stop();
factor = Math.random() * 0.5 + 0.5;
fldDigit._y = (- Math.abs(_parent._parent.targetAngle - _parent._parent.angle)) / factor - 9;
onEnterFrame = function()
{
   fldDigit._y = (- Math.abs(_parent._parent.targetAngle - _parent._parent.angle)) / factor - 9;
};
