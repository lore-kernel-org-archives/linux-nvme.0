Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3572606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 19:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qZeeYKEj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cihcVe0+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CBJLnXUIncL2mv5PL0Oc6E+Qjpfb27TgdyMBlr5xOsQ=; b=qZeeYKEjLRruUq
	m3LD3cM1pmO3pIVnG6Ktfla8n04vkeKROHUvxRy7FFBcnzluPRvexVXkSgoOMVlRC48wblJIiu3HA
	nJWbafyd7IP3u4n+pi0ny2PX0grW4CBEJJNRFwTB3APvZsndQlpd0kfnbZ7gdrSyud9dkTiD5IBA0
	i4icBaZUFAl9yxagOdUqgzZlnaKer5xvL/SCYvxur2dGlis+ztucOkbt/veCQEJbbZc33Do3u2tbQ
	sm+P4/8JCmpqyiwWVsNaI5NMJznYHfYJfthUvu+OgBKv74OZ22+WMTDMGinLwCJjC9s4ZfsPEevc1
	IzPPUG6/ox2klCihwysQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc61z-00000001l40-0DTz;
	Fri, 11 Dec 2026 19:11:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc61w-00000001l3h-2sdO
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 19:11:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AAFB16060F;
	Fri, 11 Dec 2026 19:11:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B3AD1F01562;
	Fri, 11 Dec 2026 19:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016303;
	bh=CBJLnXUIncL2mv5PL0Oc6E+Qjpfb27TgdyMBlr5xOsQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cihcVe0+x5A/+qUcCq82qN4Xb1fr8JEHqx3X6mRKWiqREx11VHxEOKXF/Wpmmsrgj
	 EBsuX3fFbpJ7Dd4d/rPiw2ciF21PfpgGreW3f5K04Yckc/vaj0aPVis+a46tzqKSMK
	 iiIBE9IxHB709qid+rV6ilBYmvkylSHnqGGuVS9Ti8wknxnjjyh+GTu6vt5gWvlDQK
	 mWThLg3ayuynDhedk7t1iy5OznLv4FfjWEgx06RmCe0Xz+PkNnRFWPT1KEs73/bq3I
	 zN6bLgrOBNQQbpItBMlx/mZtGH/2B8JJtuFEyKrey/AVpCfqnpdeVVoJhw+EK/iE78
	 NZKJlWl8kjdJg==
Message-ID: <sashiko-outbox-264376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 2/4] tls: let an in-kernel handler process
 post-handshake messages
To: "Martin Belanger" <martin.nvme.dev@gmail.com>, "Sabrina Dubroca" <sd@queasysnail.net>, "John
 Fastabend" <john.fastabend@gmail.com>, "Jakub Kicinski" <kuba@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>
Cc: "Willem de Bruijn" <willemb@google.com>, "Donald Hunter" <donald.hunter@gmail.com>,
 =?utf-8?b?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>, "Hannes
 Reinecke" <hare@kernel.org>, =?utf-8?b?Q2hyaXN0b3BoIELDtmhtd2FsZGVy?= <christoph.boehmwalder@linbit.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Alistair
 Francis" <alistair.francis@wdc.com>, linux-nvme@lists.infradead.org, drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-2-42c927f5b26c@gmail.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-2-42c927f5b26c@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:11:41 +0000
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] tls: NULL deref in tls_hs_rekey() when setsockopt clears hs_ops
  during TX wait
- [High] tls: consumed handshake records reset empty_run and bypass RX
  burst limit
- [Medium] tls: cold cacheline reads of hs_ops fields on every SW TX
  data record
- [Medium] tls: failed tls_rx_handshake() leaves strp msg_ready set
  after rec_seq bump
- [Medium] tls: tls_tx_key_update() drops tx_hs_pending without abort on
  tx_record error
- [Medium] tls: tls_tx_key_update() ignores fatal TX error after inner
  sendmsg returns len
- [Medium] tls: zero-length TLS 1.3 handshake records bypass
  hs_ops->rx_record()
- [Low] tls: tls_ctx_free() invokes hs_ops->release() without socket
  lock
--

commit 6b8607997ac2114bcd5e38964c5d7cc6f2c1584c
Author: Martin Belanger <martin.belanger@dell.com>

tls: let an in-kernel handler process post-handshake messages

This commit adds struct tls_handshake_ops and tls_set_handshake_ops() so an
in-kernel handler can process received TLS 1.3 handshake records, supply
KeyUpdate records to send, and derive the next RX and TX keys on software
kTLS sockets.

> diff --git a/include/net/tls.h b/include/net/tls.h
> index 0b001b8ab1c3b..37eab1305dc32 100644
> --- a/include/net/tls.h
> +++ b/include/net/tls.h

[ ... ]

> @@ -267,6 +299,12 @@ struct tls_context {
>  	union tls_crypto_context crypto_send;
>  	union tls_crypto_context crypto_recv;
> =20
> +	/* In-kernel handshake handler, protected by the socket lock */
> +	const struct tls_handshake_ops *hs_ops;
> +	void *hs_priv;
> +	u64 tx_rec_limit;		/* 0: no limit */
> +	bool tx_hs_pending;		/* send a handshake record first */
> +
>  	struct list_head list;

[Severity: Medium]
Does placing hs_ops, tx_rec_limit, and tx_hs_pending in the cache-cold tail
of struct tls_context add cold cacheline fetches to every software TX data
record?

tls_sw_sendmsg_locked() calls tls_tx_maybe_update_key() at every data record
boundary, which reads ctx->hs_ops unconditionally and reads tx_rec_limit and
tx_hs_pending when a handler is attached.  Because these fields sit after
crypto_send and crypto_recv, this pulls one cold cacheline on every software
kTLS socket (and two when a handler is attached) into the TX fast path.

A flag in the existing hole in the read-only cache line, or keeping the
TX-checked handshake state in struct tls_sw_context_tx, would avoid touching
the cold cache lines.

> diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
> index 71977a8f4860f..8b1b548b00d90 100644
> --- a/net/tls/tls_main.c
> +++ b/net/tls/tls_main.c

[ ... ]

> @@ -325,6 +336,7 @@ void tls_ctx_free(struct sock *sk, struct tls_context=
 *ctx)
> =20
>  	memzero_explicit(&ctx->crypto_send, sizeof(ctx->crypto_send));
>  	memzero_explicit(&ctx->crypto_recv, sizeof(ctx->crypto_recv));
> +	tls_clear_handshake_ops(ctx);
>  	mutex_destroy(&ctx->tx_lock);

[Severity: Low]
Does calling tls_clear_handshake_ops() here violate the documented locking
contract of struct tls_handshake_ops?

struct tls_handshake_ops states that all callbacks, including release(), are
called with the socket locked.  However, tls_sk_proto_close() calls
release_sock(sk) and ctx->sk_proto->close() before tls_ctx_free(), and
tls_device_sk_destruct() also calls tls_ctx_free() without holding the
socket lock.  Either clearing hs_ops in tls_sk_proto_cleanup() under the
socket lock or documenting that release() runs unlocked during teardown
would make the contract accurate.

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index bb384409b631f..e255596523da2 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -1027,6 +1045,131 @@ static int tls_sw_sendmsg_locked(struct sock *sk,=
 struct msghdr *msg,

[ ... ]

> +	len =3D tls_ctx->hs_ops->tx_record(tls_ctx->hs_priv, body, sizeof(body),
> +					 limit);
> +	if (len <=3D 0) {
> +		tls_ctx->tx_hs_pending =3D false;
> +		return len;
> +	}

[Severity: Medium]
Should tls_tx_key_update() leave tx_hs_pending set or abort the socket when
hs_ops->tx_record() returns a negative error?

If an earlier data record in the same tls_sw_sendmsg_locked() call already
copied bytes, jumping to send_end returns copied instead of the negative
errno.  Because sk->sk_err is not set and tx_hs_pending was already cleared,
a failure triggered by tx_hs_pending is silently lost and the next sendmsg()
sends application data without retrying or aborting the connection.

[ ... ]

> +	/* A control record closes the open record first, so all data
> +	 * written so far goes out with the current key, ahead of it.
> +	 */
> +	ret =3D tls_sw_sendmsg_locked(sk, &msg, len);
> +	if (ret < 0)
> +		return ret;

[Severity: Medium]
Can a fatal TX error while pushing the KeyUpdate record be missed here
because tls_sw_sendmsg_locked() returns len instead of the error?

When tcp_sendmsg_locked() fails with -ECONNRESET or -EPIPE during
tls_tx_records(), the KeyUpdate bytes were already counted in copied, so the
inner tls_sw_sendmsg_locked() calls sk_stream_error() (which also clears
sk->sk_err on -EPIPE) and returns copied > 0.  tls_tx_key_update() then
proceeds to rekey the broken socket and returns 0, letting the outer
tls_sw_sendmsg_locked() copy and encrypt user data and falsely report it as
sent.

> +	/* Nothing may be encrypted with the next key before this record
> +	 * is encrypted with the current one.
> +	 */
> +	ret =3D tls_encrypt_async_wait(ctx);
> +	if (!ret)
> +		ret =3D tls_hs_rekey(sk, true);

[Severity: High]
Can tls_hs_rekey() dereference a NULL ctx->hs_ops if setsockopt(TLS_TX) or
setsockopt(TLS_RX) runs while tls_sw_sendmsg_locked() sleeps waiting for
send memory?

tls_sw_sendmsg_locked() can block in sk_stream_wait_memory(), which drops
lock_sock(sk) while keeping only tls_ctx->tx_lock.  Because
do_tls_setsockopt() for TLS_TX and TLS_RX acquires lock_sock(sk) without
ctx->tx_lock, a concurrent setsockopt() can run tls_clear_handshake_ops()
during the sleep:

CPU0                              CPU1
tls_sw_sendmsg()
  mutex_lock(&tx_lock)
  lock_sock(sk)
  tls_tx_key_update()
    tls_sw_sendmsg_locked()
      sk_stream_wait_memory()
        release_sock(sk)
                                  do_tls_setsockopt(TLS_TX / TLS_RX)
                                    lock_sock(sk)
                                    do_tls_setsockopt_conf()
                                      tls_clear_handshake_ops(ctx)
                                        ctx->hs_ops =3D NULL
                                    release_sock(sk)
        lock_sock(sk)
    tls_hs_rekey(sk, true)
      ctx->hs_ops->next_key(...)  <-- NULL pointer dereference

If a new TX key was installed during the sleep, the KeyUpdate record is also
encrypted under the new key before tls_hs_rekey() runs.

[ ... ]

> @@ -1571,18 +1748,33 @@ static int tls_check_pending_rekey(struct sock *s=
k, struct tls_context *ctx,
>  		return err;
>  	}
> =20
> +	if (hs_type =3D=3D TLS_HANDSHAKE_KEYUPDATE)
> +		TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYRECEIVED);
> +
> +	if (ctx->hs_ops) {
> +		err =3D tls_rx_handshake(sk, ctx, skb);

[Severity: Medium]
Should zero-length TLS 1.3 handshake records still be passed to
ctx->hs_ops->rx_record()?

Earlier in tls_check_pending_rekey(), if (rxm->full_len < 1) returns 0
before reaching ctx->hs_ops.  A peer can send a valid encrypted TLS 1.3
record containing only the handshake content type and AEAD tag, which leaves
rxm->full_len =3D=3D 0 after stripping overhead.  That record bypasses the
handler instead of being rejected, and in tls_sw_read_sock() or
tls_sw_splice_read() it is requeued on ctx->rx_list and causes -EINVAL on
subsequent reads without aborting sk_err.

> +		if (err < 0) {
> +			tls_err_abort(sk, err);
> +			/* callers free the record only on success */
> +			consume_skb(skb);
> +			return err;
> +		}

[Severity: Medium]
Does returning an error here without consuming or aborting ctx->strp leave
the failed handshake record queued in the stream parser?

tls_rx_one_record() already incremented tls_ctx->rx.rec_seq before calling
tls_check_pending_rekey(), and its callers exit on err < 0 without calling
tls_rx_rec_done().  When an earlier data record was already copied in the
same recvmsg() or read_sock() call, that call returns copied and leaves
strp.msg_ready set.  On the next read, tls_rx_rec_wait() skips its sk_err
check because tls_strp_msg_ready() is still true, re-decrypts the same
record with the incremented sequence number, fails AEAD verification, and
overwrites the handler's error in sk->sk_err with EBADMSG.

[ ... ]

> @@ -1923,6 +2115,11 @@ int tls_sw_recvmsg(struct sock *sk,
>  		err =3D tls_rx_one_record(sk, msg, &darg);
>  		if (err < 0)
>  			goto recv_end;
> +		if (err > 0) {
> +			tls_rx_rec_done(ctx);
> +			consume_skb(darg.skb);
> +			continue;
> +		}

[Severity: High]
Can consumed handshake records bypass the ctx->empty_run burst limit and
trap readers in tls_sw_recvmsg(), tls_sw_splice_read(), and
tls_sw_read_sock()?

In tls_rx_one_record(), ctx->empty_run is reset to 0 for any non-data record
before tls_check_pending_rekey() runs.  Previously, every non-data record
exited the receive loop, but now a consumed handshake record continues the
loop without advancing copied, decrypted, or desc->count and without
checking signals.  A remote peer can stream consumed handshake records (or
alternate 128 empty data records with a KeyUpdate) to keep the reader pinned
in the kernel under lock_sock(sk).

Counting consumed handshake records (err > 0) toward ctx->empty_run after
tls_check_pending_rekey() would preserve the burst limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-keyupdate-=
handshake-rfc-v1-0-42c927f5b26c@gmail.com?part=3D2

