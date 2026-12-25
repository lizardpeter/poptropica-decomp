function action()
{
   if(_parent._parent._parent == _root.char)
   {
      if(this._currentframe == 1)
      {
         this.gotoAndStop("peeking");
      }
      else
      {
         this.gotoAndStop("rabbit");
      }
   }
}
