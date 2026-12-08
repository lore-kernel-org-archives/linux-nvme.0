Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3CB606A336
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ry7dBCzB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGRbS0i+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nzIgApFthVboch48GzXwZm+nT1iTF442QB6IppHbhNI=; b=ry7dBCzBzUEPjg
	pZNo/2+37JGjr+koiZiL+hWcmPiU2r1L7Y9k+zkoZpXFuz0VIzHGa8FAYR8QCzavuqxk3gwYn2NSD
	TgyaSmyr5bwZYeY6/H2nXrdOwDI1eJtSI1KXfHlom1JoWyftpdDDQ9YsAv9/2v0xrKjO2iDoHR1vb
	fZ+sDZTRT7FOkzQ04LIMZ6kb4WAT8qB4B4KF73Pi6BhWlqhMvVKLU/Nl346P1NWCjIsSaGQ3xKOfj
	0WUeFRFyWbuNY9U2NQYfPxvNn6gKDPS+g+fKhaQabm4Qr6qH0XxeRoGpFKZda9aCB6uF2mvAdeUKf
	yPjzZXorNwbok1k6JPng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauUj-00000008yjW-3KU9;
	Tue, 08 Dec 2026 12:40:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauUh-00000008yjM-2fMK
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:40:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA63960E41;
	Tue,  8 Dec 2026 12:40:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6E71F0092B;
	Tue,  8 Dec 2026 12:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733630;
	bh=nzIgApFthVboch48GzXwZm+nT1iTF442QB6IppHbhNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KGRbS0i+cbVOgk6XJN721xVWLwfDHBhdxjD18MAj72TUqV0k+RXgsb/WSWWQZRcZc
	 QvWjt5y9VP5/29roiEVNjkH72MTGsEfQGzOyFrdbSHNCoet8Jx5pDqn5iAQIUKrT71
	 a2jbo2lzjTC5WBc1SvDKVohEnf7lBEPITwY0Bf7qJEzKwDmBFYBRi5AsXN0jAN6fob
	 vnPKaJbd5W8BUqIWJl/W2K27w8NOd81cQDRsrhlBbVj1a8tN22MPTOMJbhkZdP4oa7
	 8XCqpAaNE5n66M9hhz5WdHeJ0W0lRVOKFrPlGvwopyKMSTMSDF1kX/FI2YeSEQIMcM
	 0IeE0BcWpXLOQ==
Message-ID: <sashiko-outbox-256484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/15] nvme-keyring: add 'dhchap' key type
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-6-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-6-78b559207d47@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:40:29 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] nvme-keyring: KEY_TYPE_NET_DOMAIN causes NULL deref when
  CONFIG_NET=3Dn
- [Medium] nvme-keyring: user_update() reserves raw datalen instead of
  quotalen
- [Medium] nvme-keyring: %lu format mismatch for size_t in
  nvme_dhchap_psk_preparse()
- [Low] nvme-keyring: wrong filename keytype-dhchap.c in MAINTAINERS
- [Low] nvme-keyring: inverted kernel-doc for
  nvme_dhchap_encoded_key_size()
--

commit b88b2e1c1f7c086a944cd0ad04cdf638773edeb2
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: add 'dhchap' key type

This commit adds a standalone 'dhchap' key type module for storing
DH-HMAC-CHAP secret keys using a user-type compatible payload with a
base64-encoded read callback.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index c69ba4d35d7f3..7f46345640169 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -20052,6 +20052,7 @@ L:	linux-nvme@lists.infradead.org
>  S:	Supported
>  F:	drivers/nvme/common/auth.c
>  F:	drivers/nvme/common/keyring.c
> +F:	drivers/nvme/common/keytype-dhchap.c

[Severity: Low]
The file added by this patch is drivers/nvme/common/keytype_dhchap.c with
an underscore rather than a hyphen, so this entry will not match it.

> diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/k=
eytype_dhchap.c
> new file mode 100644
> index 0000000000000..8d00f2f754303
> --- /dev/null
> +++ b/drivers/nvme/common/keytype_dhchap.c

[ ... ]

> +	/* Limit the maximum size of a key to 1k to avoid overflow */
> +	if (!prep->data || prep->datalen < 10 || prep->datalen > 1024) {
> +		pr_debug("%s: Invalid key data length %lu",
> +			 __func__, prep->datalen);
> +		goto out_err;
> +	}

[Severity: Medium]
Should %lu be %zu here?  prep->datalen has type size_t, so %lu triggers a
-Wformat warning (and breaks CONFIG_WERROR=3Dy builds) on 32-bit
architectures.  The format string is also missing a trailing newline.

[ ... ]

> +/**
> + * nvme_dhchap_encoded_key_size - Size of the base64-encoded key
> + * @size: size of the decoded key
> + *
> + * Returns the expected size of the key after base64 decoding
> + * including 4 bytes of CRC.
> + */
> +static inline int nvme_dhchap_encoded_key_size(int size)

[Severity: Low]
This kernel-doc says "after base64 decoding", but
nvme_dhchap_encoded_key_size() returns the size after base64 encoding.

[ ... ]

> +static struct key_type nvme_dhchap_psk_key_type =3D {
> +	.name           =3D "dhchap",
> +	.flags          =3D KEY_TYPE_NET_DOMAIN,

[Severity: High]
Can KEY_TYPE_NET_DOMAIN cause a NULL pointer dereference when CONFIG_NET
is disabled?

NVME_KEYTYPE_DHCHAP does not depend on NET, and init_nsproxy.net_ns is
NULL when CONFIG_NET=3Dn.  Any add_key("dhchap", ...) then dereferences
current->nsproxy->net_ns->key_domain in key_set_index_key() and oopses.
Either depend on NET in Kconfig or gate the flag on IS_ENABLED(CONFIG_NET).

> +	.preparse       =3D nvme_dhchap_psk_preparse,
> +	.free_preparse  =3D user_free_preparse,
> +	.instantiate    =3D generic_key_instantiate,
> +	.update         =3D user_update,

[Severity: Medium]
Does pairing generic_key_instantiate() with user_update() overcharge key
quota on update?

nvme_dhchap_psk_preparse() sets prep->quotalen to the decoded payload
size (38, 54, or 70 bytes) while prep->datalen stays at the raw input
length (up to 1024 bytes).  generic_key_instantiate() reserves
prep->quotalen, but user_update() reserves prep->datalen.

Updating a key via keyctl(KEYCTL_UPDATE, ...) therefore inflates
key->datalen and quota usage, and can fail with -EDQUOT when rotating a
key in place near the quota limit.  A dedicated update callback reserving
prep->quotalen would keep creation and update consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D6

