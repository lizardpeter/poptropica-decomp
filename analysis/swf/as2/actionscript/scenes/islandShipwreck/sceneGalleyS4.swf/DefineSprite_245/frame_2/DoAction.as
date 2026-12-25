function fallMove()
{
   movement();
   if(this._y >= this._parent.firstPlatform._y)
   {
      this.onEnterFrame = normalMove;
   }
}
function normalMove()
{
   movement();
   hitTests();
}
this.onEnterFrame = fallMove;
