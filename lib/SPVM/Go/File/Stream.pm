package SPVM::Go::File::Stream;



1;

=encoding utf8

=head1 Name

SPVM::Go::File::Stream - Non-blocking Stream File Descriptor Wrapper

=head1 Description

L<Go::File::Stream|SPVM::Go::File::Stream> class in L<SPVM> represents a non-blocking stream file descriptor backed by a libuv stream handle.

=head1 Super Class

L<Go::File|SPVM::Go::File>

=head1 Usage

  use Go;
  use Go::File;
  
  my $stream = Go::File->new_pipe_end($fd);
  $stream->read(Go->bg, my $buf, 1024);
  $stream->write(Go->bg, "hello");
  $stream->close;

=head1 Details

L<Go::File::Stream|SPVM::Go::File::Stream> provides non-blocking C<read>, C<write>, and C<close> operations integrated with the goroutine scheduler and L<Go::Context|SPVM::Go::Context>.

=head1 Instance Methods

=head2 read

C<method read : int ($context : L<Go::Context|SPVM::Go::Context>, $string : mutable string, $length : int = -1, $offset : int = 0);>

Reads bytes from the stream into C<$string> cooperatively with the goroutine scheduler and context C<$context>.

=head2 write

C<method write : int ($context : L<Go::Context|SPVM::Go::Context>, $string : string, $length : int = -1, $offset : int = 0);>

Writes bytes from C<$string> to the stream cooperatively with the goroutine scheduler and context C<$context>.

=head2 close

C<method close : void ();>

Cancels any active operation, closes the libuv stream handle if present, and marks the file as closed unless C<no_close> is set.

=head2 set_uv_stream

C<method set_uv_stream : void ($uv_stream : L<UV::Handle::Stream|SPVM::UV::Handle::Stream>);>

Attaches an initialized L<UV::Handle::Stream|SPVM::UV::Handle::Stream> handle C<$uv_stream> to a pipe-end object and marks it as opened.

=head1 Well Known Child Classes

=over 2

=item * L<Go::File::Stream::Pipe|SPVM::Go::File::Stream::Pipe>

=item * L<Go::File::Stream::TCP|SPVM::Go::File::Stream::TCP>

=back

=head1 See Also

=over 2

=item * L<Go::File|SPVM::Go::File>

=item * L<Go::Context|SPVM::Go::Context>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut
