=encoding utf8

=head1 Name

SPVM::Go::Context::CancelCallback - Context Cancel Callback Interface

=head1 Description

L<Go::Context::CancelCallback|SPVM::Go::Context::CancelCallback> interface in L<SPVM> represents a callback that cancels a cancellable context with an optional cause message.

=head1 Usage

  use Go::Context;
  
  my $derived = Go::Context->background->with_cancel;
  my $cancel_cb = $derived->cancel_cb;
  $cancel_cb->("operation canceled");

=head1 Details

L<Go::Context::CancelCallback|SPVM::Go::Context::CancelCallback> is an interface type (C<interface_t>) implemented by callbacks returned from context cancellation constructors such as L<Go::Context#with_cancel|SPVM::Go::Context/with_cancel>, L<Go::Context#with_cancel_cause|SPVM::Go::Context/with_cancel_cause>, L<Go::Context#with_deadline|SPVM::Go::Context/with_deadline>, L<Go::Context#with_deadline_cause|SPVM::Go::Context/with_deadline_cause>, L<Go::Context#with_timeout|SPVM::Go::Context/with_timeout>, and L<Go::Context#with_timeout_sec|SPVM::Go::Context/with_timeout_sec>.

=head1 Interface Methods

=head2 Anon Method

C<required method : void ($cause : string = undef);>

Cancels the associated context and its derived cancellable children. An optional C<$cause> string can be supplied to record the cancellation reason.

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut