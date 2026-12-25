function grow()
{
   if(grown)
   {
      onEnterFrame = growDown;
   }
   else
   {
      onEnterFrame = growUp;
   }
}
function growUp()
{
   if(char._yscale < newScale)
   {
      char.charScale *= 1.05;
      char._yscale *= 1.05;
      char._xscale *= 1.05;
   }
   else
   {
      grown = true;
      delete onEnterFrame;
   }
}
function wait()
{
   t++;
   if(t > 120)
   {
      onEnterFrame = growDown;
   }
}
function growDown()
{
   if(char._yscale > startScale)
   {
      char.charScale *= 0.95;
      char._yscale *= 0.95;
      char._xscale *= 0.95;
   }
   else
   {
      grown = false;
      delete onEnterFrame;
   }
}
char = _parent._parent._parent;
startScale = char.charScale;
newScale = 170;
grown = false;
