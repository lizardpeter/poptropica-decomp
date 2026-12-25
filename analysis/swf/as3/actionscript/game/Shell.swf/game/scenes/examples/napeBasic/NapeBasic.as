package game.scenes.examples.napeBasic
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.MovieClip;
   import game.components.input.Input;
   import game.components.motion.nape.NapePivotJoint;
   import game.components.motion.nape.NapeSpace;
   import game.scene.template.GameScene;
   import game.scene.template.NapeGroup;
   import game.util.EntityUtils;
   import nape.constraint.PivotJoint;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyList;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import nape.space.Space;
   
   public class NapeBasic extends GameScene
   {
      
      private var _napeGroup:NapeGroup;
      
      private var _debug:Boolean = false;
      
      public function NapeBasic()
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
         var inputEntity:Entity = shellApi.inputEntity;
         var input:Input = inputEntity.get(Input) as Input;
         var spaceEntity:Entity = _napeGroup.getEntityById("napeSpace");
         var napeSpace:NapeSpace = spaceEntity.get(NapeSpace);
         var boxSize:int = 80;
         input.inputDown.add(handleDown);
         input.inputUp.add(handleUp);
         addInputConstraint(napeSpace.space);
         addPlatforms(napeSpace.space);
         for(i = 0; i < 5; )
         {
            x = areaWidth / 2;
            y = areaHeight - boxSize * i;
            addBox(x,y - boxSize * 0.5,boxSize,napeSpace.space);
            i++;
         }
         var ballSize:Number = 20;
         addBall(areaWidth * 0.5,100,ballSize,napeSpace.space);
      }
      
      private function addPlatforms(space:Space) : void
      {
         var platform1:Body = new Body(BodyType.STATIC);
         var ramp:Polygon = new Polygon(Polygon.regular(50,150,3));
         ramp.material = Material.rubber();
         platform1.shapes.add(ramp);
         platform1.position.x = 200;
         platform1.position.y = 515;
         platform1.rotation = -1.5707963267948966;
         platform1.space = space;
      }
      
      private function addInputConstraint(space:Space) : void
      {
         var entity:Entity = _napeGroup.creator.createNapeInputPivotJoint(space,true);
         _napeGroup.addEntity(entity);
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
      
      private function handleDown(input:Input) : void
      {
         var i:int = 0;
         var body:Body = null;
         var targetX:Number = super.shellApi.globalToScene(input.target.x,"x");
         var targetY:Number = super.shellApi.globalToScene(input.target.y,"y");
         var mousePoint:Vec2 = Vec2.get(targetX,targetY);
         var bodies:BodyList = _napeGroup.getEntityById("napeSpace").get(NapeSpace).space.bodiesUnderPoint(mousePoint);
         var pivot:PivotJoint = NapePivotJoint(_napeGroup.getEntityById("napeInput").get(NapePivotJoint)).pivotJoint;
         for(i = 0; i < bodies.length; )
         {
            body = bodies.at(i);
            if(body.isDynamic())
            {
               pivot.anchor1.setxy(targetX,targetY);
               pivot.anchor2.set(body.worldPointToLocal(mousePoint,true));
               pivot.body2 = body;
               pivot.active = true;
               break;
            }
            i++;
         }
         mousePoint.dispose();
      }
      
      private function handleUp(input:Input) : void
      {
         var body:Body = null;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var impulse:Vec2 = null;
         var pivot:PivotJoint = NapePivotJoint(_napeGroup.getEntityById("napeInput").get(NapePivotJoint)).pivotJoint;
         if(pivot.active)
         {
            body = pivot.body2;
            pivot.active = false;
            pivot.body2 = null;
            dx = input.target.x - body.position.x;
            dy = input.target.y - body.position.y;
            impulse = Vec2.weak(dx,dy);
            if(impulse.length > 20)
            {
               impulse.length *= 30;
               if(impulse.length > 5000)
               {
                  impulse.length = 5000;
               }
               body.applyImpulse(impulse);
            }
         }
      }
   }
}

