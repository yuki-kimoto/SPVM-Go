use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::Go::Exec';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

ok(SPVM::TestCase::Go::Exec->basic);

ok(SPVM::TestCase::Go::Exec->context_done);

ok(SPVM::TestCase::Go::Exec->context_deadline);

ok(SPVM::TestCase::Go::Exec->context_extra);

if ($^O eq 'MSWin32') {
  diag "[TODO]Skip extra_files tests in Windows.";
}
else {
  ok(SPVM::TestCase::Go::Exec->stdout);

  ok(SPVM::TestCase::Go::Exec->stderr);

  ok(SPVM::TestCase::Go::Exec->extra_files);

  ok(SPVM::TestCase::Go::Exec->env);

  ok(SPVM::TestCase::Go::Exec->stdin);

  ok(SPVM::TestCase::Go::Exec->pipe_extra);

  ok(SPVM::TestCase::Go::Exec->new_file);
}

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

done_testing;
