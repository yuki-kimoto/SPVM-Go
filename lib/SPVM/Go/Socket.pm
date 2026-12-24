package SPVM::Go::Socket;

1;

=encoding utf8

=head1 Name

SPVM::Go::Socket - Non-blocking Socket File Descriptor Wrapper

=head1 Details

L<Go::Socket|SPVM::Go::Socket> performs non-blocking socket I/O using C<sysread>/C<syswrite> on non-Windows platforms (or C<recv>/C<send> on Windows and explicit C<recv>/C<send> calls), C<connect>, and C<accept> with L<UV::Handle::Poll|SPVM::UV::Handle::Poll> readiness waiting when an operation would block (e.g., C<EAGAIN> / C<EWOULDBLOCK>).

It wraps an existing file descriptor without duplicating or closing the caller's underlying OS file descriptor on L</"close">.

See L<Go::Handle/"Details"> for file descriptor ownership, L<Go::Handle#close|SPVM::Go::Handle/"close"> semantics, and non-blocking/monitoring responsibilities.

=head1 Super Class

L<Go::Handle|SPVM::Go::Handle>

=head1 Usage

  use Go;
  use Go::Socket;
  
  my $socket = Go->new_socket($fd);
  $socket->read(Go->bg, my $buf, 1024);
  $socket->write(Go->bg, "hello");
  $socket->close;

=head1 Fields

=head2 fd

C<has fd : ro int;>

Returns the socket file descriptor.

=head2 opened

C<has opened : virtual ro byte;>

Returns a true value if C<fd> is non-negative.

=head1 Class Methods

=head2 new_socket

C<static method new_socket : L<Go::Socket|SPVM::Go::Socket> ($fd : int);>

Creates a new L<Go::Socket|SPVM::Go::Socket> object for the non-negative file descriptor C<$fd> and attaches a L<UV::Handle::Poll|SPVM::UV::Handle::Poll> handle without duplicating or taking ownership of C<$fd>.

Exceptions:

The file descriptor C<$fd> must be a non-negative number.

UV loop is not initialized.

=head1 Protected Methods

=head2 init_socket

C<protected method init_socket : void ($fd : int);>

Initializes the base L<Go::Handle|SPVM::Go::Handle> state, validates C<$fd>, attaches a L<UV::Handle::Poll|SPVM::UV::Handle::Poll> handle, initializes C<poll_read_stop_ch> and C<poll_write_stop_ch>, and sets C<fd> and C<uv_poll>.

=head1 Instance Methods

=head2 sysread

C<method sysread : int ($context : L<Go::Context|SPVM::Go::Context>, $string : mutable string, $length : int = -1, $offset : int = 0);>

Reads bytes from the socket cooperatively with the goroutine scheduler and context C<$context> using C<Sys-E<gt>sysread> on non-Windows platforms (or C<Sys-E<gt>recv> on Windows), and returns the number of bytes read.

Exceptions:

Same as L</"recv">.

=head2 read

C<method read : int ($context : L<Go::Context|SPVM::Go::Context>, $string : mutable string, $length : int = -1, $offset : int = 0);>

Reads bytes from the socket cooperatively with the goroutine scheduler and context C<$context>. This is equivalent to calling L</"sysread">.

Exceptions:

Same as L</"sysread">.

=head2 recv

C<method recv : L<Sys::Socket::Sockaddr|SPVM::Sys::Socket::Sockaddr> ($context : L<Go::Context|SPVM::Go::Context>, $string : mutable string, $length : int = -1, $flags : int = 0, $offset : int = 0);>

Receives data from the socket cooperatively with the goroutine scheduler and context C<$context> by delegating to C<Sys-E<gt>recv>, and waiting on L</"poll_read"> if a retryable read error occurs.

Returns C<undef> if C<$length> is C<0> or no peer socket address is available; otherwise returns the sender L<Sys::Socket::Sockaddr|SPVM::Sys::Socket::Sockaddr>.

Exceptions:

Go::Context C<$context> must be defined.

The file is already closed.

The C<$string> must be defined.

The offset is out of range.

The length is out of range.

Typed L<UV::Error|SPVM::UV::Error> exceptions (such as L<UV::Error::ECONNABORTED|SPVM::UV::Error::ECONNABORTED>, L<UV::Error::ECANCELED|SPVM::UV::Error::ECANCELED>, L<UV::Error::ECONNRESET|SPVM::UV::Error::ECONNRESET>, L<UV::Error::EPIPE|SPVM::UV::Error::EPIPE>, L<UV::Error::ESHUTDOWN|SPVM::UV::Error::ESHUTDOWN>) for C<Error::System> failures, or non-C<Error::System> exceptions rethrown as-is.

=head2 syswrite

C<method syswrite : int ($context : L<Go::Context|SPVM::Go::Context>, $string : string, $length : int = -1, $offset : int = 0);>

Writes bytes to the socket cooperatively with the goroutine scheduler and context C<$context> using C<Sys-E<gt>syswrite> on non-Windows platforms (or C<Sys-E<gt>send> on Windows), and returns the number of bytes written.

Exceptions:

Same as L</"send">.

=head2 write

C<method write : int ($context : L<Go::Context|SPVM::Go::Context>, $string : string, $length : int = -1, $offset : int = 0);>

Writes bytes to the socket cooperatively with the goroutine scheduler and context C<$context>. This is equivalent to calling L</"syswrite">.

