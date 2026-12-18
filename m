Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09F7606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 09:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pajfaf3x;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gF6EJ/6I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n1qzPC1wKaJus66AiQPT7q03D3Lh4hCuiTfxTum1qOE=; b=pajfaf3xf67YW1
	lkIHNOtHd0UG23TvN6qn2PODNBp2nE6qALf2HIPMLp4uosOrG4yyXU40CbSYUOBz39GepWVuZdet+
	KuPvEDnCF6cSe6TQt9mrxfmcNNN37Id7UPMFpCsB14S63js6g10kWBaLl0RKJVsQo8BzSLDLE5mXZ
	e3JVHO0eoxvr/A0f2Zo3SeyaiZkr8jBIMwg4xYxmkk1IuAqo4FdueA+cz6WGGlI1vkyg+1NlC9Hfc
	C8fFCbmGz2tGBY+RqHthvZh0PIS6x5zFZRH1GW7qCWw4VcllZ2YZ8KjeJIPNsJ59HtySL94+GMDyG
	xNiN8gNF6yAC+zISsmRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUXO-00000001slB-04ah;
	Fri, 18 Dec 2026 09:46:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUXN-00000001sky-0IoF
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 09:46:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 831FC60176;
	Fri, 18 Dec 2026 09:46:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B931F000D9;
	Fri, 18 Dec 2026 09:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587164;
	bh=n1qzPC1wKaJus66AiQPT7q03D3Lh4hCuiTfxTum1qOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gF6EJ/6I/OLPhndTkEoxJOJSR6AFV48I2Csijy88KHEdeeYiuhcR6DfM2Bz6MRgVY
	 9I57Mj0s5pv/l59w4M8Ndqg7AcwTlYf1Cp63G1fmVbozxUrs9zj5UJwSWVtGpKdgKe
	 Um0DDntMsYvmpHiazFZaKDV9ZOwU0Xieh4JwUH2zwoBQqG/BfqwThYw+IkF1ilaIqz
	 wA7XNsp66qao8jEEA/y8RK4zaaZtPUr2oE9FaYUgffPD5D2WuDFQRrzVrRo5RCPmyA
	 NWUk7Er9jJ+P3U9PoVIhQgy29EB4S6+002OpwJm+FXpGFLsaXR6ymBpW5UWQCXZA/o
	 eUHRAE3gK39tQ==
Message-ID: <sashiko-outbox-277226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 07/11] nvme-keyring: add 'dhchap' key type
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261218-dhchap-keyring-v4-v10-7-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-7-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:46:03 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvme-keyring: unnecessary rcu_barrier() in
  nvme_keytype_dhchap_exit()
- [Low] nvme-keyring: memchr() and strlen() truncate dhchap keys at
  embedded NUL
--

commit f7cb7d630fee974c97497d88a8877ee69b79914c
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: add 'dhchap' key type

This commit adds the 'dhchap' key type in a separate nvme-keytype-dhchap
module to store DH-HMAC-CHAP secret keys using a user-type compatible
payload, with a read callback returning the base64-encoded format.

> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/k=
eytype-dhchap.c
> new file mode 100644
> index 0000000000000..d282d327091a9
> --- /dev/null
> +++ b/drivers/nvme/common/keytype-dhchap.c
> @@ -0,0 +1,245 @@

[ ... ]

> +	datalen =3D prep->datalen - offset;
> +	p =3D memchr(data + offset, ':', datalen);
> +	if (p) {
> +		*p =3D '\0';
> +		datalen =3D strlen(data);
> +		datalen -=3D offset;
> +	}

[Severity: Low]
Can mixing memchr() and strlen() here silently accept malformed keys with
embedded NUL bytes?

memchr() scans past embedded NULs to find ':', while strlen(data) stops at
the first NUL.  For a payload like "DHHC-1:01:<valid-base64>\0garbage:",
datalen is truncated at the NUL before base64_decode(), which would
otherwise reject 0x00 bytes and return -EINVAL.

Arbitrary trailing bytes after the ':' are also silently ignored.
Computing datalen as p - (data + offset) and rejecting trailing data
after the delimiter avoids both.

[ ... ]

> +static struct key_type nvme_dhchap_psk_key_type =3D {
> +	.name           =3D "dhchap",
> +	.preparse       =3D nvme_dhchap_psk_preparse,
> +	.free_preparse  =3D user_free_preparse,
> +	.instantiate    =3D generic_key_instantiate,
> +	.update         =3D user_update,
> +	.revoke         =3D user_revoke,
> +	.destroy        =3D user_destroy,
> +	.describe       =3D user_describe,
> +	.read           =3D nvme_dhchap_psk_read,
> +};
> +
> +static int __init nvme_keytype_dhchap_init(void)
> +{
> +	return register_key_type(&nvme_dhchap_psk_key_type);
> +}
> +
> +static void __exit nvme_keytype_dhchap_exit(void)
> +{
> +	unregister_key_type(&nvme_dhchap_psk_key_type);
> +	rcu_barrier();
> +}

[Severity: Low]
Is rcu_barrier() needed in nvme_keytype_dhchap_exit()?

nvme_dhchap_psk_key_type uses the built-in user_defined.c callbacks and
this module never schedules any module-local RCU callbacks.  Calling
rcu_barrier() unnecessarily stalls module unload waiting for unrelated
RCU callbacks across all CPUs; sibling nvme_keytype_psk_exit() omits it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v10-0-12bb3090bc9a@kernel.org?part=3D7

