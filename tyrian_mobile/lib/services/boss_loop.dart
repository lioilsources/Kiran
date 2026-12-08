import 'dart:ui' as ui;

/// A boss's idle loop rendered by Wan 2.2 (Apache 2.0) from its own sprite:
/// one sheet of [frames] cells, [cols] to a row, each cell [cell] pixels
/// square. A cell holds the whole render canvas, which is [pad] times the
/// sprite (the creature's wings may beat past the sprite's box).
/// The first frame follows the last: it loops.
class BossLoop {
  BossLoop({
    required this.image,
    required this.frames,
    required this.cols,
    required this.cell,
    required this.fps,
    required this.pad,
  });

  factory BossLoop.fromJson(ui.Image image, Map<String, dynamic> j) => BossLoop(
        image: image,
        frames: j['frames'] as int,
        cols: j['cols'] as int,
        cell: j['cell'] as int,
        fps: (j['fps'] as num).toDouble(),
        pad: (j['pad'] as num).toDouble(),
      );

  final ui.Image image;
  final int frames, cols, cell;
  final double fps, pad;

  /// The cell to show [t] seconds into the loop.
  ui.Rect frameAt(double t) {
    final i = (t * fps).floor() % frames;
    final c = i < 0 ? i + frames : i;
    return ui.Rect.fromLTWH(((c % cols) * cell).toDouble(),
        ((c ~/ cols) * cell).toDouble(), cell.toDouble(), cell.toDouble());
  }
}
