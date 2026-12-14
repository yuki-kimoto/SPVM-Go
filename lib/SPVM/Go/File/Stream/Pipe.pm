package SPVM::Go::File::Stream::Pipe;



1;

=encoding utf8

=head1 Name

SPVM::Go::File::Stream::Pipe - Pipe Stream File Descriptor Wrapper

=head1 Description

L<Go::File::Stream::Pipe|SPVM::Go::File::Stream::Pipe> class in L<SPVM> represents a pipe endpoint stream backed by a libuv pipe handle.

=head1 Super Class

L<Go::File::Stream|SPVM::Go::File::Stream>

=head1 Usage

  use Go;
  use Go::File;
  
  my $pipe = Go::File->new_pipe_end($fd);
  $pipe->write(Go->bg, "hello");
  $pipe->close;

=head1 Details

L<Go::File::Stream::Pipe|SPVM::Go::File::Stream::Pipe> manages pipe stream handles for non-blocking I/O and L<Go::Cmd|SPVM::Go::Cmd> standard or extra pipes.

=head1 Instance Methods

=head2 set_pipe_end_uv_stream

C<method set_pipe_end_uv_stream : void ($uv_pipe : L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe>);>

Attaches an initialized L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe> handle C<$uv_pipe> to a pipe-end object and marks it as opened.

=head1 See Also

=over 2

=item * L<Go::File::Stream|SPVM::Go::File::Stream>

=item * L<Go::File|SPVM::Go::File>

=item * L<Go::Cmd|SPVM::Go::Cmd>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut
