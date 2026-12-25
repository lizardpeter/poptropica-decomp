refArt._visible = false;
onEnterFrame = function()
{
   if(_parent.sharedContent.isLoaded)
   {
      delete onEnterFrame;
      _parent.sharedContent.makeCrowd("crowdSingle", this);
   }
};
