# WordTime
Stuart Rankin\
December 2026

## Summary
Small program that runs on watchOS that presents the time as an English phrase, not as a dial. However, the time can also be seen as superimposed pie charts (one for the hour and one for the minute).

I used Claude to generate code for one of the word conversions but the rest is mine.

## Usage
There are three modes:
1. Naive word mode, which uses a simple numeric to English conversion.
2. Better word mode (written by Claude to my spec) that uses more conversational English to display the time.
3. Pie charts - the outer pie chart is the minute and the inner is the hour. It has no labels and is not necessarily the easiest type of clock to read at a glance.

## Demo

This video shows WordTime running on a simulator. I tap to move to different clock types.

https://github.com/user-attachments/assets/2fee8232-c5df-4996-a18c-01a162b9dc69

