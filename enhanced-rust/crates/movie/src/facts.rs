//! What an original's script plainly states: names given a fixed value, such as `funcName = "wallHit"` or
//! `desc = ["Pit", 810, 90]`, and calls with fixed arguments, such as `char1.createNPC(200, 200, 0, 0, "random")`. Scenes
//! describe their floors, exits and people this way. It is read like any other data; what a script works out is the game's
//! business, and written in Rust.
use std::collections::HashMap;
use swf::avm1::{
    read::Reader,
    types::{Action, Value},
};

#[derive(Clone, Debug, PartialEq)]
pub enum Fact {
    Number(f64),
    Text(String),
    Flag(bool),
    Nothing,
    List(Vec<Fact>),
    /// Another thing, by its name: `_parent.tp1`.
    Thing(String),
    /// The clip's own place at the start, and so much more.
    FromX(f64),
    FromY(f64),
}

impl Fact {
    pub fn number(&self) -> Option<f64> {
        if let Fact::Number(n) = self { Some(*n) } else { None }
    }

    pub fn text(&self) -> Option<&str> {
        if let Fact::Text(t) = self { Some(t) } else { None }
    }

    pub fn list(&self) -> Option<&[Fact]> {
        if let Fact::List(l) = self { Some(l) } else { None }
    }
}

#[derive(Clone, Debug, PartialEq)]
pub struct Call {
    /// Empty for a plain function.
    pub object: String,
    pub method: String,
    /// None for an argument that is worked out.
    pub args: Vec<Option<Fact>>,
}

#[derive(Clone, Debug, Default)]
pub struct Facts {
    /// By name, with dots for parts of something: `char1.interaction`.
    pub values: HashMap<String, Fact>,
    pub calls: Vec<Call>,
}

impl Facts {
    pub fn number(&self, name: &str) -> Option<f64> {
        self.values.get(name)?.number()
    }

    pub fn text(&self, name: &str) -> Option<&str> {
        self.values.get(name)?.text()
    }

    pub fn flag(&self, name: &str) -> bool {
        self.values.get(name) == Some(&Fact::Flag(true))
    }

    /// Adds what a script states, up to where it first decides something. Of its functions only those named in `inside` are
    /// looked into.
    pub fn read(&mut self, script: &[u8], version: u8, inside: &[&str]) {
        let encoding = swf::SwfStr::encoding_for_version(version);
        Reading { facts: self, version, encoding, pool: Vec::new(), inside }.block(script);
    }
}

#[derive(Clone)]
enum Item {
    Known(Fact),
    /// Something with a name, whatever it is.
    Name(String),
    Other,
}

impl Item {
    fn text(&self) -> Option<&str> {
        if let Item::Known(Fact::Text(t)) = self { Some(t) } else { None }
    }

    fn fact(self) -> Option<Fact> {
        match self {
            Item::Known(f) => Some(f),
            Item::Name(n) if n == "this._x" => Some(Fact::FromX(0.0)),
            Item::Name(n) if n == "this._y" => Some(Fact::FromY(0.0)),
            Item::Name(n) => Some(Fact::Thing(n)),
            Item::Other => None,
        }
    }
}

struct Reading<'a> {
    facts: &'a mut Facts,
    version: u8,
    encoding: &'static swf::Encoding,
    pool: Vec<String>,
    inside: &'a [&'a str],
}

struct Stack(Vec<Item>);

impl Stack {
    fn pop(&mut self) -> Item {
        self.0.pop().unwrap_or(Item::Other)
    }

    fn args(&mut self) -> Vec<Option<Fact>> {
        let count = self.pop().fact().and_then(|c| c.number()).unwrap_or(0.0) as usize;
        (0..count.min(self.0.len())).map(|_| self.pop().fact()).collect()
    }
}

