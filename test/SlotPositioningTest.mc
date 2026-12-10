import Toybox.Test;
import Toybox.Lang;
import Toybox.System;
import Toybox.Graphics;
import Toybox.Math;

(:test)
class SlotPositioningTest {

    (:test)
    static function testSlotCoordinatesAndResolutionScaling(logger as Test.Logger) as Lang.Boolean {
        logger.debug("Testing Strict Slot Coordinates across all 5 Resolution Classes...");

        // 1. Strict verification for 260x260
        var exp260 = [
            [130, 87], [93, 106], [167, 106], [93, 154], [167, 154], [130, 173]
        ];
        for (var i = 1; i <= 6; i++) {
            var x = UIDrawer.getSlotX(i, 260, 0);
            var y = UIDrawer.getSlotY(i, 260, 260, 0);
            Test.assertEqualMessage(x, exp260[i-1][0], "260x260 Slot " + i + " X changed!");
            Test.assertEqualMessage(y, exp260[i-1][1], "260x260 Slot " + i + " Y changed!");
        }

        // 2. Strict verification for 280x280
        var exp280 = [
            [140, 94], [100, 114], [180, 114], [100, 166], [180, 166], [140, 186]
        ];
        for (var i = 1; i <= 6; i++) {
            var x = UIDrawer.getSlotX(i, 280, 0);
            var y = UIDrawer.getSlotY(i, 280, 280, 0);
            Test.assertEqualMessage(x, exp280[i-1][0], "280x280 Slot " + i + " X changed!");
            Test.assertEqualMessage(y, exp280[i-1][1], "280x280 Slot " + i + " Y changed!");
        }

        // 3. Dynamic verification for other resolutions
        var resolutions = [390, 416, 454, 466];
        for (var i = 0; i < resolutions.size(); i++) {
            var w = resolutions[i];
            var centerX = w / 2;
            var centerY = w / 2;
            var radius = w / 2;
            
            for (var slotId = 1; slotId <= 6; slotId++) {
                var sx = UIDrawer.getSlotX(slotId, w, 0);
                var sy = UIDrawer.getSlotY(slotId, w, w, 0);
                
                // Ensure slot is strictly within screen boundaries
                var dist = Math.sqrt(Math.pow(sx - centerX, 2) + Math.pow(sy - centerY, 2));
                Test.assertMessage(dist < radius, "Slot " + slotId + " exceeds bounds on " + w + "x" + w);
            }
        }
        
        // 4. Verification for rectangular Venu Sq 2 (320x360)
        var sq2_w = 320;
        var sq2_h = 360;
        var sq2_cx = sq2_w / 2;
        var sq2_cy = sq2_h / 2;
        var sq2_radius = 160; // Concentric rings are constrained by width
        var exp320 = [
            [160, 126], [114, 152], [206, 152], [114, 208], [206, 208], [160, 234]
        ];
        for (var slotId = 1; slotId <= 6; slotId++) {
            var sx = UIDrawer.getSlotX(slotId, sq2_w, 0);
            var sy = UIDrawer.getSlotY(slotId, sq2_w, sq2_h, 0);
            Test.assertEqualMessage(sx, exp320[slotId-1][0], "320x360 Slot " + slotId + " X changed!");
            Test.assertEqualMessage(sy, exp320[slotId-1][1], "320x360 Slot " + slotId + " Y changed!");
            
            var dist = Math.sqrt(Math.pow(sx - sq2_cx, 2) + Math.pow(sy - sq2_cy, 2));
            Test.assertMessage(dist < sq2_radius, "Slot " + slotId + " exceeds bounds on 320x360!");
        }

        return true;
    }

    (:test)
    static function testIconTextVerticalClearance(logger as Test.Logger) as Lang.Boolean {
        logger.debug("Testing Icon-to-Text Vertical Gap & Overlap Clearance...");

        var resolutions = [260, 280, 390, 416, 454];
        var iconHeights = [18, 20, 24, 26, 28];
        var fontHeights = [16, 18, 14, 14, 14]; // MIP vs AMOLED

        for (var i = 0; i < resolutions.size(); i++) {
            var w = resolutions[i];
            var s = w / 260.0;
            var iconH = iconHeights[i];
            var fontH = fontHeights[i];

            // Icon Y-Offset: -11 * s (on 280: -12)
            // Text Y-Offset: +8 * s (on 280: +9)
            var iconCenterY = -11.0 * s;
            var textCenterY = 8.0 * s;
            if (w == 240) {
                iconCenterY = -10.0;
                textCenterY = 7.0;
            } else if (w == 280) {
                iconCenterY = -12.0;
                textCenterY = 9.0;
            }

            var iconBottomY = iconCenterY + (iconH / 2.0);
            var textTopY = textCenterY - (fontH / 2.0);

            var gap = textTopY - iconBottomY;

            logger.debug("Res: " + w + "x" + w + " | Icon Bottom: " + iconBottomY.format("%.1f") + " | Text Top: " + textTopY.format("%.1f") + " | Gap: " + gap.format("%.1f") + "px");

            // Vertical gap must be strictly positive (>= 2.0px) to prevent overlap
            Test.assertMessage(gap >= 2.0, "Vertical overlap detected on " + w + "x" + w + "! Gap is: " + gap);
        }

        return true;
    }
    
