class entity.Rock extends entity.Projectile
{
   var type;
   var _rotationRate = 0;
   function Rock(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "rock";
   }
   function init()
   {
      super.init();
      this._rotationRate = utils.Utils.getRandomNumber(-15,15);
   }
   function update()
   {
      super.update();
      super.clip.art._rotation += this._rotationRate;
   }
}
