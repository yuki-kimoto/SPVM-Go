package SPVM::Go::Context::Value;



1;

=encoding utf8

=head1 Name

SPVM::Go::Context::Value - Context with Key-Value Pair

=head1 Description

L<Go::Context::Value|SPVM::Go::Context::Value> class in L<SPVM> represents a context that associates a key with a value while delegating cancellation, deadline, and error state to its parent context.

=head1 Usage

  use Go::Context;
  
  my $ctx_parent = Go::Context->background;
  my $ctx_val = $ctx_parent->with_value("key", "value");
  my $val = (string)$ctx_val->value("key");

=head1 Details

L<Go::Context::Value|SPVM::Go::Context::Value> is created internally by L<Go::Context#with_value|SPVM::Go::Context/with_value> and extends L<Go::Context|SPVM::Go::Context>.

Its virtual read-only fields (C<deadline>, C<done>, C<err>, and C<cause>) forward queries to the parent context, while L<Go::Context#value|SPVM::Go::Context/value> looks up the key on this node or walks up the parent chain.

=head1 Super Class

L<Go::Context|SPVM::Go::Context>

=head1 Interfaces

None.

=head1 Enumerations

None.

=head1 Fields

=head2 deadline

C<has deadline : virtual ro L<Go::Time|SPVM::Go::Time>;>

Returns the deadline delegated from the parent context.

=head2 done

C<has done : virtual ro L<Go::Channel|SPVM::Go::Channel>;>

Returns the done channel delegated from the parent context.

=head2 err

C<has err : virtual ro int;>

Returns the error ID delegated from the parent context.

=head2 cause

C<has cause : virtual ro string;>

Returns the cancellation or deadline cause delegated from the parent context.

=head1 Class Methods

None.

=head1 Instance Methods

See L<Go::Context|SPVM::Go::Context> for inherited methods such as C<value>, C<with_value>, C<with_cancel>, C<with_cancel_cause>, C<with_deadline>, C<with_deadline_cause>, C<with_timeout>, C<with_timeout_sec>, and C<without_cancel>.

=head1 Well Known Child Classes

None.

=head1 See Also

=over 2

=item * L<Go::Context|SPVM::Go::Context>

=item * L<Go::Context::Derived|SPVM::Go::Context::Derived>

=item * L<Go|SPVM::Go>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut
