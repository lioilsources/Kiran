package main

import "testing"

func TestBuildStripsMatchesTheGame(t *testing.T) {
	s := BuildStrips()
	if s.Version != 2 || len(s.Layers) != 4 {
		t.Fatalf("got %+v", s)
	}
	if len(s.Layers[0].Levels) != 7 || len(s.Layers[0].Levels[3]) != 3 || s.Layers[0].Levels[3][1] != "layer_0_z3_b.webp" {
		t.Errorf("sky: %v", s.Layers[0].Levels)
	}
	if len(s.Layers[2].Tiers) != 4 || len(s.Layers[2].Tiers[0]) != 3 || len(s.Layers[3].Tiers[3]) != 4 {
		t.Errorf("pools: %v %v", s.Layers[2].Tiers, s.Layers[3].Tiers)
	}
	if !legacyLayer.MatchString("layer_2_z4.webp") || !legacyLayer.MatchString("layer_0.png") || legacyLayer.MatchString("layer_0_z3_b.webp") || legacyLayer.MatchString("layer_2_d1_1.webp") {
		t.Error("legacy pattern")
	}
}
