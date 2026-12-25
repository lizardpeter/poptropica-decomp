function makePuff(clip)
{
   clip._visible = true;
   i = 1;
   while(i <= 20)
   {
      puff = attachMovie("Puff","puff" + i,i);
      puff._rotation = Math.random() * 360;
      puff._xscale = puff._yscale = Math.random() * 40 + 80;
      puff.velX = Math.random() * 40 - 20;
      puff.velY = Math.random() * 40 - 20;
      puff.step = Math.random() * 10 + 10;
      puff._x = clip._x;
      puff._y = clip._y;
      puff.onEnterFrame = function()
      {
         this.velX *= damp;
         this.velY *= damp;
         this._x += this.velX;
         this._y += this.velY;
         this._xscale = this._yscale -= this.step;
         if(this._xscale <= 0)
         {
            this.removeMovieClip();
         }
      };
      i++;
   }
}
function getItem(clip)
{
   eventName = "gotHauntedItem" + clip.num;
   if(!_root.avatar.checkEvent(eventName))
   {
      _root.avatar.completeEvent(eventName);
      choiceName = "Haunted Item " + clip.num;
      _root.trackCampaign("","ObjectCollected",choiceName);
   }
   clip._visible = false;
   curItem = this["item" + nextNum];
   nextNum++;
   curItem.gotoAndStop(clip.num);
   makePuff(curItem);
   _root.camera.scene.checkItems();
}
function showLight()
{
   if(!_root.avatar.checkEvent("litHauntedLantern"))
   {
      _root.avatar.completeEvent("litHauntedLantern");
   }
   i = 1;
   while(i <= 6)
   {
      item = this["item" + i];
      item.item6.nextFrame();
      i++;
   }
}
function clearItems()
{
   wait = 0;
   makePuff(item1);
   item1._visible = false;
   onEnterFrame = function()
   {
      wait++;
      if(wait == 10)
      {
         makePuff(item2);
         item2._visible = false;
      }
      if(wait == 20)
      {
         makePuff(item3);
         item3._visible = false;
      }
      if(wait == 30)
      {
         makePuff(item4);
         item4._visible = false;
      }
      if(wait == 40)
      {
         makePuff(item5);
         item5._visible = false;
      }
      if(wait == 50)
      {
         makePuff(item6);
         item6._visible = false;
      }
      if(wait == 60)
      {
         delete onEnterFrame;
         _root.camera.scene.panToPunch();
      }
   };
}
if(_root.avatar.checkEvent("wonHaunted"))
{
   this.removeMovieClip();
}
damp = 0.7;
itemList = [];
nextNum = 1;
i = 1;
while(i <= 6)
{
   item = this["item" + i];
   item._visible = false;
   i++;
}
i = 1;
while(i <= 6)
{
   eventName = "gotHauntedItem" + i;
   if(_root.avatar.checkEvent(eventName))
   {
      itemList.push(i);
   }
   i++;
}
i = 0;
while(i < itemList.length)
{
   item = this["item" + (i + 1)];
   item.gotoAndStop(itemList[i]);
   item._visible = true;
   nextNum++;
   i++;
}
if(_root.avatar.checkEvent("litHauntedLantern"))
{
   showLight();
}
