#!/usr/bin/env node
const path = require('path');
const os = require('os');
const fs = require('fs');
const { execSync } = require('child_process');

let input = '';
process.stdin.on('data', chunk => input += chunk);
process.stdin.on('end', () => {
    try {
        const data = JSON.parse(input);

        const model = data.model?.display_name || 'Claude';
        const dir = data.workspace?.current_dir || '';
        const dirName = path.basename(dir) || '~';
        const cost = data.cost?.total_cost_usd || 0;
        const durationMs = data.cost?.total_duration_ms || 0;
        const pct = Math.floor(data.context_window?.used_percentage || 0);

        const CYAN = '\x1b[36m', GREEN = '\x1b[32m', YELLOW = '\x1b[33m', RED = '\x1b[31m', GRAY = '\x1b[90m', RESET = '\x1b[0m';
        const barColor = pct >= 90 ? RED : pct >= 70 ? YELLOW : GREEN;

        const mins = Math.floor(durationMs / 60000);
        const secs = Math.floor((durationMs % 60000) / 1000);
        const filled = Math.floor(pct / 10);
        const bar = '█'.repeat(filled) + '░'.repeat(10 - filled);

        // Git 缓存机制
        const CACHE_FILE = path.join(os.tmpdir(), 'statusline-git-cache');
        const CACHE_MAX_AGE = 5; // 5秒

        const cacheIsStale = () => {
            if (!fs.existsSync(CACHE_FILE)) return true;
            const stats = fs.statSync(CACHE_FILE);
            return (Date.now() - stats.mtimeMs) / 1000 > CACHE_MAX_AGE;
        };

        let gitInfo = '';
        if (cacheIsStale()) {
            try {
                execSync('git rev-parse --git-dir', { cwd: dir, stdio: 'ignore', timeout: 100 });

                const branch = execSync('git branch --show-current', {
                    cwd: dir,
                    encoding: 'utf8',
                    timeout: 100
                }).trim();

                const staged = execSync('git diff --cached --numstat', {
                    cwd: dir,
                    encoding: 'utf8',
                    timeout: 100
                }).trim().split('\n').filter(Boolean).length;

                const modified = execSync('git diff --numstat', {
                    cwd: dir,
                    encoding: 'utf8',
                    timeout: 100
                }).trim().split('\n').filter(Boolean).length;

                fs.writeFileSync(CACHE_FILE, `${branch}|${staged}|${modified}`);
            } catch {
                fs.writeFileSync(CACHE_FILE, '||');
            }
        }

        const cacheContent = fs.readFileSync(CACHE_FILE, 'utf8').trim();
        const [branch, staged, modified] = cacheContent.split('|');

        if (branch) {
            const stagedNum = parseInt(staged) || 0;
            const modifiedNum = parseInt(modified) || 0;
            const stagedColor = stagedNum > 0 ? GREEN : GRAY;
            const modifiedColor = modifiedNum > 0 ? YELLOW : GRAY;
            const status = `${stagedColor}✓${stagedNum}${RESET} ${modifiedColor}~${modifiedNum}${RESET}`;
            gitInfo = ` | 🌿 ${branch} ${status}`;
        }

        console.log(`${CYAN}[${model}]${RESET} 📁 ${dirName}${gitInfo}`);
        console.log(`${barColor}${bar}${RESET} ${pct}% | ${YELLOW}$${cost.toFixed(2)}${RESET} |⏱️ ${mins}m ${secs}s`);

    } catch (err) {
        console.log('[Claude] 就绪');
    }
});
