Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2D7606A32E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 16:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bh/wnNrc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhZVtvEJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DxsMunQKo23P0EV/b84n8JYF1oV3/tRAIMAF7y3ma0Y=; b=Bh/wnNrcoQkuO7
	KURfGXqq1ZrLZhLEVSk7VfZS/ZnbMtJwGY5Q1Iht/IUl7Si5fht3SD/zzYOjOhAF6wyMvUR2Q3VX2
	d3PmMYJ+AXIRg4cNvGk0ArNoLgGG5leyEsZS0J6uo4cFyqpeglyGcshgVHx1kAESeJEc8GyVCMLmI
	bAEZzjpiSzhMhGu/YojYRgClnQPSqe+T5wDOp3xg2/W1Ea1hLV/UCvXiQnqrLI5pU3FfXZ050GWqz
	n0oq8vb4EsWTxF4ZZdp+9R4KQ9UMw+XV+HYVyav7kiLiqk7Gv3iX2rjELdlulTQliFKm/4dacV6P6
	n32RnuIPRI+QWaoLBzYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeajn-000000034Pm-26Ka;
	Fri, 18 Dec 2026 16:23:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeajh-000000034O2-1F5c
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 16:23:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B5B943006;
	Fri, 18 Dec 2026 16:23:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACC241F000DB;
	Fri, 18 Dec 2026 16:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610992;
	bh=DxsMunQKo23P0EV/b84n8JYF1oV3/tRAIMAF7y3ma0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hhZVtvEJTikgPLIisuvUL0qS9j00DDxZLbHeoPJnVDSli+r3tgDRs8KnWhb9Xv5Bl
	 +Z2ZF2pATgdDbqplLtl/KA2R+gG1UHr2FSGUAZuIlxgx/7FsXHpYhdkSxcXmeHyQQ9
	 tsTkeACUFBFFKbcMtrwDMPt9hbPsvwobTad6ZYsCv/d+tXEsVD3xWgjyWySLxkxppS
	 0nME4TTq2wIwZnCrkh1esRrlbew7W0thtwU5nWinNaMDORzSMSiSj3mgEY3D4T537D
	 XrQZm0aTm79u5BRafThMbp+k8CuL3AQ/NZycfOqgU9YuAV19BV+1elIt82xTyaBKQt
	 x6xDnp/v2Bo8w==
Message-ID: <sashiko-outbox-278171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 10/11] nvmet-auth: parse dhchap key from configfs
 attribute
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-10-e6c531595986@kernel.org>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
 <20261218-dhchap-keyring-v4-v12-10-e6c531595986@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:23:11 +0000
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
- [Low] nvmet-auth: commit message falsely claims old key is invalidated
  on update
- [Low] nvmet-auth: strcspn() in nvmet_auth_set_key() leaves trailing
  whitespace
--

commit dee32d6c1b29c5e70bc910929d278387cfae93a4
Author: Hannes Reinecke <hare@kernel.org>

nvmet-auth: parse dhchap key from configfs attribute

This commit parses DH-HMAC-CHAP keys into struct key objects when written
through configfs and holds references to them on controllers, removing the
now-unused nvme_auth_extract_key() helper.

> When a new key is written into the configfs interfaces the old
> key gets invalidated such that it'll be cleared out by garbage collection
> once the last reference is dropped.

[Severity: Low]
Is the commit message accurate in stating that the old key gets invalidated?

nvmet_auth_update_key() only drops the host's reference with key_put(old_ke=
y)
and never calls key_invalidate().  Because nvme_dhchap_psk_create() links
keys with a NULL keyring, dropping the last reference schedules garbage
collection directly.

Calling key_invalidate() would also fail nvme_dhchap_validate_key() for
active controllers still using the old key, breaking the soft-state
re-authentication behavior in nvmet_host_dhchap_key_store().

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 669b2b4588c6b..02467180fabc1 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c

[ ... ]

>  int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
>  		       bool set_ctrl)
>  {

[ ... ]

> +	len =3D strcspn(secret, "\n");
> +	key =3D nvme_dhchap_psk_create(secret, len);
> +	if (IS_ERR(key)) {
> +		pr_debug("%s: invalid key specification\n", __func__);
> +		return PTR_ERR(key);
>  	}
> -	dhchap_secret =3D kstrdup(secret, GFP_KERNEL);
> -	if (!dhchap_secret)
> -		return -ENOMEM;
>  	down_write(&nvmet_config_sem);
> -	if (set_ctrl) {
> -		kfree(host->dhchap_ctrl_secret);
> -		host->dhchap_ctrl_secret =3D strim(dhchap_secret);

[Severity: Low]
Can strcspn(secret, "\n") reject keys that have trailing whitespace?

Previously, nvmet_auth_set_key() used strim() to strip trailing spaces, tab=
s,
carriage returns, and newlines.  Now only "\n" is stripped before passing t=
he
key string to nvme_dhchap_psk_create() -> nvme_dhchap_psk_preparse().

Because nvme_dhchap_psk_preparse() treats the trailing ':' as optional,
omitting it with trailing spaces, tabs, or '\r' before '\n' leaves those
bytes in datalen and makes base64_decode() fail with -EINVAL.  Extending the
strcspn() reject set to " \t\r\n" would preserve the previous behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v12-0-e6c531595986@kernel.org?part=3D10

