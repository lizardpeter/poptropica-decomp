class entity.Rock extends entity.Projectile
{
   var _rotationRate = 0;
   function Rock(container, x, y, asset) /*: 7 5 6 4 3 */
   {
      super(container, x, y, asset);
      this.type = "rock";
   }
   function init()
   {
      super.init();
      this._rotationRate = utils.Utils.getRandomNumber(-15, 15);
   }
   function update()
   {
      super.update();
      super.__get__clip().art._rotation += this._rotationRate;
   }
}
