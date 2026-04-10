return {
    -- default_prog =  { '/opt/homebrew/bin/fish', '-l' }
    default_prog = { '/bin/zsh', '-l' },
    launch_menu = {
        -- { label = 'Fish', args = { '/opt/homebrew/bin/fish', '-l' } },
        { label = 'Zsh',  args = { 'zsh', '-l' } },
        { label = 'Bash', args = { 'bash', '-l' } },
    },
    window_close_confirmation = 'NeverPrompt',
    audible_bell = "Disabled",
    skip_close_confirmation_for_processes_named = {
        'bash',
        'sh',
        'zsh',
        'fish',
        'tmux',
        'nu',
    }
}
