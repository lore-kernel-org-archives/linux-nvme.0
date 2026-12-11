Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C76606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 19:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TRbkdwCs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhHHVSs3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=we/oSxWZonenWi152zvHKcR8iDmDhUIJVCK+7xdcH34=; b=TRbkdwCsHwKd5H
	3SIJTYVBf9JLqCHRM5AJKI95BYGd+19UpD95Xa+RWkC3YLvFzWYyfTxv6U1UfURD6AMsmDKjlULt2
	XmlBWoFH5JYHsW9gojq7QysOMNmk4gof+7hiVqJbuoiC7Gom+RO/hkq8z2pZuf33ZWAUiQYKLkpsA
	TWaLLmgRMUsZ49Uwe7s4z/QQKMw7ePJUwYpoUDb4ZvLk7VOapL1CgcB3J/xqMi8hjsKG8PTxBbKYH
	eD4aIEVFIqOkIBUnoRYinHAXioMgdke472gTjIPUB31KgWGF1aAAjZpM6TIdOqhvzVwyiGADlrXYu
	7ZrJyqFsmYfTc9LeOang==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc621-00000001l4a-13tG;
	Fri, 11 Dec 2026 19:11:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc61x-00000001l3p-1ups
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 19:11:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EC5894456F;
	Fri, 11 Dec 2026 19:11:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D94AD1F01562;
	Fri, 11 Dec 2026 19:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016304;
	bh=we/oSxWZonenWi152zvHKcR8iDmDhUIJVCK+7xdcH34=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jhHHVSs3+uULgdhROLO0f27/Pj7hGpufe8Ixh//L6uHKybfyfwcTKYL+xeiW+YUKo
	 LFhrd/XGXNwcoe+Vg63Gp/FXeGWQ5esZhGSHqJ/IA1Jzz7ZQm0091ObwAWm0pddqxB
	 kI8PBt4SnMo/NAwhLFxufG2h/pC+ZaQqg6gvojONL0ukFUv9yG3CeftAqKeOV0qLTg
	 1OFg8JtCvn0D7ooL6M3BL9Z8jfKoiBQudoUe+1wbF20lSiZV5uh46bnuSSGgIx7Oz9
	 Zum5kgcIKAKkTkxrudCoBa08Tr5Y5MewHGorw1F1+YZwmNKyiw1DDvctM75bzyDKxB
	 HdquTU5J21T0g==
Message-ID: <sashiko-outbox-264377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 3/4] handshake: pass the traffic secrets in
 the DONE command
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
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-3-42c927f5b26c@gmail.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-3-42c927f5b26c@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:11:43 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] handshake: unexplained uAPI attribute ID gap at value 4 before
  TX_SECRET
--

commit 7427336b516e3a53f34504d0905afd79bfb04171
Author: Martin Belanger <martin.belanger@dell.com>

handshake: pass the traffic secrets in the DONE command

This commit adds tx-secret and rx-secret netlink attributes to the
handshake DONE command so the handshake agent can pass TLS 1.3 application
traffic secrets to the kernel.

> diff --git a/Documentation/netlink/specs/handshake.yaml b/Documentation/n=
etlink/specs/handshake.yaml
> index 0498ada2dd97a..35953d0af7c76 100644
> --- a/Documentation/netlink/specs/handshake.yaml
> +++ b/Documentation/netlink/specs/handshake.yaml
> @@ -96,6 +96,17 @@ attribute-sets:
>          name: remote-auth
>          type: s32
>          multi-attr: true
> +      -
> +        name: tx-secret
> +        type: binary
> +        value: 5
> +        checks:
> +          max-len: 48
> +      -
> +        name: rx-secret
> +        type: binary
> +        checks:
> +          max-len: 48

[Severity: Low]
Is attribute ID 4 intentionally skipped before tx-secret?

remote-auth is ID 3, so setting value: 5 leaves an unexplained gap at ID 4
and an unused slot in handshake_done_nl_policy.  Since netlink attribute
IDs become permanent uAPI once released, value: 5 should be dropped unless
ID 4 is reserved for a documented reason.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-keyupdate-=
handshake-rfc-v1-0-42c927f5b26c@gmail.com?part=3D3

