Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2259606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 16:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xxH5PcV6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIWYUGmT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q9FGZ6qfoEP8IETowtnPATPQLOnGnxCci7MiIPfSPyI=; b=xxH5PcV6JZrIar
	BIChTmGNCI9+WazCQkOEFLDMT6mPtsJ/UyCi74Ewdq5udllW+NaMpqoLGDcoMmIaeY1WmHwQQRl9D
	/RD7OvOzIT77dbdQXZOjIZs6HW5XCAveW9Sw5vcBI6Tdp/P1KT0j2zucyetnNzAGt3VbPIUGgrdo2
	Ct8eXx5bJsPiLSoCiXSjnN0vzv1tk63C11hkVamViV7CQ2HXt3ljsJJXnvCqNPSlijy76VpUGmK4M
	+y81y6prEk6IuXgUEGLp4hpnySaWQK5ktLcKmSTtJAe0lFBk1XN3d1NQn2VMCdEzSmxUQnfqBm/NM
	wyIrSiqONF78sJw8crfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsBs-0000000EU2s-1pDx;
	Wed, 16 Dec 2026 16:49:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsBr-0000000EU2S-1hBI
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 16:49:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C1C1462D96;
	Wed, 16 Dec 2026 16:49:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B65321F00936;
	Wed, 16 Dec 2026 16:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439758;
	bh=Q9FGZ6qfoEP8IETowtnPATPQLOnGnxCci7MiIPfSPyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cIWYUGmTYLxWazk2RTM3J7njEBVk7zl5Ds0Mfmb51TbECsTDl8K1kNjbz+3MXIkKH
	 qZJoq62m7BMocJWknkom2mmh4D80/+2J3wNhIV2ENUskbllfGCqYiYZd7v6PutZADp
	 weClpNpJfvUYNUcFq/e5y9XX8VzwlcqwzSYmkyIcjgwkgrGL0XiYLK3QsM1oBypyeF
	 Z9tJLBC3sbClHg1z8SBRX1DQp7p/PvckZFcVUNSCf6iYpKE6YCzt2W83mmjfIuI1Ph
	 mmIghWM2NbRdzjtKwmo7oH6kuI/JJ8hKC2hMHLsBegzArQEvlNyD1n13uZGE49zMRy
	 nQJbaNvl93eYw==
Message-ID: <sashiko-outbox-273532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 03/11] nvme-keyring: drop nvme_tls_psk_revoked()
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v10-3-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-3-2aa8028e00fa@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:49:17 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nvme-keyring: nvme_keyring_validate() omits key_is_positive()
  check
- [Medium] nvme-keyring: missing inline on nvme_keyring_validate() stub
- [Low] nvme-keyring: commit message omits material behavioral changes
  in diff
--

commit 856911fac17ae68b9a4aa0ce910efdda771ceaa6
Author: Hannes Reinecke <hare@kernel.org>

> nvme-keyring: drop nvme_tls_psk_revoked()
>
> Replace nvme_tls_psk_revoked() with the built-in function key_validate()
> and implement nvme_tls_psk_validate_key() to separate lookup from
> validation of TLS PSK keys. With that the original nvme_tls_key_lookup()
> function can be dropped, and callers should key_lookup() followed by
> nvme_tls_psk_validate_key().
> It changes the return values of ->tls_err to carry the actual error
> codes from key validation instead of the generic -ENOKEY.
>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

[Severity: Low]
Should the commit message mention the other behavioral and API changes
in this patch?

The diff also enforces key->type =3D=3D &nvme_tls_psk_key_type in
nvme_tls_psk_validate_key() and remaps -EKEYEXPIRED to -ENOKEY, adds
nvme_keyring_validate() and nvmf_parse_keyring() to validate
NVMF_OPT_KEYRING against key_type_keyring, and adds -EKEYREVOKED to
nvmf_should_reconnect().

> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 04dc2f6007f25..cd86cb74d1aad 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c

[ ... ]

> @@ -246,6 +244,21 @@ key_serial_t nvme_tls_psk_default(struct key *keyrin=
g,
>  }
>  EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
> =20
> +int nvme_keyring_validate(struct key *keyring)
> +{
> +	int ret;
> +
> +	if (IS_ERR_OR_NULL(keyring))
> +		return -ENOKEY;
> +	down_read(&keyring->sem);
> +	ret =3D key_validate(keyring);
> +	if (!ret && keyring->type !=3D &key_type_keyring)
> +		ret =3D -EKEYREJECTED;
> +	up_read(&keyring->sem);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(nvme_keyring_validate);

[Severity: Medium]
Can nvme_keyring_validate() accept an uninstantiated keyring?

nvmf_parse_keyring() looks up the keyring directly via key_lookup(),
which can return a key in KEY_IS_UNINSTANTIATED state, and
key_validate() only checks flags and expiry rather than key->state.

Once stored in opts->keyring, nvme_tls_psk_refresh() can insert PSK
keys into keyring->keys via key_create_or_update().  If instantiation
fails, key_gc_unused_keys() skips keyring_destroy() on non-positive
keys and leaks the assoc_array nodes and key references.

Checking key_is_positive(keyring) avoids both this leak and a data race
if keyring_instantiate() later calls assoc_array_init() without
keyring->sem.

In this patch, nvme_tls_psk_validate_key() has the same omission,
though it is fixed later in commit "nvme-common: Separate out keytype
'psk'".

[ ... ]

> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
> index ab8971afa9734..5db12c4de1b07 100644
> --- a/include/linux/nvme-keyring.h
> +++ b/include/linux/nvme-keyring.h

[ ... ]

> @@ -34,9 +35,13 @@ static inline key_serial_t nvme_keyring_id(void)
>  {
>  	return 0;
>  }
> -static inline struct key *nvme_tls_key_lookup(key_serial_t key_id)
> +static inline int nvme_tls_psk_validate_key(struct key *key)
>  {
> -	return ERR_PTR(-ENOTSUPP);
> +	return -EKEYREJECTED;
> +}
> +static int nvme_keyring_validate(struct key *keyring)
> +{
> +	return -EKEYREJECTED;
>  }

[Severity: Medium]
Is inline missing on this stub?  When CONFIG_NVME_KEYRING is disabled,
translation units that include linux/nvme-keyring.h without calling
nvme_keyring_validate() (such as drivers/nvme/host/tcp.c) will emit
-Wunused-function warnings and fail to build under CONFIG_WERROR=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D3

