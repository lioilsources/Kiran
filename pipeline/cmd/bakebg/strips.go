package main

import (
	"encoding/json"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"regexp"
	"strings"

	"tyrian-pipeline/internal/bgcheck"
)

// Strips is backgrounds/strips.json, the schema the game reads
// (AssetLibrary.stripKeysFor): per layer either one row of files per level
// or one per density tier.
type Strips struct {
	Version int         `json:"version"`
	Layers  []StripsRow `json:"layers"`
}

// StripsRow is one layer of strips.json.
type StripsRow struct {
	Levels [][]string `json:"levels,omitempty"`
	Tiers  [][]string `json:"tiers,omitempty"`
}

// BuildStrips lays out every slot of set V in strip order.
func BuildStrips() Strips {
	s := Strips{Version: 2, Layers: make([]StripsRow, 4)}
	for l := 0; l < 2; l++ {
		s.Layers[l].Levels = make([][]string, bgcheck.Levels)
	}
	for l := 2; l < 4; l++ {
		s.Layers[l].Tiers = make([][]string, bgcheck.Tiers)
	}
	for _, sl := range bgcheck.Slots() {
		f := sl.Name + ".webp"
		if sl.Layer < 2 {
			s.Layers[sl.Layer].Levels[sl.Level-1] = append(s.Layers[sl.Layer].Levels[sl.Level-1], f)
		} else {
			s.Layers[sl.Layer].Tiers[sl.Tier] = append(s.Layers[sl.Layer].Tiers[sl.Tier], f)
		}
	}
	return s
}

var legacyLayer = regexp.MustCompile(`^layer_\d(_z\d+)?\.(webp|png)$`)

// installStrips copies a skin's baked picks (bgcheck pick -out) into the
// game, writes strips.json and, once every tile is in, removes the tiles of
// the old one-per-zone set. Returns the size of the skin's backgrounds.
func installStrips(picks, assets, skinID string, dryRun bool) (int64, error) {
	src := filepath.Join(picks, skinID, "baked")
	dst := filepath.Join(assets, skinID, "backgrounds")
	slots := bgcheck.Slots()
	for _, sl := range slots {
		if _, err := os.Stat(filepath.Join(src, sl.Name+".webp")); err != nil {
			return 0, fmt.Errorf("%s: no baked %s, run bgcheck pick first", skinID, sl.Name)
		}
	}
	if !dryRun {
		for _, sl := range slots {
			if err := copyFile(filepath.Join(src, sl.Name+".webp"), filepath.Join(dst, sl.Name+".webp")); err != nil {
				return 0, err
			}
		}
		js, _ := json.MarshalIndent(BuildStrips(), "", " ")
		if err := os.WriteFile(filepath.Join(dst, "strips.json"), append(js, '\n'), 0o644); err != nil {
			return 0, err
		}
		entries, _ := os.ReadDir(dst)
		for _, e := range entries {
			if legacyLayer.MatchString(e.Name()) {
				if err := os.Remove(filepath.Join(dst, e.Name())); err != nil {
					return 0, err
				}
			}
		}
	}
	var size int64
	dir := dst
	if dryRun {
		dir = src
	}
	entries, _ := os.ReadDir(dir)
	for _, e := range entries {
		if strings.HasSuffix(e.Name(), ".webp") || e.Name() == "strips.json" {
			if fi, err := e.Info(); err == nil {
				size += fi.Size()
			}
		}
	}
	return size, nil
}

func copyFile(from, to string) error {
	in, err := os.Open(from)
	if err != nil {
		return err
	}
	defer in.Close()
	out, err := os.Create(to)
	if err != nil {
		return err
	}
	if _, err := io.Copy(out, in); err != nil {
		out.Close()
		return err
	}
	return out.Close()
}
