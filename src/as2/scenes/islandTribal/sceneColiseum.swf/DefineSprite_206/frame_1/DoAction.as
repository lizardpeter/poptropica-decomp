refArt._visible = false;
onEnterFrame = function()
{
   if(_parent._parent._parent.sharedContent.isLoaded)
   {
      delete onEnterFrame;
      _parent._parent._parent.sharedContent.makeCrowd("crowdFar", this);
   }
};
