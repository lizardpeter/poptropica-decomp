groundClip = _parent.mp;
this.onEnterFrame = function()
{
   movement();
   hitTests();
   wheel1._rotation += speed * 2;
   wheel2._rotation += speed * 2;
};
