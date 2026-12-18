# SmarterASP Linux worker

Use a private, persistent application directory outside the web root.
Check that Python App supports a long-running foreground command and outbound
Telegram MTProto connections. A WSGI-only entry point or an idle-recycled
website cannot guarantee continuous operation.

Select Python 3.12 and install Git. In the app virtual environment run
`python -m pip install -r deploy/smarterasp/requirements.txt` and
`python -m pip check`. FFmpeg and MediaInfo enable media commands.

Set API_ID, API_HASH and SESSION through private environment settings.
For a single instance with persistent writable storage, Ultroid defaults to
a local database. For external Redis set REDIS_URI and REDIS_PASSWORD.
Keep the working directory private because the worker writes state and logs.

Set the worker command to `python worker.py` with one instance and automatic
restart on failure. Verify startup logs and a response to `.ping` in Telegram
Saved Messages. Confirm the response again after restarting the worker.

## Windows server alternative

This deployment targets a Windows server with administrative access and
permission to run a persistent Python process. Ultroid maintains an outbound
Telegram connection. An IIS website alone does not provide the worker lifecycle
it requires. Confirm your plan supports this process and outbound Telegram
MTProto and Redis connections before uploading credentials.

1. Install 64-bit Python 3.12 with the Python launcher, Git, FFmpeg and MediaInfo.
   Make the command-line tools available on the task account's PATH.
2. Clone this repository to a private directory outside the IIS site root. Run
   `deploy\smarterasp\install.cmd` from Command Prompt using the account that will
   run the worker. Package installation needs access to PyPI and GitHub.
   The installer omits the optional Instagrapi and TgCrypto packages to avoid
   requiring a native compiler for those legacy dependencies.
3. Copy `.env.sample` to `.env` and set `API_ID`, `API_HASH`, `SESSION`,
   `REDIS_URI`, and `REDIS_PASSWORD` as applicable. Use a private Redis service
   reachable from the server. Restrict access to the directory to the worker
   account and administrators. Keep `.env` and session files out of Git and IIS.
4. Run `deploy\smarterasp\run.cmd` in Command Prompt. Confirm the worker connects
   and responds to a command such as `.ping` in Saved Messages, using your
   configured command prefix.
5. Register a Windows Task Scheduler task that runs at system startup under the
   worker account, including when that account is logged out. Set the program
   to `cmd.exe`, arguments to `/c deploy\smarterasp\run.cmd`, and **Start in** to
   the absolute repository path. Disable the execution time limit, enable
   restart on failure, and select **Do not start a new instance**. Stop the
   foreground worker before starting the scheduled task. Restart the server
   and verify the Telegram command again.
