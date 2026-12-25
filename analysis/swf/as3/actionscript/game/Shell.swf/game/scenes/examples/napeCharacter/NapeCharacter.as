package game.scenes.examples.napeCharacter
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.MovieClip;
   import game.components.motion.nape.NapeSpace;
   import game.scene.template.NapeGroup;
   import game.scene.template.PlatformerGameScene;
   import game.util.EntityUtils;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import nape.space.Space;
   
   public class NapeCharacter extends PlatformerGameScene
   {
      
      private var _napeGroup:NapeGroup;
      
      private var _debug:Boolean = false;
      
      public function NapeCharacter()
      {
         super();
      }
      
      override public function loaded() : void
      {
         setup();
         super.loaded();
      }
      
      private function setup() : void
      {
         var i:int = 0;
         var x:int = 0;
         var y:int = 0;
         _napeGroup = new NapeGroup();
         _napeGroup.setupGameScene(this,_debug);
         var areaWidth:int = super.sceneData.bounds.width;
         var areaHeight:int = super.sceneData.bounds.height;
         var spaceEntity:Entity = _napeGroup.getEntityById("napeSpace");
         var napeSpace:NapeSpace = spaceEntity.get(NapeSpace);
         var boxSize:int = 78;
         for(i = 0; i < 5; )
         {
            x = 1400;
            y = areaHeight - boxSize * i;
            addBox(x,y - boxSize * 0.5,boxSize,napeSpace.space);
            i++;
         }
         var ballSize:Number = 20;
         addBall(areaWidth * 0.5,100,ballSize,napeSpace.space);
         addColliderToPlayer();
      }
      
      private function addColliderToPlayer() : void
      {
         var playerBody:Body = new Body(BodyType.DYNAMIC);
         playerBody.shapes.add(new Polygon(Polygon.box(40,80)));
         playerBody.mass = 100;
         _napeGroup.makeNapeCollider(super.player,playerBody);
      }
      
      private function addBox(x:int, y:int, size:*, space:Space) : void
      {
         var box:Body = new Body(BodyType.DYNAMIC);
         box.shapes.add(new Polygon(Polygon.box(size,size)));
         var entity:Entity = _napeGroup.creator.createNapeObject(x,y,space,box);
         EntityUtils.loadAndSetToDisplay(super.hitContainer,"scenes/examples/scenePhysics/box.swf",entity,this,setupNapeObject);
      }
      
      private function addBall(x:int, y:int, size:Number, space:Space) : void
      {
         var ballShape:Circle = new Circle(size);
         ballShape.material = Material.rubber();
         var ball:Body = new Body(BodyType.DYNAMIC);
         ball.shapes.add(ballShape);
         ball.angularVel = 1;
         var entity:Entity = _napeGroup.creator.createNapeObject(x,y,space,ball,"ball");
         EntityUtils.loadAndSetToDisplay(super.hitContainer,"scenes/examples/standaloneMotion/ball2.swf",entity,this,setupNapeObject);
      }
      
      private function setupNapeObject(display:MovieClip, entity:Entity) : void
      {
         if(_debug)
         {
            Display(entity.get(Display)).visible = false;
         }
         _napeGroup.addEntity(entity);
      }
   }
}

