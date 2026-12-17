Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDAE606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 13:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bibhLusO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEyoOWJp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6EKG11C+mxfWdt6GF3R4KJvF0BNeuI1W5BBBIH8T7LE=; b=bibhLusOMygKvi
	iHTiSgqGgoEUficyQJSU2BSeqjOScRvgoBLdKQa3UJSc8pfQOHAmYgayQNJYVIp5dB9D4fwclMQbS
	0veEjbbMCrhcVAaTQaD82YV2O9ZrkBHcNiWZoU5/hIG/Sk8o07hG/hdH5kO2SZ1AraA1+K5g1l6Za
	EPFGtEpiFONOLGo4WJf7oMNI6iDeIfl5XSx9FShSbkcM9pzF1BFoIqmNpffggaFPwEUty/7gFjW4r
	jq8tEWgw3ciUpgwXbBpkEFkVITtkHrDBg9bLHpEkHeHI0XsstgLw63uxvhuymz3r6atre9J8TxvnI
	a6sjTpjG2hd0spYdTzdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBSN-0000000GrTp-1N3Q;
	Thu, 17 Dec 2026 13:23:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBSH-0000000GrSS-0WOG
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 13:23:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 90E8F61FB7;
	Thu, 17 Dec 2026 13:23:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 519121F00936;
	Thu, 17 Dec 2026 13:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513812;
	bh=6EKG11C+mxfWdt6GF3R4KJvF0BNeuI1W5BBBIH8T7LE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QEyoOWJpH3u0xGPwizATpKaHBpTLuuBpfpryZzml+wmg4nAFBeV6mLPdfHVX8R7ad
	 OdN9o1Clop8691QInzC+UEzLZZYTx+MWgDf84gvO/6waqXC9Eee++Flei3ggWiF23k
	 R141JZlZ8faFEXrznqMrrTNd5+oVcetNNQXLQyo7FkCOAN7YnSmgtXX6kJbxLPF8GM
	 KRVRY0MRxd3qZ5kP8zkxMiTpESha9rvdKj7Zf2NGTMC5iy7fCPHQ+M9cr09kV1ppeh
	 f/DTmHFd+frGzV1JT0VtRwk8Xzz0DRtIh1HAQf8Brd4mYvL1ShwZniLCh3AI3HgAW7
	 Xn27kdoSkdtrw==
Message-ID: <sashiko-outbox-275347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 4/4] handshake: perform TLS 1.3
 KeyUpdate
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
In-Reply-To: <20261216-keyupdate-handshake-rfc-v2-4-02e4ea588eca@gmail.com>
References: <20261216-keyupdate-handshake-rfc-v2-0-02e4ea588eca@gmail.com>
 <20261216-keyupdate-handshake-rfc-v2-4-02e4ea588eca@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:23:30 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] handshake: hs_ku_next_key() clobbers concurrent RX ku->reply
  flag
--

commit 101eaf6838b3031c9683dc357ca9e0645852567f
Author: Martin Belanger <martin.belanger@dell.com>

handshake: perform TLS 1.3 KeyUpdate

This commit adds a tls_handshake_ops handler in net/handshake/keyupdate.c
that performs TLS 1.3 KeyUpdate on kTLS sockets when the handshake agent
provides the TX and RX application traffic secrets in CMD_DONE.

> diff --git a/net/handshake/keyupdate.c b/net/handshake/keyupdate.c
> new file mode 100644
> index 0000000000000..7e2f987d030d9
> --- /dev/null
> +++ b/net/handshake/keyupdate.c

[ ... ]

> +static int hs_ku_next_key(void *priv, bool tx, u8 *key, unsigned int key=
_len,
> +			  u8 *iv, unsigned int iv_len)
> +{
> +	struct hs_keyupdate *ku =3D priv;
> +	u8 *secret =3D tx ? ku->tx : ku->rx;
> +	u8 next[HS_KU_MAX_SECRET] =3D {};
> +	int rc;
> +
> +	rc =3D hs_hkdf_expand_label(secret, ku->len, "traffic upd", next,
> +				  ku->len);
> +	if (!rc)
> +		rc =3D hs_hkdf_expand_label(next, ku->len, "key", key, key_len);
> +	if (!rc)
> +		rc =3D hs_hkdf_expand_label(next, ku->len, "iv", iv, iv_len);
> +	if (!rc) {
> +		memcpy(secret, next, ku->len);
> +		if (tx) {
> +			/* kTLS sent the KeyUpdate */
> +			pr_debug("handshake: KeyUpdate sent, update_requested=3D%d reply=3D%d=
\n",
> +				 ku->request, ku->reply);
> +			ku->tx_updates++;
> +			ku->reply =3D false;
> +			if (ku->request)
> +				ku->asked =3D true;
> +		}
> +	}

[Severity: Low]
Can clearing ku->reply here clobber a concurrent peer KeyUpdate request?

In tls_tx_key_update(), tls_sw_sendmsg_locked() can sleep and release the
socket lock after ctx->hs_pending is cleared.  A concurrent RX thread can
then acquire the socket lock and process a peer KeyUpdate with
update_requested set:

CPU0 (TX)                         CPU1 (RX)
tls_tx_key_update()
  hs_ku_tx_record()
  ctx->hs_pending =3D false
  tls_sw_sendmsg_locked()
    ... (sleeps, unlocks sk)
                                  tls_rx_handshake()
                                    hs_ku_rx_record()
                                      ku->asked =3D false
                                      ku->reply =3D true
                                    ctx->hs_pending =3D true
    ... (relocks sk, returns)
  tls_hs_rekey(sk, true)
    hs_ku_next_key()
      ku->reply =3D false           <-- clobbers concurrent RX reply

This leaves ctx->hs_pending true while ku->reply is false.  On the next TX
record, hs_ku_tx_record() sees both ku->reply and ku->asked false, so with
CONFIG_DEBUG_KERNEL and handshake.keyupdate_request enabled it sends the
reply KeyUpdate with update_requested instead of update_not_requested,
violating RFC 9846 and risking a KeyUpdate loop that hits the 8/sec rate
limit and aborts the connection.

Incrementing a sequence counter in hs_ku_rx_record() and only clearing
ku->reply in hs_ku_next_key() when it matches the value snapshotted by
hs_ku_tx_record() would preserve concurrent requests without breaking send
retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-keyupdate-=
handshake-rfc-v2-0-02e4ea588eca@gmail.com?part=3D4

