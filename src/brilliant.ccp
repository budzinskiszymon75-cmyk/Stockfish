
#include "brilliant.h"

namespace Stockfish {

MoveClass classify_move(
    const Position&,
    Move move,
    Value score,
    Value bestScore
) {
    if (!move.is_ok())
        return MoveClass::Best;

    const int difference = int(bestScore) - int(score);

    if (difference > 80)
        return MoveClass::Best;

    if (difference > 30)
        return MoveClass::Great;

    if (difference > 10)
        return MoveClass::Tricky;

    return MoveClass::Best;
}

bool is_brilliant_move(const BrilliantMove& move) {
    return move.classification == MoveClass::Brilliant;
}

}
