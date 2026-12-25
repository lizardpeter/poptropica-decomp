onClipEvent(load){
   function clickMe()
   {
      if(_parent.haveFlag && _parent.settler3.completed && _parent.settler4.completed)
      {
         finish = true;
      }
      else if(_parent.haveFlag && (_parent.settler3.completed != true || _parent.settler4.completed != true))
      {
         finish2 = true;
      }
   }
   function runFinish()
   {
      _parent.flag._visible = true;
      completed = true;
      _parent.char.avatar.completeEvent("returnFlag");
      _parent.char.avatar.deleteItem(3);
      _parent.checkShip();
   }
   itemNum = 3;
   walky = false;
   talkyText = "We used to fly our flag\nto signal the ships to shore,\nbut the flag was lost. Now\nnobody comes to visit!";
   finishText = "Huzzah! You brought back\nour flag! Now the ships\ncan come to shore!";
   finishText2 = "Huzzah! Our flag! As soon as\nwe get the rest of our\npossesions back I\'ll raise it.";
}
