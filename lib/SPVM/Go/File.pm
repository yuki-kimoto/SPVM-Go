package SPVM::Go::File;

1;

=encoding utf8

=head1 Name

SPVM::Go::File - Raw File Descriptor Wrapper

=head1 Description

L<Go::File|SPVM::Go::File> class in L<SPVM> represents a raw operating system file descriptor.

=head1 Super Class

L<Go::Handle|SPVM::Go::Handle>

=head1 Usage

  use Go;
  use Go::File;
  
  my $file = Go::File->new_file($fd);
  $file->write(Go->bg, "hello");

=head1 Details

L<Go::File|SPVM::Go::File> wraps existing file descriptors such as standard input, output, and error without libuv stream handles.

See L<Go::Handle/"Details"> for file descriptor ownership, L<Go::Handle#close|SPVM::Go::Handle/"close"> semantics, and non-blocking/monitoring responsibilities.

=head1 Class Variables

=head2 STDIN

C<our $STDIN : ro L<Go::File|SPVM::Go::File>;>

Standard input file wrapping the file descriptor from C<Sys-E<gt>fileno(Sys-E<gt>STDIN)>.

=head2 STDOUT

C<our $STDOUT : ro L<Go::File|SPVM::Go::File>;>

Standard output file wrapping the file descriptor from C<Sys-E<gt>fileno(Sys-E<gt>STDOUT)>.

=head2 STDERR

C<our $STDERR : ro L<Go::File|SPVM::Go::File>;>

Standard error file wrapping the file descriptor from C<Sys-E<gt>fileno(Sys-E<gt>STDERR)>.

=head1 Fields

=head2 opened

C<has opened : virtual ro byte;>

Returns a true value if C<fd> is greater than or equal to C<0>.

=head1 Class Methods

=head2 new_file

C<static method new_file : L<Go::File|SPVM::Go::File> ($fd : int);>

Creates a new L<Go::File|SPVM::Go::File> object wrapping C<$fd>.

Exceptions:

The file descriptor C<$fd> must be a non-negative number.

=head1 Instance Methods

=head2 read

C<method read : int ($context : L<Go::Context|SPVM::Go::Context>, $string : mutable string, $length : int = -1, $offset : int = 0);>

Calls C<Sys-E<gt>sysread> on the file descriptor to read bytes into C<$string>.

This can be a blocking operation at any time. If necessary, you need to set an appropriate buffer size and call L<Go#gosched|SPVM::Go/gosched>.

=head2 write

C<method write : int ($context : L<Go::Context|SPVM::Go::Context>, $string : string, $length : int = -1, $offset : int = 0);>

Calls C<Sys-E<gt>syswrite> on the file descriptor to write bytes from C<$string>.

This can be a blocking operation at any time. If necessary, you need to set an appropriate buffer size and call L<Go#gosched|SPVM::Go/gosched>.

=head2 close

C<method close : void ();>

Do nothing.

=head1 See Also

=over 2

=item * L<Go|SPVM::Go>

=item * L<Go::Command|SPVM::Go::Command>

=item * L<Sys|SPVM::Sys>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut
