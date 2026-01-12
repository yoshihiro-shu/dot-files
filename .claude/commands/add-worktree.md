---
description: 実装内容からブランチ名を生成し、git worktree で新しいワークツリーを追加
allowed-tools: Bash(git worktree:*), Bash(git branch:*), Bash(cursor:*), Bash(code:*), Bash(ls:*)
argument-hint: [実装内容の説明]
---

## コンテキスト

現在のworktree一覧:
!`git worktree list`

## タスク

以下のステップを実行してください：

### 1. 実装内容の確認

引数で渡された実装内容: `$ARGUMENTS`

引数がない場合は、ユーザーに実装内容を聞いてください。

### 2. ブランチタイプの選択

AskUserQuestion ツールを使って、ユーザーに以下のブランチタイプから選択してもらってください：

| タイプ | 用途 |
|--------|------|
| feature/ | 新機能追加 |
| fix/ | バグ修正 |
| refactor/ | リファクタリング |
| chore/ | その他の作業 |
| add/ | 追加系の作業 |

### 3. ブランチ名の生成

実装内容から英語のスラグを生成してください：
- ケバブケース形式を使用
- 簡潔で分かりやすい英単語を使用
- 3-5単語程度に収める
- 例: 「管理者がユーザーのプランを変更」→ `admin-modify-user-plan`

生成したブランチ名をユーザーに確認してから次に進んでください。

### 4. worktree ディレクトリ名の決定

ブランチ名からディレクトリ名を生成：
- スラッシュとハイフンをアンダースコアに変換
- 例: `add/admin-modify-plan` → `add_admin_modify_plan`
- 作成先: `../{dirname}`（一つ上のディレクトリ）

### 5. git worktree の作成

以下のコマンドを実行：
```bash
git worktree add -b {branch_name} ../{dirname}
```

### 6. エディタで開く

Cursor で新しい worktree を開く：
```bash
cursor ../{dirname}
```

### 7. 完了メッセージ

作成が完了したら、以下の情報を表示：
- 作成したブランチ名
- 作成したディレクトリパス
- worktree を削除する際のコマンド（`git worktree remove ../{dirname}`）
