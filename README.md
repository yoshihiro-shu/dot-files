# Claude Code Dotfiles

Claude Code CLI用の設定ファイルとカスタムコマンド集。

## 前提条件

- [Claude Code CLI](https://claude.ai/code) がインストール済みであること

## インストール

```bash
git clone https://github.com/yoshihiro-shu/dot-files.git
cd dot-files
./install.sh
```

## カスタムコマンド

### /add-worktree

実装内容からブランチ名を自動生成し、git worktreeで新しいワークツリーを作成します。

**使い方:**
```
/add-worktree ユーザー認証機能を追加
```

**フロー:**
1. ブランチタイプを選択（feature/, fix/, refactor/, chore/, add/）
2. 実装内容から英語のケバブケース形式でブランチ名を生成
3. 親ディレクトリにworktreeを作成
4. Cursorエディタで自動起動

### /pr-summary

現在のブランチの変更内容を分析し、PR概要をMarkdown形式で出力します。

**使い方:**
```
/pr-summary
```

**出力内容:**
- ブランチ名
- mainからのコミット履歴
- 変更ファイルの統計

## 設定

`settings.json` には以下の設定が含まれています:

- **permissions**: 各種ツールの許可設定
- **deny**: `kubectl` コマンドは安全性のため禁止

## ディレクトリ構造

```
.claude/
├── commands/
│   ├── add-worktree.md
│   └── pr-summary.md
└── settings.json
```

## アンインストール

```bash
rm ~/.claude
```

バックアップがある場合は復元:
```bash
mv ~/.claude.backup.YYYYMMDD_HHMMSS ~/.claude
```
