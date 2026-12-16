Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F96606A326
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 16:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZBLnLnTk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhWnJ3UW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BupmWSXGwx3mPS3IiXRwXGuQl2MhYT8oRnZYXwlGIYM=; b=ZBLnLnTkwPIzKa
	5HjsGxu4uYx4RhJkJTuoH4e6f7MLtgsMewE1yljsTmXoqvP+pWVVfoR5qs+bYRbD3qjtXE/L1GJlk
	07m8ubTpSgWUqjzuPvNIhs/mpZdwnLxxgcg/GzrA/82eVfrDuw/tX5cuoozXhZ4M2r43UEnJ/WfBl
	kAvdjjT79+Au7i6I6iK2AiyGn9avht7ECRJvbw+6uwey8ThlzTd1imVDPiaH/adbhB9OqPdrIUQtI
	hXnRjVdI/pSDLeEeLiQr/e1rdzeBdMzaJZNPDqwJouUGuEAIIyEUH3Sh5SkDiUJflpadagSnFY8Iv
	hjyWMbfL+SSxNz4/iEgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsAO-0000000ETkP-3NRW;
	Wed, 16 Dec 2026 16:47:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsAN-0000000ETjt-0gHH
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 16:47:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A1F2E43714;
	Wed, 16 Dec 2026 16:47:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6CE11F00936;
	Wed, 16 Dec 2026 16:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439666;
	bh=BupmWSXGwx3mPS3IiXRwXGuQl2MhYT8oRnZYXwlGIYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IhWnJ3UWrMzq57D76vSE9ib6YnQEmUFW+VuQ01PKBbg+3b7w/DvfXbgFVybrYDIPl
	 ZaD1n3PZbDQXTXwam1wKShsOAsG3wucurHsh/qavn+YtG9iQ5p+vsuxZeOu9KXzmTp
	 fWkInOMUqXCDDMAaKfcDC6wBXlim7QO4DV1zx0Bsyu/XPWlPu+y9rriPXH/3iN8v3s
	 a2YypRzCXygP5dV17rbGNBjIPXZWxCAliSdvuyXaUOMWcISnt6fC8teyScn5SRKXOt
	 Kql8vSHqTjhD7O+z2Z+twQstKdZdFymY4e+vn+3MuRVukJ7ug3BTMq0LDInZkWiLjH
	 yK0rGC3WycnTQ==
Message-ID: <sashiko-outbox-273520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 06/11] nvme-common: Separate out keytype 'psk'
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v10-6-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-6-2aa8028e00fa@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:47:45 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nvme-common: NVME_KEYRING=3Dy with NVME_KEYTYPE_PSK=3Dm breaks
  vmlinux link
- [High] nvmet: dropping NVME_KEYRING select breaks vmlinux link and
  target TLS
- [Medium] nvme-common: missing inline on nvme_keyring_validate() stub
  breaks WERROR
--

commit 8415b10331445be06305f022c28542a9fb6adbfd
Author: Hannes Reinecke <hare@kernel.org>

nvme-common: Separate out keytype 'psk'

This commit moves the 'psk' keytype definition and its lookup and validation
helpers out of drivers/nvme/common/keyring.c into a separate nvme-keytype-p=
sk
module selected via CONFIG_NVME_KEYTYPE_PSK.

> diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
> index f1639db65fd38..f62b0080d8ab5 100644
> --- a/drivers/nvme/common/Kconfig
> +++ b/drivers/nvme/common/Kconfig
> @@ -3,6 +3,11 @@
>  config NVME_KEYRING
>         tristate
>         select KEYS
> +       select NVME_KEYTYPE_PSK if NVME_TCP_TLS
> +
> +config NVME_KEYTYPE_PSK
> +       tristate
> +       select KEYS

[Severity: High]
Can this break vmlinux linkage when CONFIG_NVME_KEYRING=3Dy and
CONFIG_NVME_KEYTYPE_PSK=3Dm?

With CONFIG_NVME_HOST_AUTH=3Dy, CONFIG_NVME_TCP_TLS=3Dn, CONFIG_NVME_TARGET=
=3Dm,
and CONFIG_NVME_TARGET_TCP_TLS=3Dy, NVME_HOST_AUTH forces CONFIG_NVME_KEYRI=
NG=3Dy
while NVME_TARGET selects CONFIG_NVME_KEYTYPE_PSK=3Dm.  Because
IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK) is true for m, built-in
nvme_tls_psk_default() calls nvme_tls_psk_lookup() in modular
nvme-keytype-psk.ko, failing the vmlinux link with an undefined reference.

Selecting NVME_KEYTYPE_PSK if NVME_TCP_TLS || NVME_TARGET_TCP_TLS under
config NVME_KEYRING avoids the mismatch.

[ ... ]

> diff --git a/drivers/nvme/target/Kconfig b/drivers/nvme/target/Kconfig
> index 69bde270115e2..c0cb0dbc4ff47 100644
> --- a/drivers/nvme/target/Kconfig
> +++ b/drivers/nvme/target/Kconfig
> @@ -4,8 +4,7 @@ config NVME_TARGET
>  	tristate "NVMe Target support"
>  	depends on BLOCK
>  	select CONFIGFS_FS
> -	select NVME_KEYRING if NVME_TARGET_TCP_TLS
> -	select KEYS if NVME_TARGET_TCP_TLS
> +	select NVME_KEYTYPE_PSK if NVME_TARGET_TCP_TLS
>  	select SGL_ALLOC

[Severity: High]
Does dropping "select NVME_KEYRING if NVME_TARGET_TCP_TLS" break both vmlin=
ux
linkage and standalone target TLS?

When CONFIG_NVME_TARGET=3Dy and CONFIG_NVME_KEYRING=3Dm (for example with
CONFIG_NVME_TCP=3Dm and CONFIG_NVME_TCP_TLS=3Dy), built-in nvmet_ports_make=
() and
nvmet_auth_insert_psk() call nvme_keyring_id() and nvme_tls_psk_refresh() in
modular nvme-keyring.ko, failing the vmlinux link.

In a target-only TLS build (CONFIG_NVME_TARGET_TCP_TLS=3Dy with
CONFIG_NVME_KEYRING=3Dn), nvme_keyring_id() resolves to the stub returning =
0,
leaving port->keyring NULL so nvmet_addr_tsas_store() rejects enabling TLS
1.3 with -EINVAL; nvmet_auth_insert_psk() also fails with -ENOTSUPP.

Keeping "select NVME_KEYRING if NVME_TARGET_TCP_TLS" alongside
NVME_KEYTYPE_PSK fixes both problems.

> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
> index 5db12c4de1b07..79fc37c2d43e2 100644
> --- a/include/linux/nvme-keyring.h
> +++ b/include/linux/nvme-keyring.h

[ ... ]

> @@ -35,10 +51,6 @@ static inline key_serial_t nvme_keyring_id(void)
>  {
>  	return 0;
>  }
> -static inline int nvme_tls_psk_validate_key(struct key *key)
> -{
> -	return -EKEYREJECTED;
> -}
>  static int nvme_keyring_validate(struct key *keyring)
>  {
>  	return -EKEYREJECTED;

[Severity: Medium]
Should nvme_keyring_validate() be marked inline like the other stubs in this
#else block?

Without inline, compiling a translation unit that includes
include/linux/nvme-keyring.h without calling nvme_keyring_validate() (such =
as
the new drivers/nvme/common/keytype-psk.c) with CONFIG_NVME_KEYRING=3Dn tri=
ggers
-Wunused-function and fails the build under CONFIG_WERROR=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D6

