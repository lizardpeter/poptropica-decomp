class NpcEffect
{
   function NpcEffect(mc)
   {
      this.clip = mc;
   }
   function humanize(npcChar)
   {
      this.char = npcChar;
      this.avatar = this.char.avatar;
      var _loc2_ = this.avatar.normalSkinColors[Math.floor(Math.random() * this.avatar.normalSkinColors.length)];
      this.tRed = _loc2_ >> 16;
      this.tGreen = 255 & _loc2_ >> 8;
      this.tBlue = 255 & _loc2_;
      this.cRed = this.avatar.skinColor >> 16;
      this.cGreen = 255 & this.avatar.skinColor >> 8;
      this.cBlue = 255 & this.avatar.skinColor;
      var _loc3_ = this.avatar.normalHairColors[Math.floor(Math.random() * this.avatar.normalHairColors.length)];
      this.thRed = _loc3_ >> 16;
      this.thGreen = 255 & _loc3_ >> 8;
      this.thBlue = 255 & _loc3_;
      this.chRed = this.avatar.hairColor >> 16;
      this.chGreen = 255 & this.avatar.hairColor >> 8;
      this.chBlue = 255 & this.avatar.hairColor;
      this.clip.onEnterFrame = mx.utils.Delegate.create(this, this.doHuman);
   }
   function doHuman()
   {
      var _loc4_ = this.tRed - this.cRed;
      var _loc2_ = this.tGreen - this.cGreen;
      var _loc3_ = this.tBlue - this.cBlue;
      if(Math.abs(_loc4_) < 1 && Math.abs(_loc2_) < 1 && Math.abs(_loc3_) < 1)
      {
         this.cRed = this.tRed;
         this.cGreen = this.tGreen;
         this.cBlue = this.tBlue;
         delete this.clip.onEnterFrame;
      }
      else
      {
         this.cRed += (this.tRed - this.cRed) / 10;
         this.cGreen += (this.tGreen - this.cGreen) / 10;
         this.cBlue += (this.tBlue - this.cBlue) / 10;
      }
      this.chRed += (this.thRed - this.chRed) / 10;
      this.chGreen += (this.thGreen - this.chGreen) / 10;
      this.chBlue += (this.thBlue - this.chBlue) / 10;
      this.avatar.changeSkinColor((this.cRed << 16) + (this.cGreen << 8) + this.cBlue);
      this.avatar.doColors();
      this.avatar.hairColor = (this.chRed << 16) + (this.chGreen << 8) + this.chBlue;
      this.avatar.colorHair(this.avatar.pack);
      this.avatar.colorHair(this.avatar.hair);
      this.avatar.colorHair(this.avatar.head.marks);
      this.avatar.colorHair(this.avatar.head.facial);
      this.avatar.colorHair(this.avatar.body.pants);
   }
   function doDestroy()
   {
      delete this.clip.onEnterFrame;
      this.clip.removeMovieClip();
      delete this.clip;
   }
}
