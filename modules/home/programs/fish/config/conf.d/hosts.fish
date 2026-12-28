set file $__fish_config_dir/conf.d/hosts/$hostname.fish

test -e $file
and source $file
