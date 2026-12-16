Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04EB606A322
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=haohyef6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZDSLaKY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eobeGqmyVzin2p0HjfzYaqLBf8veHQsb/jpp9E3m8JU=; b=haohyef6uaSOL3
	EOiY4rZXN+TFdTT9mViTFGk71DJMhZQtcWFtrRSySO81qMQGUyj2tCo7iLXHeTS4IcN8YnUSBjIK1
	QHUB8a2+8xe8wOc/cbUJQlJank9FE1A7Sfx9W7Tug3lNvA17sScH0WjyfNc4qvsgEqYqKD4FdM6T+
	CPPDzzpwh1ULMi6bVZjKdgb8y84ZHFb0V+NORjCOTTaRSConl4ONiJkEYXngGt0u5JZaO/UGfih1S
	+m8mvuA8czn2fe7iI2eSSH3g4WyYfyTcD4QOhQ2dZrR1PLYHvVWLEcd8krMqZA9jWa4yWob7jI1Xv
	ySi9/e6dC4v0i2kO82lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnxb-0000000DgsI-1Uta;
	Wed, 16 Dec 2026 12:18:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnxZ-0000000DgsC-2cpX
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:18:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5F525437F8;
	Wed, 16 Dec 2026 12:18:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 878011F01562;
	Wed, 16 Dec 2026 12:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423497;
	bh=eobeGqmyVzin2p0HjfzYaqLBf8veHQsb/jpp9E3m8JU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mZDSLaKYpChiRRCkWAXihRln6IobjLjuDvYLQLwS5qNMtAr6SJZDe85D9Xcl2Jzpb
	 HAXNkybgYJB0CDmE7M+Ltct1y5IvE7JnZ5UoxkqYrWpZjhM1ZkT+IGQE1eWLsjFY8q
	 kGZZR5N1SS4dm29gyf8q7DCmHTZ5eubBakMn7+qjBKjuNf8vwzgFG5ResansYhZ3v4
	 YPqWtffh3Et7Do0kNJ8DQ6h06fVkUObPZvNZE3tBXAskrK63dM61S3edNuPbf1uDyO
	 +CiQaYo7SXSZHszFottdINF3g1wHwqZVE48/fDfJSrqZyMRWSV6EtY74YQcTwNUf+H
	 0Lb65/i/9EBcQ==
Message-ID: <sashiko-outbox-272999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 07/11] nvme-keyring: add 'dhchap' key type
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v9-7-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-7-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 12:18:16 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvme-keyring: nvme_dhchap_psk_update() corrupts key quota and
  key->datalen
- [High] nvme-keyring: select bypasses depends on NET causing NULL deref
- [Medium] nvme-keyring: missing rcu_barrier() in
  nvme_keytype_dhchap_exit()
- [Low] nvme-keyring: MAINTAINERS lists keytype-dhchap.c instead of
  keytype_dhchap.c
--

commit 30c55f11775a114393ad2c90cb1c0928ef4a8cbe
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: add 'dhchap' key type

This commit adds a standalone 'dhchap' key type module for storing and
formatting NVMe DH-HMAC-CHAP secret keys using a user-type compatible
payload.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 5a329c4d10c42..987250c5f07cb 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -20051,6 +20051,7 @@ NVM EXPRESS FABRICS AUTHENTICATION
>  M:	Hannes Reinecke <hare@suse.de>
>  L:	linux-nvme@lists.infradead.org
>  S:	Supported
> +F:	drivers/nvme/common/keytype-dhchap.c

[Severity: Low]
The new file is drivers/nvme/common/keytype_dhchap.c (with an underscore), =
so
this hyphenated entry will not match it in scripts/get_maintainer.pl.

> diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/k=
eytype_dhchap.c
> new file mode 100644
> index 0000000000000..05ba8451df33f
> --- /dev/null
> +++ b/drivers/nvme/common/keytype_dhchap.c

[ ... ]

