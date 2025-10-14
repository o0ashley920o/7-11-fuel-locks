if [ -f "./your-subdirectory/yarn.lock" ]; then
  echo "manager=yarn" >> $GITHUB_OUTPUT
  echo "command=install" >> $GITHUB_OUTPUT
  echo "runner=yarn" >> $GITHUB_OUTPUT
  echo "lockfile=yarn.lock" >> $GITHUB_OUTPUT
  exit 0
elif [ -f "./your-subdirectory/package.json" ]; then
  echo "manager=npm" >> $GITHUB_OUTPUT
  echo "command=ci" >> $GITHUB_OUTPUT
  echo "runner=npx --no-install" >> $GITHUB_OUTPUT
  echo "lockfile=package-lock.json" >> $GITHUB_OUTPUT
  exit 0
else
  echo "Unable to determine package manager"
  exit 1
fi