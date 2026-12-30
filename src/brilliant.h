
#ifndef STOCKFISH_BRILLIANT_H_INCLUDED
#define STOCKFISH_BRILLIANT_H_INCLUDED

#include "position.h"
#include "types.h"

namespace Stockfish {

enum class MoveClass {
    Best,
    Great,
    Tricky,
    Brilliant
};

struct BrilliantMove {
    Move move;
    MoveClass classification;
    Value score;
    bool sacrifice;
};

MoveClass classify_move(
    const Position& pos,
    Move move,
    Value score,
    Value bestScore
);

BrilliantMove analyze_move(
    const Position& pos,
    Move move,
    Value score,
    Value bestScore
);

bool is_brilliant_move(const BrilliantMove& move);

}

#endif
