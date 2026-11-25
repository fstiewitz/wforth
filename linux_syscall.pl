use strict;
use warnings;

use JSON;
use File::Map qw(map_file);

map_file my $s, 'table.json';
my $i = decode_json $s;
foreach my $v (@{$i->{syscalls}}) {
    my $name = $v->{name};
    my $num = $v->{number};
    my $l = scalar @{$v->{signature}};
    open(my $fh, ">", "fragments/sys_linux_$name.wf.fr")
        or die "cannot open fragments/sys_linux_$name.wf.fr";
    print $fh "\\ forth word sys-linux-$name\n";
    print $fh ": sys-linux-$name $num linux$l ;\n";
    close $fh;
}

