class entity.ScoreBonus extends entity.Item
{
   var type;
   function ScoreBonus(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "scoreBonus";
   }
}
