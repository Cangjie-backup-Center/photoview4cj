/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package photoView

public interface OnSwipeListener {
    func onSwipeListener(ableSwipe: Bool): Bool
}

public interface OnPhotoTapListener {
    /**
     * A callback to receive where the user taps on a photo. You will only receive a callback if
     * the user taps on the actual photo, tapping on 'whitespace' will be ignored.
     *
     * @param x    where the user tapped from the of the Drawable, as percentage of the
     *             Drawable width.
     * @param y    where the user tapped from the top of the Drawable, as percentage of the
     *             Drawable height.
     */
    func onPhotoTap(x: Float64, y: Float64): Unit
}

public interface OnDoubleTapListener {
    func onSingleTapConfirmed19(event: GestureEvent): Unit

    func onDoubleTap19(event: GestureEvent): Unit

    func onSingleTapConfirmed(event: GestureEventInterop): Unit

    func onDoubleTap(event: GestureEventInterop): Unit
}

public interface OnLongPressListener {
    func onLongPress19(event: GestureEvent): Unit
    func onLongPress(event: GestureEventInterop): Unit
}

public interface OnMatrixChangedListener {
    /**
     * Callback for when the Matrix displaying the Drawable has changed. This could be because
     * the View's bounds have changed, or the user has zoomed.
     *
     * @param rect - Rectangle displaying the Drawable's new bounds.
     */
    func onMatrixChanged(rect: ?RectF): String
}

public interface OnScaleChangedListener {
    /**
     * Callback for when the scale changes
     *
     * @param scaleFactor the scale factor (less than 1 for zoom out, greater than 1 for zoom in)
     * @param focusX      focal point X position
     * @param focusY      focal point Y position
     */
    func onScaleChange(scaleFactor: Float64, focusX: Float64, focusY: Float64): Unit
}

public interface OnOutsidePhotoTapListener {
    func onOutsidePhotoTap(): Unit
}

public interface OnViewDragListener {

    /**
     * Callback for when the photo is experiencing a drag event. This cannot be invoked when the
     * user is scaling.
     *
     * @param dx The change of the coordinates in the x-direction
     * @param dy The change of the coordinates in the y-direction
     */
    func onDrag(dx: Float64, dy: Float64): Unit
}

public interface OnViewTapListener {

    /**
     * A callback to receive where the user taps on a ImageView. You will receive a callback if
     * the user taps anywhere on the view, tapping on 'whitespace' will not be ignored.
     *
     * @param x    - where the user tapped from the left of the View.
     * @param y    - where the user tapped from the top of the View.
     */
    func onViewTap(x: Float64, y: Float64): Unit
}

public interface OnClickListener {
    func onClick19(event: GestureEvent): Unit
    func onClick(event: GestureEventInterop): Unit
}
