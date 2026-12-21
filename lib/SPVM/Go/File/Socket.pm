package SPVM::Go::File::Socket;

1;

=encoding utf8

=head1 Name

SPVM::Go::File::Socket - Non-blocking Socket File Descriptor Wrapper

=head1 Description

L<Go::File::Socket|SPVM::Go::File::Socket> class in L<SPVM> represents a non-blocking socket file descriptor wrapper (for TCP, UDP, and other sockets) backed by L<Go::Poll|SPVM::Go::Poll>.

=head1 Super Class

L<Go::File|SPVM::Go::File>

=head1 Usage

  use Go;
  use Go::File::Socket;
  
  my $socket = Go->new_socket($fd);
  $socket->read(Go->bg, my $buf, 1024);
  $socket->write(Go->bg, "hello");
  $socket->close;

=head1 Details

L<Go::File::Socket|SPVM::Go::File::Socket> performs non-blocking socket I/O using C<recvfrom> and C<sendto> with L<Go::Poll|SPVM::Go::Poll> readiness waiting when an operation would block (e.g., C<EAGAIN> / C<EWOULDBLOCK>).

It wraps an existing file descriptor without duplicating or closing the caller's underlying OS file descriptor on L</"close">.

=head1 Fields

=head2 fd

C<has fd : ro int;>

Returns the socket file descriptor.

=head2 opened

C<has opened : virtual ro byte;>

Returns a true value if C<fd> is non-negative.

=head1 Class Methods

=head2 new_socket

C<static method new_socket : L<Go::File::Socket|SPVM::Go::File::Socket> ($fd : int);>

Creates a new L<Go::File::Socket|SPVM::Go::File::Socket> object for the non-negative file descriptor C<$fd> and attaches a L<Go::Poll|SPVM::Go::Poll> handle without duplicating or taking ownership of C<$fd>.

=head1 Protected Methods

=head2 init_socket

C<protected method init_socket : void ($fd : int);>

Initializes the base L<Go::File|SPVM::Go::File> state, validates C<$fd>, attaches a L<Go::Poll|SPVM::Go::Poll> handle, and sets C<fd> and C<go_poll>.

=head1 Instance Methods

=head2 read

C<method read : int ($context : L<Go::Context|SPVM::Go::Context>, $string : mutable string, $length : int = -1, $offset : int = 0);>

Reads bytes from the socket cooperatively with the goroutine scheduler and context C<$context>. This is equivalent to calling L</"read_to"> with C<$from_ref> set to C<undef>.

=head2 write

C<method write : int ($context : L<Go::Context|SPVM::Go::Context>, $string : string, $length : int = -1, $offset : int = 0);>

Writes bytes to the socket cooperatively with the goroutine scheduler and context C<$context>. This is equivalent to calling L</"write_to"> with C<$to> set to C<undef>.

=head2 read_to

C<method read_to : int ($context : L<Go::Context|SPVM::Go::Context>, $string : mutable string, $from_ref : L<Sys::Socket::Sockaddr[]|SPVM::Sys::Socket::Sockaddr> = undef, $length : int = -1, $offset : int = 0);>

Receives data from the socket using C<recvfrom>, optionally storing the sender address in C<$from_ref>, and waits on L<Go::Poll|SPVM::Go::Poll> if a retryable read error occurs.

=head2 write_to

C<method write_to : int ($context : L<Go::Context|SPVM::Go::Context>, $string : string, $to : L<Sys::Socket::Sockaddr|SPVM::Sys::Socket::Sockaddr> = undef, $length : int = -1, $offset : int = 0);>

Sends data to the socket using C<sendto>, optionally targeting C<$to>, and waits on L<Go::Poll|SPVM::Go::Poll> if a retryable write error occurs.

=head2 close

C<method close : void ();>

Closes the associated L<Go::Poll|SPVM::Go::Poll> handle if open, leaving the caller's socket file descriptor open.

=head2 DESTROY

C<method DESTROY : void ();>

Calls L</"close"> when the object is destroyed.

=head1 See Also

=over 2

=item * L<Go|SPVM::Go>

=item * L<Go::File|SPVM::Go::File>

=item * L<Go::Poll|SPVM::Go::Poll>

=item * L<Go::Context|SPVM::Go::Context>

=item * L<Sys::Socket::Sockaddr|SPVM::Sys::Socket::Sockaddr>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut