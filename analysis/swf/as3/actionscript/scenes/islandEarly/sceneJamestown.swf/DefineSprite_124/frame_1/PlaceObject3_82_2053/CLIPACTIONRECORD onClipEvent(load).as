onClipEvent(load){
   function clickMe()
   {
      if(_parent.haveBucket)
      {
         finish = true;
      }
   }
   function runFinish()
   {
      _parent.bucket._visible = true;
      completed = true;
      _parent.char.avatar.completeEvent("returnBucket");
      _parent.char.avatar.deleteItem(1);
      _parent.checkShip();
   }
   itemNum = 1;
   walky = false;
   talkyText = "Someone has stolen our\nbucket! Without it, we can\'t\nget water from the well!";
   finishText = "Thank you for finding\nthe bucket! We raise our\nwater glasses to you!";
}