> +static int nvme_dhchap_psk_update(struct key *key, struct key_preparsed_=
payload *prep)
> +{
> +	struct user_key_payload *upayload =3D NULL;
> +	int ret;
> +
> +	/* check the quota and attach the new data */
> +	ret =3D key_payload_reserve(key, prep->quotalen);
> +	if (ret < 0)
> +		return ret;
> +
> +	/*
> +	 * The key data is the actual key material plus
> +	 * 4 bytes of CRC plus 1 byte version and 1 byte hmac.
> +	 * And we need to subtract these extra bytes in order
> +	 * for user_read() to just return the key material.
> +	 */
> +	key->datalen =3D prep->quotalen - 6;

[Severity: High]
Does overwriting key->datalen here leak 6 bytes of key quota on every
subsequent update?

key_payload_reserve() computes delta =3D (int)datalen - key->datalen and ad=
ds
delta to both key->user->qnbytes and the 16-bit unsigned short key->quotale=
n.
Shrinking key->datalen by 6 without releasing those bytes makes every later
KEYCTL_UPDATE of the same key charge another 6 bytes, eventually failing wi=
th
-EDQUOT or wrapping key->quotalen modulo 65536 so key_put() permanently lea=
ks
65536 bytes from key->user->qnbytes.

In addition, user_read() uses upayload->datalen rather than key->datalen (a=
nd
this key type uses nvme_dhchap_psk_read()), whereas user_describe() prints
key->datalen, making the reported length change between creation and update.
Removing this assignment keeps key->datalen in sync with
key_payload_reserve() and generic_key_instantiate().

[ ... ]

> +static struct key_type nvme_dhchap_psk_key_type =3D {
> +	.name           =3D "dhchap",
> +	.flags          =3D KEY_TYPE_NET_DOMAIN,

[Severity: High]
Can setting KEY_TYPE_NET_DOMAIN unconditionally cause a NULL pointer
dereference when CONFIG_NET is disabled?

NVME_KEYTYPE_DHCHAP is promptless, so its depends on NET in Kconfig is
bypassed when NVME_AUTH selects it in commit "nvme-auth: switch to use
'struct key'" (for example with drivers/nvme/common/.kunitconfig where
CONFIG_NET=3Dn), emitting an unmet dependency warning while still building =
this
module.  With CONFIG_NET=3Dn, init_nsproxy.net_ns is NULL, so
key_set_index_key() dereferences current->nsproxy->net_ns->key_domain on the
first dhchap key creation or lookup.

Gating KEY_TYPE_NET_DOMAIN on IS_ENABLED(CONFIG_NET) (or omitting it if net=
ns
scoping is unnecessary) and dropping depends on NET from NVME_KEYTYPE_DHCHAP
avoids both the Kconfig warning and the oops.

[ ... ]

> +static void __exit nvme_keytype_dhchap_exit(void)
> +{
> +	unregister_key_type(&nvme_dhchap_psk_key_type);
> +}

[Severity: Medium]
Can unloading nvme-keytype-dhchap race with a pending
nvme_dhchap_psk_free_payload_rcu() callback and execute freed module text?

nvme_dhchap_psk_update() schedules nvme_dhchap_psk_free_payload_rcu() via
call_rcu() without pinning the module.  Neither unregister_key_type() nor
free_module() calls rcu_barrier() (they only call synchronize_rcu()), so the
module text can be unmapped before the callback runs:

CPU0                              CPU1
key_update()
  nvme_dhchap_psk_update()
    call_rcu(...,
      nvme_dhchap_psk_free_payload_rcu)
                                  delete_module()
                                    nvme_keytype_dhchap_exit()
                                      unregister_key_type(...)
                                    free_module()
                                      free_mod_mem(mod)
<softirq / rcu>
  nvme_dhchap_psk_free_payload_rcu()  <-- use-after-free

Calling rcu_barrier() after unregister_key_type() in
nvme_keytype_dhchap_exit() drains any in-flight callbacks before unload
completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v9-0-6fa48550137d@kernel.org?part=3D7

