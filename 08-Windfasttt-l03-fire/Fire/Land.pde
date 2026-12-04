/*
  Land Class - DO NOT MODIFY

  A Land object represents a single square area
  of land in a grid. Land objects are state based,
  and must be in one of the following states:
    TREE
    DIRT
    FIRE
    BURNT

  Land objects change state according to the
  following rules:

    1. FIRE -> BURNT
    2. TREE with any FIRE neighbors -> FIRE
    3. All other states stay the same.
*/


public class Land {

  //display related fields
  private int _size;
  private PVector _corner;

  //current state and next state
  private int _state;
  private int _nextState;


  public Land(int x, int y, int sz, int st) {
    _corner = new PVector(x, y);
    _size = sz;
    _state = st;
  }

  public void display() {
    //set fill color based on state
    if (_state == DIRT) {
      fill(DIRT_COLOR);
    }
    else if (_state == FIRE) {
      fill(FIRE_COLOR);
    }
    else if (_state == BURNT) {
      fill(BURNT_COLOR);
    }
    else if (_state == TREE) {
      fill(TREE_COLOR);
    }
    square(_corner.x, _corner.y, _size);
  }

  //set nextState based on current state and
  //possible neighborState
  public void updateNextState(int neighborState) {
    if (_state == FIRE) {
      _nextState = BURNT;
    }
    else if (_state == TREE && neighborState  == FIRE) {
      _nextState = FIRE;
    }
    else {
      _nextState = _state;
    }
  }//updateState

  public void changeState() {
    _state = _nextState;
  }//changeState

  public int getState() {
    return _state;
  }

}//Land class
