package com.maxzrb.piliexo

import org.junit.Assert.assertEquals
import org.junit.Test

class AppVolumeBoostTest {
    @Test
    fun unityAndBelowHaveNoBoost() {
        assertEquals(0, appVolumeBoostMillibels(0f))
        assertEquals(0, appVolumeBoostMillibels(1f))
        assertEquals(0, appVolumeBoostMillibels(Float.NaN))
    }

    @Test
    fun boostUsesMpvCubicCurve() {
        assertEquals(1057, appVolumeBoostMillibels(1.5f))
        assertEquals(1806, appVolumeBoostMillibels(2f))
        assertEquals(1806, appVolumeBoostMillibels(3f))
    }

    @Test
    fun playerLevelUsesMpvCubicCurve() {
        assertEquals(0.125f, appVolumePlayerLevel(0.5f), 0.0001f)
        assertEquals(1f, appVolumePlayerLevel(1f), 0.0001f)
        assertEquals(1f, appVolumePlayerLevel(1.5f), 0.0001f)
        assertEquals(1f, appVolumePlayerLevel(Float.NaN), 0.0001f)
    }
}
