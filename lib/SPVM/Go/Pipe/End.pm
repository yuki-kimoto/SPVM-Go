package SPVM::Go::Pipe::End;

1;

=encoding utf8

=head1 Name

SPVM::Go::Pipe::End - Pipe File Descriptor Wrapper

=head1 Description

L<Go::Pipe::End|SPVM::Go::Pipe::End> class in L<SPVM> represents a pipe endpoint stream backed by a libuv pipe handle (L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe>).

=head1 Super Class

L<Go::Handle|SPVM::Go::Handle>

=head1 Usage

  use Go;
  use Go::Pipe::End;
  
  my $pipe = Go->new_pipe_end($fd);
  $pipe->write(Go->bg, "hello");
  $pipe->close;
  
  my $prepared = Go->prepare_pipe_end;
  $prepared->set_uv_pipe($uv_pipe);

=head1 Details

L<Go::Pipe::End|SPVM::Go::Pipe::End> manages pipe stream handles for non-blocking I/O and L<Go::Command|SPVM::Go::Command> standard or extra pipes, providing cooperative C<read>, C<write>, and L</"close"> operations integrated with the goroutine scheduler and L<Go::Context|SPVM::Go::Context>.

See L<Go::Handle/"Details"> for file descriptor ownership, L<Go::Handle#close|SPVM::Go::Handle/"close"> semantics, and non-blocking/monitoring responsibilities.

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

C<static method new_pipe_end : L<Go::Pipe::End|SPVM::Go::Pipe::End> ($fd : int);>

Duplicates C<$fd>, initializes a L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe> on the scheduler's event loop, opens it, and returns a new L<Go::Pipe::End|SPVM::Go::Pipe::End> object.

=head2 prepare_pipe_end

C<static method prepare_pipe_end : L<Go::Pipe::End|SPVM::Go::Pipe::End> ();>

Creates a prepared L<Go::Pipe::End|SPVM::Go::Pipe::End> object so that a L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe> handle can be attached before opening.

=head1 Instance Methods

=head2 read

C<method read : int ($context : L<Go::Context|SPVM::Go::Context>, $string : mutable string, $length : int = -1, $offset : int = 0);>

Reads bytes from the pipe into C<$string> cooperatively with the goroutine scheduler and context C<$context>. Returns C<0> on C<UV_EOF> or when C<$length> is C<0>.

On a successful read, C<$string> is resized to C<$offset + $nread> and the read bytes are copied starting at C<$offset>; if an exception is thrown, C<$string> is not modified.

Throws an exception if C<$context> or C<$string> is C<undef>, the pipe is already being read, C<uv_pipe> is C<undef>, C<$offset> or C<$length> is out of range, the handle is closed, C<$context> is cancelled or timed out, or a libuv read error occurs.

=head2 write

C<method write : int ($context : L<Go::Context|SPVM::Go::Context>, $string : string, $length : int = -1, $offset : int = 0);>

Writes bytes from C<$string> to the pipe cooperatively with the goroutine scheduler and context C<$context>. Returns the number of bytes written (C<$length>), and throws an exception on context cancellation, closed state, or libuv write errors.

=head2 close

C<method close : void ();>

Closes the underlying L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe> handle if open, resets C<fd> to C<-1>, and closes and clears any active read/write wait channels.

=head2 DESTROY

C<method DESTROY : void ();>

Calls L</"close"> when the object is destroyed.

=head1 See Also

=over 2

=item * L<Go|SPVM::Go>

=item * L<Go::Handle|SPVM::Go::Handle>

=item * L<Go::Context|SPVM::Go::Context>

=item * L<Go::Channel|SPVM::Go::Channel>

=item * L<Go::Select|SPVM::Go::Select>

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
