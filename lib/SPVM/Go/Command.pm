package SPVM::Go::Command;



1;

=encoding utf8

=head1 Name

SPVM::Go::Command - Command Configuration and Execution

=head1 Description

Go::Command class in L<SPVM> represents an external command to be executed, similar to C<exec.Cmd> in the Go programming language.

=head1 Usage

  use Go;
  use Go::Command;
  
  Go->start(method : int () {
    my $cmd = Go::Command->new_command(Go->bg, ["perl", "-e", "print 'Hello';"]);
    my $status = $cmd->run;
  });

=head1 Details

L<Go::Command|SPVM::Go::Command> holds the command path, arguments, environment variables, working directory, standard I/O and extra file descriptors, and context, then executes the command via L<Go::Schedule|SPVM::Go::Schedule>.

=head1 Fields

=head2 path

C<has path : rw string;>

The path to the executable file to run.

=head2 args

C<has args : rw string[];>

The command arguments passed to the executable.

=head2 env

C<has env : rw string[];>

The environment variables for the child process.

=head2 dir

C<has dir : rw string;>

The working directory for the child process.

=head2 stdout

C<has stdout : rw L<Go::Handle|SPVM::Go::Handle>;>

The standard output file or pipe end for the child process.

=head2 stderr

C<has stderr : rw L<Go::Handle|SPVM::Go::Handle>;>

The standard error file or pipe end for the child process.

=head2 stdin

C<has stdin : rw L<Go::Handle|SPVM::Go::Handle>;>

The standard input file or pipe end for the child process.

=head2 extra_files

C<has extra_files : rw L<Go::Handle|SPVM::Go::Handle>[];>

Additional files or pipe ends inherited by the child process starting at file descriptor 3.

=head1 Class Methods

=head2 new_command

C<static method new_command : L<Go::Command|SPVM::Go::Command> ($context : L<Go::Context|SPVM::Go::Context>, $command : string[]);>

Creates a new L<Go::Command|SPVM::Go::Command> object given the context C<$context> and the command arguments C<$command>.

=head1 Instance Methods

=head2 start

C<method start : void ();>

Starts the command without waiting for it to complete.

=head2 wait

C<method wait : long ();>

Waits for the command to exit and returns the combined status value C<($exit_status << 8) | $term_signal>.

=head2 run

C<method run : long ();>

Starts the command and waits for it to finish, returning the combined status value C<($exit_status << 8) | $term_signal>.

=head2 close

C<method close : void ();>

Closes the underlying libuv process handle if it is still open.

=head2 DESTROY

C<method DESTROY : void ();>

Calls C<close> and waits for the process handle cleanup to finish.

=head1 Well Known Child Classes

=head1 See Also

=over 2

=item * L<Go::Handle|SPVM::Go::Handle>

=item * L<Go::Context|SPVM::Go::Context>

=item * L<Go::Schedule|SPVM::Go::Schedule>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut
