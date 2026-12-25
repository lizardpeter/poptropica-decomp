class game.gui.SwordRow extends MovieClip
{
   var description;
   var highlight;
   var itemNum;
   var onRelease;
   var onRollOut;
   var onRollOver;
   var origScale;
   var starRating;
   var sword;
   var swordFrame;
   var swordName;
   var selected = false;
   var lsOnly = false;
   var owned = false;
   function SwordRow()
   {
      super();
      this.sword = this.sword;
      this.origScale = this.sword._xscale;
      this.highlight = this.highlight;
      this.highlight._visible = false;
      this.onRollOver = this.OnRollOver;
      this.onRollOut = this.OnRollOut;
      this.onRelease = this.OnRelease;
   }
   function Init($object)
   {
      this.swordName = $object.name;
      this.description = $object.description;
      this.starRating = $object.rating;
      this.swordFrame = $object.sword;
      this.itemNum = $object.itemNum;
      this.sword.gotoAndStop($object.sword);
      if($object.lsOnly == true)
      {
         this.lsOnly = true;
      }
      return this;
   }
   function Select()
   {
      this.highlight._visible = true;
      this.selected = true;
      this._parent._parent.swordNameTXT.text = this.swordName;
      this._parent._parent.descriptionTXT.text = this.description;
      this._parent._parent.stars.gotoAndStop(this.starRating);
      this._parent._parent.stars._visible = true;
      this._parent._parent._parent._parent.sword.hilt.gotoAndStop(this.swordFrame);
      _root.camera.scene.char.avatar.FunBrain_so.data.LSSword = this.swordFrame;
      game.gui.SwordSelection.selectedSword = {swordName:this.swordName,description:this.description,stars:this.starRating};
   }
   function UnSelect()
   {
      this.highlight._visible = false;
      this.selected = false;
   }
   function SoftSelect()
   {
      this._parent._parent.swordNameTXT.text = this.swordName;
      this._parent._parent.descriptionTXT.text = this.description;
      this._parent._parent.stars.gotoAndStop(this.starRating);
      this._parent._parent.stars._visible = true;
      this._parent._parent.powerTXT._visible = true;
   }
   function OnRollOver()
   {
      _root.pointer.gotoAndStop("click");
      com.greensock.TweenLite.to(this.sword,0.3,{_xscale:this.origScale + 5,_yscale:this.origScale + 5});
      this.SoftSelect();
   }
   function OnRollOut()
   {
      _root.pointer.gotoAndStop("arrow");
      com.greensock.TweenLite.to(this.sword,0.3,{_xscale:this.origScale,_yscale:this.origScale});
      if(this.owned != true)
      {
         this._parent._parent.swordNameTXT.text = "Get New Swords in the Store!";
         this._parent._parent.descriptionTXT.text = "Mouse over them for info!";
         this._parent._parent.stars._visible = false;
         this._parent._parent.powerTXT._visible = false;
      }
      else
      {
         this._parent._parent.swordNameTXT.text = game.gui.SwordSelection.selectedSword.swordName;
         this._parent._parent.descriptionTXT.text = game.gui.SwordSelection.selectedSword.description;
         this._parent._parent.stars.gotoAndStop(game.gui.SwordSelection.selectedSword.stars);
         this._parent._parent.stars._visible = true;
         this._parent._parent.powerTXT._visible = true;
      }
   }
   function OnRelease()
   {
      if(game.gui.SwordSelection.checkItem(this.itemNum) || this.lsOnly == true || this.itemNum == 9999)
      {
         game.gui.SwordSelection.SelectSwordByName(this.swordFrame);
      }
      else
      {
         this._parent._parent._parent.gotoAndStop(1);
         _root.loadStoreCardNum = this.itemNum;
         _root.loadStore = true;
         _root.loadStoreCard = true;
         _root.popup("stats.swf",true);
      }
   }
}
