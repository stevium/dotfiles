export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8
export LC_TIME=en_AU.UTF-8

if [[ $(uname -s) = Darwin ]]; then
  # Override insanely low open file limits on macOS.
  ulimit -n 65536
  ulimit -u 1064

  # Mitigate: https://github.blog/2022-04-12-git-security-vulnerability-announced/
  export GIT_CEILING_DIRECTORIES=/Users
else
  export GIT_CEILING_DIRECTORIES=/home
fi

if [ -d "$HOME/.zshenv.d" ]; then
  for EXTENSION_FILE in $(find $HOME/.zshenv.d/ -name '*.zsh'); do
    source "$EXTENSION_FILE"
  done
fi

export LocalDev_AdxDbName=C2DDWH4MS
export LocalDev_AzureSignalRHubName_CustomerRedirectApp=customerWebAppNotifications4MS
export LocalDev_StorageAccountConnectionString="DefaultEndpointsProtocol=https;AccountName=c2ddevstacc4ms;AccountKey=rCYWdKfiBIduPbD+mHqpEqMBkng4EooD7szdccUOgEw6m5nzpdrT5T3oRdQCxFB7vsWJnzb8GKoo+AStBXl03w==;EndpointSuffix=core.windows.net"
export LocalDev_AzureSignalRHubName_Backoffice=notifications4MS
export LocalDevK8s_EventHubsAssignedPartitionIds=16
export LocalDev_EventHubsAssignedPartitionIds=17
export AZURE_TENANT_ID=37dd9c20-3b39-4252-9298-e429ecdc9b1a
export AZURE_CLIENT_SECRET=54B8Q~AKj7TZ~3Q0y5INADll6M2rSqUXtTw3Ebv.
export AZURE_CLIENT_ID=38f73e2e-a0a2-4a9c-aa34-62c52a295df5

export NVM_DIR=/opt/homebrew/opt/nvm
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export PATH="$HOME/.pyenv/bin:$PATH"
eval "$(/opt/homebrew/bin/pyenv init --path)"
# eval "$(pyenv virtualenv-init -)"

export PATH=$PATH:~/bin/openapitools/
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
export JAVA_HOME="/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home"
export DYLD_LIBRARY_PATH="/opt/homebrew/opt/openssl@3/lib"`
