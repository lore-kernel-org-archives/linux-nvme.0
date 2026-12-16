Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED75606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OjMLGpTr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhOqb87A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F3qTaUi1jtD8VV+QFbSUMK0v9fjYxuEPsqNml7llNow=; b=OjMLGpTr3RqzeQ
	3RuR0doOy/X/ulYOcSxOOkojSlPLPuFzwUQj4BxxNbYXvfTALRM63Y/c1zbeXpVApGVdP2Bs+gvW8
	+nBmZ+qDJ44huxFbUKVZedWVHqzDrXUcJ68hhn/Ch1o1xpZjK8lK581zA1aYCC27ZQNiDnVtMHQxx
	w+tFyobmYudmWMB4At89FxLJYJ/mfNkUnLjM1mCZvQmTSscgdFTm4dz3g1gmN5e27pllN6WzlLws5
	PVBHSpNxJk8S9F+haNwQjmfKCTShbuOxkcitLE5qCHPigQfIzM/jBE3kyunD/Sikwxp6mRXtHGTmo
	307E2ns/A2W8UCFx3dZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo0n-0000000DhPq-2ZhZ;
	Wed, 16 Dec 2026 12:21:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo0j-0000000DhOT-3ezs
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:21:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0CCFC62750;
	Wed, 16 Dec 2026 12:21:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1844F1F01566;
	Wed, 16 Dec 2026 12:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423692;
	bh=F3qTaUi1jtD8VV+QFbSUMK0v9fjYxuEPsqNml7llNow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FhOqb87A61M19hBRgDdpkLXkJSxGGXIRpAag8mzHUsgrWqtIuxyJVQ9Lfha4X5k1H
	 4XYMTZ4MqKxwIlD30QMVpL83z+sHHZrxTRfpW6zojvMr5vItNGwtjpBQo2Hrt4ZYD9
	 wf0IwkNmgqNl9rARnlZDLysmJKDFXnv6QOCwO0nKUWctPrjxrjjLP850EPnbfFBMMt
	 JVJdDuJ9jXIR7D+3KRciw0tzm/PBOXuST9zbWrhUp+37eXsTt0CVqwdB/oZ1Mr4hQW
	 1Sk/H8D/a991kVbsShJLG2e2kW3I+fFQJupUluXy6K/gg1BZs9vOz7br7yh0vpq6zL
	 uhfwI3ofNPh5A==
Message-ID: <sashiko-outbox-273007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/11] nvme-auth: switch to use 'struct key'
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v9-8-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-8-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 12:21:31 +0000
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
- [High] nvme-auth: unmet NET dependency for NVME_KEYTYPE_DHCHAP causes
  NULL deref
- [High] nvme-auth: NULL deref on optional secrets/unwind in
  nvme_auth_init_ctrl()
- [High] nvme-target: NULL dereference in nvmet_setup_auth() via
  key_invalidate()
- [Low] nvme-target: nvme_dhchap_psk_hash() called unlocked under
  AUTH_DEBUG
--

commit f293bffe3c88ad23cb39c3293fb844273fa3b6d3
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: switch to use 'struct key'

This commit converts NVMe host and target DH-HMAC-CHAP authentication
from the internal struct nvme_dhchap_key representation to the kernel
key subsystem using the dhchap key type, and removes the old key
helpers.

> diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
> index 2531bd1e6e591..e9e4904726afa 100644
> --- a/drivers/nvme/common/Kconfig
> +++ b/drivers/nvme/common/Kconfig
> @@ -24,6 +24,7 @@ config NVME_AUTH
>  	select CRYPTO_DH_RFC7919_GROUPS
>  	select CRYPTO_LIB_SHA256
>  	select CRYPTO_LIB_SHA512
> +	select NVME_KEYTYPE_DHCHAP
> =20
>  config NVME_AUTH_KUNIT_TEST
>  	tristate "KUnit tests for NVMe authentication" if !KUNIT_ALL_TESTS

[Severity: High]
Does selecting NVME_KEYTYPE_DHCHAP here violate its "depends on NET"
dependency when CONFIG_NET is disabled?

NVME_AUTH, NVME_HOST_AUTH, and NVME_TARGET_AUTH do not depend on NET
(for example, drivers/nvme/common/.kunitconfig enables NVME_HOST_AUTH
without NET).  Because nvme_dhchap_psk_key_type sets
KEY_TYPE_NET_DOMAIN, creating a dhchap key on a CONFIG_NET=3Dn kernel
triggers a NULL pointer dereference in key_set_index_key() when
reading current->nsproxy->net_ns->key_domain, since
init_nsproxy.net_ns is NULL.

[ ... ]

> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index 295e0a9533c89..ebb5031ca5c36 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c
> @@ -1038,13 +1038,21 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>  	INIT_WORK(&ctrl->dhchap_auth_work, nvme_ctrl_auth_work);
>  	if (!ctrl->opts)
>  		return 0;
> -	ret =3D nvme_auth_parse_key(ctrl->opts->dhchap_secret, &ctrl->host_key);
> -	if (ret)
> +	ctrl->host_key =3D nvme_auth_extract_key(ctrl->opts->dhchap_secret,
> +				strlen(ctrl->opts->dhchap_secret));
> +	if (IS_ERR(ctrl->host_key)) {
> +		ret =3D PTR_ERR(ctrl->host_key);
> +		ctrl->host_key =3D NULL;
>  		return ret;
> -	ret =3D nvme_auth_parse_key(ctrl->opts->dhchap_ctrl_secret,
> -				  &ctrl->ctrl_key);
> -	if (ret)
> +	}
> +
> +	ctrl->ctrl_key =3D nvme_auth_extract_key(ctrl->opts->dhchap_ctrl_secret,
> +				strlen(ctrl->opts->dhchap_ctrl_secret));
> +	if (IS_ERR(ctrl->ctrl_key)) {
> +		ret =3D PTR_ERR(ctrl->ctrl_key);
> +		ctrl->ctrl_key =3D NULL;
>  		goto err_free_dhchap_secret;
> +	}
> =20
>  	if (!ctrl->opts->dhchap_secret && !ctrl->opts->dhchap_ctrl_secret)
>  		return 0;
> @@ -1065,10 +1073,12 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
> =20
>  	return 0;
>  err_free_dhchap_ctrl_secret:
> -	nvme_auth_free_key(ctrl->ctrl_key);
> +	key_invalidate(ctrl->ctrl_key);
> +	key_put(ctrl->ctrl_key);
>  	ctrl->ctrl_key =3D NULL;
>  err_free_dhchap_secret:
> -	nvme_auth_free_key(ctrl->host_key);
> +	key_invalidate(ctrl->host_key);
> +	key_put(ctrl->host_key);
>  	ctrl->host_key =3D NULL;
>  	return ret;
>  }

[Severity: High]
Can strlen(ctrl->opts->dhchap_secret) or
strlen(ctrl->opts->dhchap_ctrl_secret) dereference NULL here?

Both options are optional, so any NVMe-oF connection without
DH-HMAC-CHAP secrets (or with unidirectional authentication) crashes
before reaching the NULL check below.

In the error unwind below, key_invalidate() also dereferences NULL
when ctrl->ctrl_key or ctrl->host_key is unset, since unlike key_put()
it accesses key->flags unconditionally.  This is fixed later in the
series by commit "nvme: parse dhchap keys during option parsing", but
breaks git bisect at this commit.

[ ... ]

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 150818d7009d8..d505b357d239c 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c

[ ... ]

> @@ -188,42 +191,42 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct=
 nvmet_sq *sq, bool reset)

[ ... ]

> -	nvme_auth_free_key(ctrl->host_key);
> +	key_invalidate(ctrl->host_key);
> +	key_put(ctrl->host_key);
>  	ctrl->host_key =3D host_key;
> -	nvme_auth_free_key(ctrl->ctrl_key);
> +	key_invalidate(ctrl->ctrl_key);
> +	key_put(ctrl->ctrl_key);
>  	ctrl->ctrl_key =3D ctrl_key;

[Severity: High]
Will key_invalidate() dereference NULL on initial connection or
unidirectional re-authentication?

Unlike key_put(), key_invalidate() does not check for NULL before
accessing key->flags.  During nvmet_alloc_ctrl() ->
nvmet_setup_auth(), both ctrl->host_key and ctrl->ctrl_key are NULL,
causing an immediate NULL pointer dereference on every authenticated
target connection.  This is fixed later in the series by commit
"nvmet-auth: parse dhchap key from configfs attribute", but breaks
git bisect here.

>  	ctrl->shash_id =3D host->dhchap_hash_id;
>  #ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
> -	pr_debug("%s: using hash %s key %*ph\n", __func__,
> -		 ctrl->host_key->hash > 0 ?
> -		 nvme_auth_hmac_name(ctrl->host_key->hash) : "none",
> -		 (int)ctrl->host_key->len, ctrl->host_key->key);
> -	if (ctrl->ctrl_key)
> -		pr_debug("%s: using ctrl hash %s key %*ph\n", __func__,
> -			 ctrl->ctrl_key->hash > 0 ?
> -			 nvme_auth_hmac_name(ctrl->ctrl_key->hash) : "none",
> -			 (int)ctrl->ctrl_key->len, ctrl->ctrl_key->key);
> +	host_hash =3D nvme_dhchap_psk_hash(ctrl->host_key);
> +	pr_debug("%s: using hash %s key %u\n", __func__,
> +		 host_hash > 0 ?
> +		 nvme_auth_hmac_name(host_hash) : "none",
> +		 key_serial(ctrl->host_key));
> +	if (ctrl->ctrl_key) {
> +		ctrl_hash =3D nvme_dhchap_psk_hash(ctrl->ctrl_key);
> +		pr_debug("%s: using ctrl hash %s key %u\n", __func__,
> +			 ctrl_hash > 0 ?
> +			 nvme_auth_hmac_name(ctrl_hash) : "none",
> +			 key_serial(ctrl->ctrl_key));
> +	}
>  #endif

[Severity: Low]
Is nvme_dhchap_psk_hash() called without holding key->sem here?

nvme_dhchap_psk_hash() calls user_key_payload_locked(), which expects
key->sem to be held and the key validated.  Calling it with only
nvmet_config_sem held triggers a lockdep RCU warning under
CONFIG_NVME_TARGET_AUTH_DEBUG and CONFIG_PROVE_RCU, and can read a
NULL or freed payload if the key is concurrently revoked.  This is
fixed later in the series by commit "nvmet-auth: parse dhchap key
from configfs attribute".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v9-0-6fa48550137d@kernel.org?part=3D8