impl Reading<'_> {
    fn block(&mut self, script: &[u8]) {
        let mut reader = Reader::new(script, self.version);
        let mut stack = Stack(Vec::new());
        while let Ok(action) = reader.read_action() {
            match action {
                Action::End | Action::If(_) | Action::Jump(_) => break,
                Action::ConstantPool(p) => {
                    self.pool = p.strings.iter().map(|s| s.to_str_lossy(self.encoding).into_owned()).collect();
                }
                Action::Push(p) => stack.0.extend(p.values.iter().map(|v| self.value(v))),
                Action::InitArray => {
                    let list: Option<Vec<Fact>> = stack.args().into_iter().collect();
                    stack.0.push(list.map_or(Item::Other, |l| Item::Known(Fact::List(l))));
                }
                Action::SetVariable | Action::DefineLocal => {
                    let value = stack.pop().fact();
                    if let (Some(name), Some(value)) = (stack.pop().text(), value) {
                        self.facts.values.insert(name.to_string(), value);
                    }
                }
                Action::SetMember => {
                    let (value, name, object) = (stack.pop().fact(), stack.pop(), stack.pop());
                    if let (Item::Name(object), Some(name), Some(value)) = (object, name.text(), value) {
                        self.facts.values.insert(format!("{object}.{name}"), value);
                    }
                }
                Action::GetVariable => {
                    let item = match stack.pop().text() {
                        // the one shared value that floors use
                        Some("baseDrag") => Item::Known(Fact::Number(0.7)),
                        Some(name) => Item::Name(name.to_string()),
                        None => Item::Other,
                    };
                    stack.0.push(item);
                }
                Action::GetMember => {
                    let (name, object) = (stack.pop(), stack.pop());
                    stack.0.push(match (object, name.text()) {
                        (Item::Name(object), Some(name)) => Item::Name(format!("{object}.{name}")),
                        _ => Item::Other,
                    });
                }
                Action::CallFunction => {
                    let method = stack.pop();
                    let args = stack.args();
                    if let Some(method) = method.text() {
                        self.facts.calls.push(Call { object: String::new(), method: method.to_string(), args });
                    }
                    stack.0.push(Item::Other);
                }
                Action::CallMethod => {
                    let (method, object) = (stack.pop(), stack.pop());
                    let args = stack.args();
                    if let (Item::Name(object), Some(method)) = (object, method.text()) {
                        self.facts.calls.push(Call { object, method: method.to_string(), args });
                    }
                    stack.0.push(Item::Other);
                }
                Action::NewObject => {
                    stack.pop();
                    stack.args();
                    stack.0.push(Item::Other);
                }
                Action::NewMethod => {
                    stack.pop();
                    stack.pop();
                    stack.args();
                    stack.0.push(Item::Other);
                }
                // functions are stepped over with everything in them
                Action::DefineFunction(f) => self.function(f.name, f.actions, &mut stack),
                Action::DefineFunction2(f) => self.function(f.name, f.actions, &mut stack),
                Action::Pop => _ = stack.pop(),
                Action::Stop | Action::Play => {}
                Action::Add2 | Action::Subtract | Action::Multiply | Action::Divide => {
                    let (b, a) = (stack.pop().fact(), stack.pop().fact());
                    let work = |a: f64, b: f64| match action {
                        Action::Subtract => a - b,
                        Action::Multiply => a * b,
                        Action::Divide => a / b,
                        _ => a + b,
                    };
                    let moves = matches!(action, Action::Add2 | Action::Subtract);
                    stack.0.push(match (a, b) {
                        (Some(Fact::Number(a)), Some(Fact::Number(b))) => Item::Known(Fact::Number(work(a, b))),
                        (Some(Fact::FromX(a)), Some(Fact::Number(b))) if moves => Item::Known(Fact::FromX(work(a, b))),
                        (Some(Fact::FromY(a)), Some(Fact::Number(b))) if moves => Item::Known(Fact::FromY(work(a, b))),
                        _ => Item::Other,
                    });
                }
                _ => stack.0.push(Item::Other),
            }
        }
    }

    fn value(&self, value: &Value) -> Item {
        Item::Known(match value {
            Value::Str(s) => Fact::Text(s.to_str_lossy(self.encoding).into_owned()),
            Value::ConstantPool(i) => Fact::Text(self.pool.get(usize::from(*i)).cloned().unwrap_or_default()),
            Value::Int(n) => Fact::Number((*n).into()),
            Value::Float(n) => Fact::Number((*n).into()),
            Value::Double(n) => Fact::Number(*n),
            Value::Bool(b) => Fact::Flag(*b),
            Value::Null | Value::Undefined => Fact::Nothing,
            Value::Register(_) => return Item::Other,
        })
    }

    fn function(&mut self, name: &swf::SwfStr, actions: &[u8], stack: &mut Stack) {
        if name.is_empty() {
            stack.0.push(Item::Other);
        } else if self.inside.contains(&&*name.to_str_lossy(self.encoding)) {
            self.block(actions);
        }
    }
}
