/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package photoView

public class RectF <: ToString {
    public var left: Float64
    public var top: Float64
    public var right: Float64
    public var bottom: Float64

    public init(left: Float64, top: Float64, right: Float64, bottom: Float64) {
        this.left = left
        this.top = top
        this.right = right
        this.bottom = bottom
    }

    public func setLeft(left: Float64): Unit {
        this.left = left
    }

    public func setTop(top: Float64): Unit {
        this.top = top
    }

    public func setRight(right: Float64): Unit {
        this.right = right
    }

    public func setBottom(bottom: Float64): Unit {
        this.bottom = bottom
    }
    /**
     * @return the rectangle's width. This does not check for a valid rectangle
     * (i.e. left <= right) so the result may be negative.
     */
    public func getWidth(): Float64 {
        return right - left
    }

    /**
     * @return the rectangle's height. This does not check for a valid rectangle
     * (i.e. top <= bottom) so the result may be negative.
     */
    public func getHeight(): Float64 {
        return bottom - top
    }

    public func contains(x: Float64, y: Float64): Bool {
        return left < right && top < bottom // check for empty first
            && x >= left && x < right && y >= top && y < bottom
    }

    public override func toString(): String {
        return "RectF(" + numberToString(left) + ", " + numberToString(top) + ", "
            + numberToString(right) + ", " + numberToString(bottom) + ")"
    }

    private func numberToString(src: Float64): String {
        let source: String = src.toString()
        let split: Array<String> = source.split(".", removeEmpty: true)
        if (split.size == 2) {
            return split[0] + "." + split[1][..2]
        }
        return source
    }
}
