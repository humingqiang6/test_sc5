package main

import (
	"fmt"
	"math/rand"
	"os"
	"strings"
	"time"
)

// Define constants to simulate enum values
type Color int

const (
	Red Color = iota
	Green
	Blue
	Custom
)

// ColorInfo holds information about custom colors
type ColorInfo struct {
	R, G, B uint8
	Name    string
}

// Function to simulate match behavior with switch statement
func describeColor(color Color, info *ColorInfo) string {
	switch color {
	case Red:
		return "This is red color"
	case Green:
		return "This is green color"
	case Blue:
		return "This is blue color"
	case Custom:
		if info != nil {
			return fmt.Sprintf("Custom color %s with RGB(%d, %d, %d)", info.Name, info.R, info.G, info.B)
		}
		return "Custom color with unspecified values"
	default:
		return "Unknown color"
	}
}

// Generate a random filename
func generateRandomFilename() string {
	rand.Seed(time.Now().UnixNano())
	chars := "abcdefghijklmnopqrstuvwxyz0123456789"
	var sb strings.Builder
	
	sb.WriteString("/workspace/output_")
	for i := 0; i < 10; i++ {
		sb.WriteByte(chars[rand.Intn(len(chars))])
	}
	sb.WriteString(".txt")
	
	return sb.String()
}

func main() {
	// Create different color values to test
	colors := []struct {
		color Color
		info  *ColorInfo
	}{
		{Red, nil},
		{Green, nil},
		{Blue, nil},
		{Custom, &ColorInfo{255, 165, 0, "Orange"}},
		{Custom, &ColorInfo{128, 0, 128, "Purple"}},
	}

	// Process each color and collect results
	var output strings.Builder
	output.WriteString("Color descriptions using switch (similar to match):\n")
	output.WriteString("===============================\n")
	
	for _, c := range colors {
		description := describeColor(c.color, c.info)
		output.WriteString(fmt.Sprintf("%v -> %s\n", c.color, description))
	}

	// Generate a random filename and write to it
	filename := generateRandomFilename()
	err := os.WriteFile(filename, []byte(output.String()), 0644)
	if err != nil {
		fmt.Printf("Error writing to file: %v\n", err)
		return
	}
	
	fmt.Printf("Output written to file: %s\n", filename)
	fmt.Print(output.String())
}