Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E5E606A69C
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bSuz0hvm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIx2ClMr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TBBCNx8+rZ2EW3FXT3foZnhzdnHByuV8j9AaobGkMxM=; b=bSuz0hvmFFMp+2
	FLZDG3wMtj+6RrSnva3TAkSVrnzK+kgFeAyKExmLEbhOf8g+11NR1b010PahOQ9GNT3BX7D6v35j6
	sTo6g0IhDAUhFdRFDuYIsuydisoOZWbk+T0sLJHq/7HCEtqvPKTq0IhoyP1HEAKw2YO6ExyVxHYyF
	FnSz/rJnjVBO+euxPAGDy5awoPVKPPCCng/p5g9/BN7h4iKZEcCC8Rfz2WYbuG/TV64BYtO8uoWi9
	4pb++UO/P8BsfcuegM/rDZFTbpakpNv4sbbKHBR/m7Df2Hk81nz7tnleWUA4q/gnAFtREEO9Okxnk
	ufr+DceOqyDLp9rkLCqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauag-00000008zqw-21zE;
	Tue, 08 Dec 2026 12:46:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauab-00000008zou-3hmY
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:46:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78E8B43615;
	Tue,  8 Dec 2026 12:46:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEF381F00A10;
	Tue,  8 Dec 2026 12:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733997;
	bh=TBBCNx8+rZ2EW3FXT3foZnhzdnHByuV8j9AaobGkMxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LIx2ClMrdKyq0I00r1xW8pJTYxb0Oe04/h2KlfDMmpCHKYHaOf3grODRIG4y8ezDT
	 KL7WmLeoxOXeT5UyufqV3pi9Kp2Yp80DRDf+Q+oHBObUGlJI0OfuT6aGjfA7TEmuNI
	 cGpZVMqoUAov9FsfTWCi1x1tnW/ZugeCjPTTEWy4+lb9P2+jtWyx/vdpsIDpfNWtue
	 b6Yvv99JyUTUOzW+Vg6eKbz7AksmzFVsWP1NIY2jgQo2jvoBMuybvB+QQ4MqgyGM7Z
	 oU1cEqzevUjiTAE+zWvjir4GPDuso0E1M8RTfC1MWEyUi+N0WP8RgNIB6STa2haHV8
	 8kb8aJN0zdsOw==
Message-ID: <sashiko-outbox-256500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/15] nvme-auth: wait for authentication to finish
 when changing keys
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-12-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-12-78b559207d47@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:46:36 +0000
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme-auth: missing key_put() in nvme_auth_extract_key() leaks
  key ref
- [Low] nvme: missing Fixes trailer for commit f50fff73d620
--

commit 921cf529eec9aaea232679ad63b6284c0f70b221
Author: Hannes Reinecke <hare@kernel.org>

> nvme-auth: wait for authentication to finish when changing keys
>
> When changing DH-HMAC-CHAP keys in sysfs we need to wait for authenticati=
on
> to complete on all queues. Otherwise the user might change the keys while
> authentication is in progress, causing the authentication to fail and
> I/O to be interrupted.
>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> Reviewed-by: Sagi Grimberg <sagi@grimberg.me>

[Severity: Low]
This looks like a bug fix for concurrent key updates during
re-authentication.  Should this include:

  Fixes: f50fff73d620 ("nvme: implement In-Band authentication")

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 768e167cb283c..47e36e1f37c6e 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -892,7 +892,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> -
> +	flush_work(&ctrl->dhchap_auth_work);
>  	return count;
>  }

[Severity: Medium]
Does nvme_auth_extract_key(), called earlier in dhchap_secret_store() and
dhchap_ctrl_secret_store(), leak a struct key reference when validation fai=
ls?

drivers/nvme/common/auth.c:nvme_auth_extract_key() {
    ...
	if (!kstrtos32(input, 0, &key_serial) && key_serial > 0) {
		key =3D key_lookup(key_serial);
		if (!IS_ERR(key)) {
			if (!nvme_dhchap_validate_key(key)) {
				*generated =3D false;
				return key;
			}
		}
	}
	/* Check if @input is a key description */
	key =3D nvme_dhchap_psk_lookup(input);
    ...
}

In commit "nvme-auth: allow to specify the key by key serial", key_lookup()
acquires a usage reference on key, and nvme_dhchap_validate_key() does not
release it on error.

When an administrator writes a valid positive key serial for a non-dhchap or
revoked key, key is overwritten by nvme_dhchap_psk_lookup(), leaking the
reference and pinning the key in memory.  Calling key_put(key) when
validation fails would avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D12

