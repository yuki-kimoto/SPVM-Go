use Test::More;

use strict;
use warnings;
use lib 't/lib';

use File::Temp ();

use SPVM 'TestCase::Go::Fsnotify';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

{
  {
    my $tmp_dir = File::Temp->newdir;
    my $tmp_dir_path = "$tmp_dir";
    ok(SPVM::TestCase::Go::Fsnotify->new($tmp_dir_path));
    ok(SPVM::TestCase::Go::Fsnotify->add($tmp_dir_path));
    ok(SPVM::TestCase::Go::Fsnotify->remove($tmp_dir_path));
    ok(SPVM::TestCase::Go::Fsnotify->events($tmp_dir_path));
    ok(SPVM::TestCase::Go::Fsnotify->close($tmp_dir_path));
  }
}

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

done_testing;
