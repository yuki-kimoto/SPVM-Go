package SPVM::Go::File::Stream::TCP;



1;

=encoding utf8

=head1 Name

SPVM::Go::File::Stream::TCP - TCP Stream File Descriptor Wrapper

=head1 Description

L<Go::File::Stream::TCP|SPVM::Go::File::Stream::TCP> class in L<SPVM> represents a TCP socket stream backed by a libuv TCP handle.

=head1 Super Class

L<Go::File::Stream|SPVM::Go::File::Stream>

=head1 Usage

  use Go;
  use Go::File;
  
  my $tcp = Go::File->new_tcp($fd);
  $tcp->write(Go->bg, "hello");
  $tcp->close;

=head1 Details

L<Go::File::Stream::TCP|SPVM::Go::File::Stream::TCP> wraps duplicated TCP socket descriptors and libuv TCP handles for non-blocking stream I/O.

=head1 See Also

=over 2

=item * L<Go::File::Stream|SPVM::Go::File::Stream>

=item * L<Go::File|SPVM::Go::File>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut
