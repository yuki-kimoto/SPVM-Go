package SPVM::Go::File::Raw;



1;

=encoding utf8

=head1 Name

SPVM::Go::File::Raw - Raw File Descriptor Wrapper

=head1 Description

L<Go::File::Raw|SPVM::Go::File::Raw> class in L<SPVM> represents a raw operating system file descriptor.

=head1 Super Class

L<Go::File|SPVM::Go::File>

=head1 Usage

  use Go;
  use Go::File;
  
  my $file = Go::File->new_file($fd);
  $file->write(Go->bg, "hello");

=head1 Details

L<Go::File::Raw|SPVM::Go::File::Raw> wraps existing file descriptors such as standard input, output, and error without libuv stream handles.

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

Dies with C<"Cannot close Go::File::Raw object."> because raw file descriptors cannot be closed through this method.

=head1 See Also

=over 2

=item * L<Go::File|SPVM::Go::File>

=item * L<Go::Command|SPVM::Go::Command>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut
