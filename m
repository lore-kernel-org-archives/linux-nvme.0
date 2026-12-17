Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02B0606A332
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 13:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Er27L7/c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXy2gUDJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gvdFgJIynChF8rVTSFGqvetws1ffzFt+OLLXaskPaGY=; b=Er27L7/cSb4Dxz
	IRLeksAoC1C5H0/ApHmFi0+YTOWeBXRok5zJvi3HVV/6AHIETSr8P9PK4wqvahNw8NIRO5q/nNjm2
	3hotOsOHN+ESVYTiTOMczauFkPxcU/rNz+6cF49CwdAGPhO6CErdYKTXFr6aPMb7oHutlEM3rFS6V
	5eHiUa3El6Um/3ndI4AU2xXjuyyMZuXFlGgMr4YwR6klF24urEW4dUbAWBvlj+4ohm+k/fDtw2VFN
	r8brQ4bCcVhM1vzGCS8uiVVDJD6ZPFY2VnIKPgxquloRkUJCszjguFuuKxhrOKvjD30BMSBul66oS
	K5lzeoGLk7lYkJXWueHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBSG-0000000GrRu-0GXa;
	Thu, 17 Dec 2026 13:23:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBSE-0000000GrRU-1C0U
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 13:23:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A019360D70;
	Thu, 17 Dec 2026 13:23:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 690AF1F00936;
	Thu, 17 Dec 2026 13:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513809;
	bh=gvdFgJIynChF8rVTSFGqvetws1ffzFt+OLLXaskPaGY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NXy2gUDJWwyjpemq13xG3C0DpLNfQtpaREQ/o/iHiw3ElXw6BXJKHdC0cxJTuwIiI
	 6Bphk45KUeijVfFDljcyrmKNSQ7LlnSMHwiRFOea2NT3QD+dD4DierdnMgCBqPNXB3
	 ktu/gHz8E+6GBPUitWot+yMrPxpdSHH01oY/Yin01g9Z7k4DNElcmU+EI/UClrW3i6
	 JifnvF4fBjax45K2pkYl5Msu+Z3KB0opceiOpyXpDUNeQyA+qWUt1rVyxlUPy2JP/h
	 kWAEij6TqnvWZYWrDwoyEMNesl9qpjLJKTh6qZRSGQAVA2lxXf6jRGyTNOd5nBlZD8
	 c4ax1RuvS4I2g==
Message-ID: <sashiko-outbox-275345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 2/4] tls: let an in-kernel handler
 process post-handshake messages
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
 Francis" <alistair.francis@wdc.com>, "David Laight" <david.laight.linux@gmail.com>, linux-nvme@lists.infradead.org, linux-crypto@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261216-keyupdate-handshake-rfc-v2-2-02e4ea588eca@gmail.com>
References: <20261216-keyupdate-handshake-rfc-v2-0-02e4ea588eca@gmail.com>
 <20261216-keyupdate-handshake-rfc-v2-2-02e4ea588eca@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:23:28 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] tls: key_update_pending can permanently wedge RX when hs_ops
  is attached
- [Medium] tls: abort in tls_check_pending_rekey() leaves strp msg_ready
  set
- [Low] tls: incorrect RFC 9846 citation instead of RFC 8446
--

commit 3bae096a24ab950b52eae601f0f254b3e2a33dd6
Author: Martin Belanger <martin.belanger@dell.com>

tls: let an in-kernel handler process post-handshake messages

This commit adds struct tls_handshake_ops and tls_set_handshake_ops() so
an in-kernel handler can process received post-handshake records, send
KeyUpdate records, and install derived keys on software TLS 1.3 sockets.

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index bb384409b631f..54e7f70575e3b 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -1562,8 +1758,13 @@ static int tls_check_pending_rekey(struct sock *sk=
, struct tls_context *ctx,
>  	if (likely(tlm->control !=3D TLS_RECORD_TYPE_HANDSHAKE))
>  		return 0;
> =20
> -	if (rxm->full_len < 1)
> -		return 0;
> +	if (rxm->full_len < 1) {
> +		if (!ctx->hs_ops)
> +			return 0;
> +		/* RFC 9846 section 5.1 does not allow such a record */
> +		err =3D -EBADMSG;
> +		goto abort;
> +	}

[Severity: Low]
This isn't a bug, but both this comment and the commit message cite RFC 9846
section 5.1 instead of RFC 8446 section 5.1.

[ ... ]

> @@ -1571,18 +1772,36 @@ static int tls_check_pending_rekey(struct sock *s=
k, struct tls_context *ctx,
>  		return err;
>  	}
> =20
> +	if (hs_type =3D=3D TLS_HANDSHAKE_KEYUPDATE)
> +		TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYRECEIVED);
> +
> +	if (ctx->hs_ops) {
> +		err =3D tls_rx_handshake(sk, ctx, skb);
> +		if (err < 0)
> +			goto abort;
> +		if (err)
> +			return 1;
> +	}
> +
>  	if (hs_type =3D=3D TLS_HANDSHAKE_KEYUPDATE) {
>  		struct tls_sw_context_rx *rx_ctx =3D ctx->priv_ctx_rx;
> =20
>  		WRITE_ONCE(rx_ctx->key_update_pending, true);
> -		TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYRECEIVED);
>  	}

[Severity: Medium]
Can rx_ctx->key_update_pending permanently wedge RX when ctx->hs_ops is
attached?

If tls_rx_handshake() returns 0 (such as an rx_record() handler omitting
TLS_HS_CONSUMED), execution falls through and sets key_update_pending.
tls_rx_rec_wait() then fails with -EKEYEXPIRED, while do_tls_setsockopt_con=
f()
rejects TLS_RX with -EBUSY, leaving no path to clear key_update_pending.

Similarly, tls_set_handshake_ops() does not reject a socket that already has
key_update_pending set.  Returning err directly in the if (ctx->hs_ops)
branch and checking key_update_pending in tls_set_handshake_ops() would
avoid both paths.

>  	return 0;
> +
> +abort:
> +	tls_err_abort(sk, err);
> +	/* callers free the record only on success */
> +	consume_skb(skb);
> +
> +	return err;
>  }

[Severity: Medium]
Does this abort path leave ctx->strp.msg_ready set after tls_rx_one_record()
has already advanced tls_ctx->rx.rec_seq?

Callers like tls_sw_recvmsg() return on err < 0 without calling
tls_rx_rec_done(ctx), so tls_rx_rec_wait() skips its sk->sk_err check on the
next read.  The same record is decrypted again with the incremented rec_seq,
bumping LINUX_MIB_TLSDECRYPTERROR and overwriting sk->sk_err with EBADMSG.

When earlier data was already copied in the same recvmsg() call, the reader
never observes the original handler or rekey error, and
tls_rx_reader_release() can also trigger a spurious data_ready wakeup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-keyupdate-=
handshake-rfc-v2-0-02e4ea588eca@gmail.com?part=3D2