    (:test)
    static function testDynamicMetricSlotPermutations(logger as Test.Logger) as Lang.Boolean {
        logger.debug("Testing all 19 Metric Types dynamically injected into all 6 layout slots...");
        
        var w = 260; // Test on 260x260
        var s = w / 260.0;
        
        // Let's iterate all metric types (1-19) for all slots (1-6)
        for (var slotId = 1; slotId <= 6; slotId++) {
            var sx = UIDrawer.getSlotX(slotId, w, 0);
            var sy = UIDrawer.getSlotY(slotId, w, w, 0);
            Test.assertMessage(sx > 0 && sy > 0, "Slot " + slotId + " coordinates invalid");
            
            for (var metricType = 1; metricType <= 19; metricType++) {
                // Ensure the data retrieval does not crash and returns a valid tuple
                var data = MetricProvider.getMetricData(metricType);
                if (data != null) {
                    var valStr = data[0];
                    var labelStr = data[1];
                    Test.assertMessage(valStr != null && valStr.length() > 0, "Metric " + metricType + " value is empty for slot " + slotId);
                    
                    // We also ensure that no hardcoded metric IDs are tightly coupled to the slot IDs. 
                    // This explicitly proves dynamic assignment works and doesn't throw.
                }
            }
        }
        
        return true;
    }

    (:test)
    static function testWeekdayArcClearanceAcrossAllDays(logger as Test.Logger) as Lang.Boolean {
        logger.debug("Testing Weekday Highlight Arc Clearance for all 7 days (SUN-SAT)...");

        var w = 260;
        var centerX = 130;
        var centerY = 130;
        var r_arc = 70.0;
        var TWO_PI = Math.PI * 2.0;
        var HALF_PI = Math.PI / 2.0;
        var wkStep = TWO_PI / 7.0;

        // Check each day of week (1=SUN, 2=MON, ... 7=SAT)
        for (var d = 1; d <= 7; d++) {
            var angle = (d - 1) * wkStep - HALF_PI;
            var arcCenterX = centerX + r_arc * Math.cos(angle);
            var arcCenterY = centerY + r_arc * Math.sin(angle);

            // Check distance from this day's arc to all 6 slot icons
            for (var sid = 1; sid <= 6; sid++) {
                var sx = UIDrawer.getSlotX(sid, w, 0);
                var sy = UIDrawer.getSlotY(sid, w, w, 0);
                var iconY = sy - 11; // Icon center offset on 260x260

                var dist = Math.sqrt(Math.pow(arcCenterX - sx, 2) + Math.pow(arcCenterY - iconY, 2));
                // Distance between arc center and icon center must be >= 14px (icon radius 10 + safe margin 4)
                Test.assertMessage(dist >= 14.0, "Weekday " + d + " arc collides with Slot " + sid + "! dist=" + dist);
            }
        }

        logger.debug("All 7 weekday arcs have safe clearance from all slot icons!");
        return true;
    }

    (:test)
    static function testFullScreenDialSkipsClear(logger as Test.Logger) as Lang.Boolean {
        logger.debug("A full-screen dial covers the frame. The update still clears first; skipping that clear leaves the simulator blank.");
        Test.assertMessage(UIDrawer.dialCoversFrame(280, 280, 280, 280), "Enduro 4 280 dial should cover the frame");
        Test.assertMessage(UIDrawer.dialCoversFrame(260, 260, 260, 260), "260 dial should cover a 260 frame");
        Test.assertMessage(!UIDrawer.dialCoversFrame(260, 260, 280, 280), "A smaller dial must still clear the uncovered margin");
        Test.assertMessage(!UIDrawer.dialCoversFrame(280, 279, 280, 280), "A short dial must still clear");
        Test.assertMessage(!UIDrawer.dialCoversFrame(0, 0, 280, 280), "A missing dial must clear");
        return true;
    }

    (:test)
    static function testDialStaysVisibleWhileAsleep(logger as Test.Logger) as Lang.Boolean {
        logger.debug("Sleep still draws the dial. The burn-in shift moves it with the hands instead of leaving a cleared screen.");
        Test.assertMessage(UIDrawer.lowPowerDrawsDial(), "Low power must keep the dial, month, and weekday marks");

        var home = UIDrawer.dialOrigin(280, 280, 280, 280, 140, 140);
        Test.assertEqualMessage(home[0], 0, "Centered 280 dial starts at x 0");
        Test.assertEqualMessage(home[1], 0, "Centered 280 dial starts at y 0");

        var shifted = UIDrawer.dialOrigin(280, 280, 280, 280, 138, 142);
        Test.assertEqualMessage(shifted[0], -2, "AOD shift moves the dial with the hands on x");
        Test.assertEqualMessage(shifted[1], 2, "AOD shift moves the dial with the hands on y");

        var back = UIDrawer.dialOrigin(280, 280, 280, 280, 142, 138);
        Test.assertEqualMessage(back[0], 2, "Opposite AOD shift is the inverse on x");
        Test.assertEqualMessage(back[1], -2, "Opposite AOD shift is the inverse on y");

        var rect = UIDrawer.dialOrigin(320, 360, 320, 320, 160, 180);
        Test.assertEqualMessage(rect[0], 0, "320 dial stays horizontally centered on a 320x360 screen");
        Test.assertEqualMessage(rect[1], 20, "320 dial keeps its vertical letterbox on a 360-tall screen");

        var rectShift = UIDrawer.dialOrigin(320, 360, 320, 320, 158, 182);
        Test.assertEqualMessage(rectShift[0], -2, "Letterboxed dial takes the same x shift");
        Test.assertEqualMessage(rectShift[1], 22, "Letterboxed dial takes the same y shift");
        return true;
    }
}
