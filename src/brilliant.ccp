
#include "brilliant.h"

#include "movegen.h"

namespace Stockfish {

MoveClass classify_move(
    const Position& pos,
    Move move,
    Value score,
    Value bestScore
) {
    if (!move.is_ok())
        return MoveClass::Best;

    const int scoreDifference = int(bestScore) - int(score);

    if (scoreDifference > 80)
        return MoveClass::Best;

    if (scoreDifference > 30)
        return MoveClass::Great;

    if (scoreDifference > 10)
        return MoveClass::Tricky;

    if (pos.capture_stage(move))
        return MoveClass::Brilliant;

    return MoveClass::Best;
}

bool is_brilliant_move(const BrilliantMove& move) {
    return move.classification == MoveClass::Brilliant;
}

}
