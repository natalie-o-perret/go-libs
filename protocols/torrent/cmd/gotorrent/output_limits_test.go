package main

import (
	"fmt"
	"os"
	"path/filepath"
	"testing"

	"github.com/natalie-o-perret/go-libs/protocols/torrent/bencode"
)

func TestRunDownloadManyFiles(t *testing.T) {
	files := make([]any, 128)
	for i := range files {
		files[i] = map[string]any{"length": int64(0), "path": []any{fmt.Sprintf("file-%03d", i)}}
	}
	encoded, err := bencode.EncodeToString(map[string]any{"info": map[string]any{
		"files": files, "name": "files", "piece length": int64(16384), "pieces": "",
	}})
	if err != nil {
		t.Fatal(err)
	}
	torrentPath := writeTorrentFile(t, []byte(encoded))
	destination := filepath.Join(t.TempDir(), "files")
	var runErr error
	captureStdout(func() { runErr = runDownload([]string{"-o", destination, torrentPath}) })
	if runErr != nil {
		t.Fatalf("runDownload: %v", runErr)
	}
	entries, err := os.ReadDir(destination)
	if err != nil || len(entries) != len(files) {
		t.Fatalf("published %d files, want %d: %v", len(entries), len(files), err)
	}
}
