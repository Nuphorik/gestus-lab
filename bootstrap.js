import { randomBytes } from 'node:crypto';
import { existsSync, readFileSync, writeFileSync } from 'node:fs';
import { createInterface } from 'node:readline/promises';
import { Writable } from 'node:stream';
import { parseEnv } from 'node:util';
import { spawnSync } from 'node:child_process';

if (Number(process.versions.node.split('.')[0]) !== 24) {
    throw new Error('Run bootstrap with Node.js 24.');
}
process.chdir(import.meta.dirname);
const source = existsSync('.env') ? '.env' : '.env.example';
const original = readFileSync(source, 'utf8').replaceAll('\r\n', '\n');
let config = original;

async function passwordPrompt() {
    if (!process.stdin.isTTY || !process.stdout.isTTY) {
        throw new Error('Set ROOT_USER_PASSWORD in .env before starting without a terminal.');
    }
    process.stdout.write('Local demo password from your trainer: ');
    const muted = new Writable({ write(_chunk, _encoding, done) { done(); } });
    const input = createInterface({ input: process.stdin, output: muted, terminal: true });
    try {
        const password = await input.question('');
        if (!/^[A-Za-z0-9_-]+$/.test(password)) {
            throw new Error('Use letters, numbers, underscores or hyphens for the demo password.');
        }
        return password;
    } finally {
        input.close();
        process.stdout.write('\n');
    }
}

async function setting(name, fallback) {
    const pattern = new RegExp('^' + name + '=(.*)$', 'm');
    const match = config.match(pattern);
    if (!match) throw new Error('Missing ' + name + ' in ' + source);
    if (match[1]) return match[1];
    const value = await fallback();
    config = config.replace(pattern, () => name + '=' + value);
    return value;
}

await setting('DATABASE_PORT', () => '55432');
await setting('DATABASE_PASSWORD', () => randomBytes(24).toString('hex'));
await setting('JWT_SECRET', () => randomBytes(64).toString('hex'));
await setting('ROOT_USER_PASSWORD', passwordPrompt);
const api = await setting('SERVER_PORT', () => '8080');
const origin = await setting('CORS_ALLOWED_ORIGIN', () => 'http://localhost:5173');
if (source !== '.env' || config !== original) {
    writeFileSync('.env', config, { mode: 0o600 });
}
if (!existsSync('client/.env.local')) {
    writeFileSync('client/.env.local', 'VITE_API_URL=http://localhost:' + api + '\n');
}

function run(cwd, command, args, env = process.env) {
    const result = spawnSync(command, args, { cwd, env, stdio: 'inherit' });
    if (result.error) throw result.error;
    if (result.status !== 0) process.exit(result.status ?? 1);
}

run('.', 'docker', ['compose', 'up', '-d', '--wait', 'db17']);
if (process.platform === 'win32') {
    run('client', 'cmd.exe', ['/d', '/c', 'npm.cmd', 'ci']);
} else {
    run('client', 'npm', ['ci']);
}
console.log('In a second terminal, open the client folder and run');
console.log('npm run dev -- --port ' + new URL(origin).port + ' --strictPort');
console.log('Open ' + origin + ' once the API starts.');
const env = { ...process.env, ...parseEnv(config), TRAINING_SEED: 'true' };
if (process.platform === 'win32') {
    run('server', 'cmd.exe', ['/d', '/c', 'mvnw.cmd', 'spring-boot:run'], env);
} else {
    run('server', 'bash', ['mvnw', 'spring-boot:run'], env);
}