Exceptions:

Same as L</"syswrite">.

=head2 send

C<method send : int ($context : L<Go::Context|SPVM::Go::Context>, $string : string, $flags : int = 0, $to : L<Sys::Socket::Sockaddr|SPVM::Sys::Socket::Sockaddr> = undef, $length : int = -1, $offset : int = 0);>

Sends data to the socket using C<Sys-E<gt>send>, optionally targeting C<$to>, and waits on L</"poll_write"> if a retryable write error occurs.

Exceptions:

Go::Context C<$context> must be defined.

The file is already closed.

The C<$string> must be defined.

The offset is out of range.

The length is out of range.

Typed L<UV::Error|SPVM::UV::Error> exceptions (such as L<UV::Error::ECONNABORTED|SPVM::UV::Error::ECONNABORTED>, L<UV::Error::ECANCELED|SPVM::UV::Error::ECANCELED>, L<UV::Error::ECONNRESET|SPVM::UV::Error::ECONNRESET>, L<UV::Error::EPIPE|SPVM::UV::Error::EPIPE>, L<UV::Error::ESHUTDOWN|SPVM::UV::Error::ESHUTDOWN>) for C<Error::System> failures, or non-C<Error::System> exceptions rethrown as-is.

=head2 poll_read

C<method poll_read : void ($context : L<Go::Context|SPVM::Go::Context>);>

Waits until the socket becomes readable using L<UV::Handle::Poll|SPVM::UV::Handle::Poll> with C<UV_READABLE>.

Exceptions:

The poll is already closed.

The poll is already being polled for read.

Go::Context C<$context> must be defined.

The poll is closed.

Context cancellation or deadline error from C<$context>.

Typed L<UV::Error|SPVM::UV::Error> exceptions (such as L<UV::Error::ECONNABORTED|SPVM::UV::Error::ECONNABORTED>, L<UV::Error::ECANCELED|SPVM::UV::Error::ECANCELED>, L<UV::Error::ECONNRESET|SPVM::UV::Error::ECONNRESET>, L<UV::Error::EPIPE|SPVM::UV::Error::EPIPE>, L<UV::Error::ESHUTDOWN|SPVM::UV::Error::ESHUTDOWN>, or L<UV::Error|SPVM::UV::Error>) on poll failure.

=head2 poll_write

C<method poll_write : void ($context : L<Go::Context|SPVM::Go::Context>);>

Waits until the socket becomes writable using L<UV::Handle::Poll|SPVM::UV::Handle::Poll> with C<UV_WRITABLE>.

Exceptions:

The poll is already closed.

The poll is already being polled for write.

Go::Context C<$context> must be defined.

The poll is closed.

Context cancellation or deadline error from C<$context>.

Typed L<UV::Error|SPVM::UV::Error> exceptions (such as L<UV::Error::ECONNABORTED|SPVM::UV::Error::ECONNABORTED>, L<UV::Error::ECANCELED|SPVM::UV::Error::ECANCELED>, L<UV::Error::ECONNRESET|SPVM::UV::Error::ECONNRESET>, L<UV::Error::EPIPE|SPVM::UV::Error::EPIPE>, L<UV::Error::ESHUTDOWN|SPVM::UV::Error::ESHUTDOWN>, or L<UV::Error|SPVM::UV::Error>) on poll failure.

=head2 connect

C<method connect : void ($context : L<Go::Context|SPVM::Go::Context>, $address : L<Sys::Socket::Sockaddr|SPVM::Sys::Socket::Sockaddr>);>

Connects the socket to C<$address>, waiting on L</"poll_write"> if the connection is in progress.

Exceptions:

Go::Context C<$context> must be defined.

The file is already closed.

The C<$address> must be defined.

Typed L<UV::Error|SPVM::UV::Error> exceptions for C<Error::System> failures, non-C<Error::System> exceptions rethrown as-is, or errors from C<Sys-E<gt>connect>.

Failed to connect with non-zero C<SO_ERROR>.

=head2 accept

C<method accept : int ($context : L<Go::Context|SPVM::Go::Context>, $peer_ref : L<Sys::Socket::Sockaddr|SPVM::Sys::Socket::Sockaddr>[] = undef);>

Accepts an incoming connection on the socket, stores the peer socket address in C<$peer_ref> if provided, and returns the new file descriptor, waiting on L</"poll_read"> if no connection is immediately ready.

Exceptions:

The file is already closed.

Typed L<UV::Error|SPVM::UV::Error> exceptions for C<Error::System> failures, non-C<Error::System> exceptions rethrown as-is, or errors from C<Sys-E<gt>accept>.

=head2 close

C<method close : void ();>

Closes the stop channels, closes the associated L<UV::Handle::Poll|SPVM::UV::Handle::Poll> handle if open, resets C<fd> to C<-1>, and clears C<poll_events> and C<poll_cb>, leaving the caller's socket file descriptor open.

=head2 DESTROY

C<method DESTROY : void ();>

Calls L</"close"> when the object is destroyed.

=head1 See Also

=over 2

=item * L<Go|SPVM::Go>

=item * L<Go::Context|SPVM::Go::Context>

=item * L<Sys::Socket::Sockaddr|SPVM::Sys::Socket::Sockaddr>

=item * L<UV::Handle::Poll|SPVM::UV::Handle::Poll>

=item * L<UV::Error|SPVM::UV::Error>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut
