package SPVM::Go::File::Pipe;

1;

=encoding utf8

=head1 Name

SPVM::Go::File::Pipe - Pipe File Descriptor Wrapper

=head1 Description

L<Go::File::Pipe|SPVM::Go::File::Pipe> class in L<SPVM> represents a pipe endpoint stream backed by a libuv pipe handle (L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe>).

=head1 Super Class

L<Go::File|SPVM::Go::File>

=head1 Usage

  use Go;
  use Go::File::Pipe;
  
  my $pipe = Go->new_pipe_end($fd);
  $pipe->write(Go->bg, "hello");
  $pipe->close;
  
  my $prepared = Go->prepare_pipe_end;
  $prepared->set_uv_pipe($uv_pipe);

=head1 Details

L<Go::File::Pipe|SPVM::Go::File::Pipe> manages pipe stream handles for non-blocking I/O and L<Go::Command|SPVM::Go::Command> standard or extra pipes, providing cooperative C<read>, C<write>, and C<close> operations integrated with the goroutine scheduler and L<Go::Context|SPVM::Go::Context>.

=head1 Fields

=head2 uv_pipe

C<has uv_pipe : rw L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe>;>

Gets or sets the underlying L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe> handle. Getting or setting is only allowed on a prepared pipe (created via L</"prepare_pipe_end">), and setting is rejected if the pipe is already opened or C<undef>.

=head2 fd

C<has fd : ro int;>

Returns the duplicated file descriptor associated with the pipe. Accessing it on a prepared pipe throws an exception.

=head2 opened

C<has opened : virtual ro byte;>

Returns a true value if C<uv_pipe> is defined and not closing.

=head1 Class Methods

=head2 new_pipe_end

C<static method new_pipe_end : L<Go::File::Pipe|SPVM::Go::File::Pipe> ($fd : int);>

Duplicates C<$fd>, initializes a L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe> on the scheduler's event loop, opens it, and returns a new L<Go::File::Pipe|SPVM::Go::File::Pipe> object.

=head2 prepare_pipe_end

C<static method prepare_pipe_end : L<Go::File::Pipe|SPVM::Go::File::Pipe> ();>

Creates a prepared L<Go::File::Pipe|SPVM::Go::File::Pipe> object so that a L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe> handle can be attached before opening.

=head1 Instance Methods

=head2 read

C<method read : int ($context : L<Go::Context|SPVM::Go::Context>, $string : mutable string, $length : int = -1, $offset : int = 0);>

Reads bytes from the pipe into C<$string> cooperatively with the goroutine scheduler and context C<$context>.

=head2 write

C<method write : int ($context : L<Go::Context|SPVM::Go::Context>, $string : string, $length : int = -1, $offset : int = 0);>

Writes bytes from C<$string> to the pipe cooperatively with the goroutine scheduler and context C<$context>.

=head2 close

C<method close : void ();>

Cancels any active read/write wait channels, closes the underlying L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe> handle if open, and resets C<fd>.

=head2 DESTROY

C<method DESTROY : void ();>

Calls L</"close"> when the object is destroyed.

=head1 See Also

=over 2

=item * L<Go|SPVM::Go>

=item * L<Go::File|SPVM::Go::File>

=item * L<Go::Context|SPVM::Go::Context>

=item * L<Go::Command|SPVM::Go::Command>

=item * L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut
