Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B105606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aXxauSkX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZwuVH9W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j9PhDMDZmlYdCFOVIYnR08ScYfyykA7HIwtlJqZTlPA=; b=aXxauSkXQQrjZl
	3Qu8vgR33Jw3OhnDx6198DUaDyLghRNxSYmQGi0XSDyfX6glitXMJKFQDqjhWjxIA/wVI7sCsSKTa
	YFxfLfv43bRM6B+PAkTsBbqstqdP2tF4SCFfLPvtLxOeQ/Alzk0mHuQAzL+hKUYH7PJR2pemUwV/f
	xfx1n2SY3zbbHeuSjFm7evTdslJME+JIZqBngJwkItKn1oDq8jmJ6aCNoMzanaXaQH1t3byNHpiES
	6d26krp2SvAjqMTJlkplJNpc3EanDoz5xRNO272mjyU1YoZLOB002EIBJCOEPFKzzoX0aZpDrfSK9
	n2G/BvDpS0n2wp5/5b0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaua5-00000008zeO-0hzu;
	Tue, 08 Dec 2026 12:46:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaua0-00000008zcv-3UJL
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:46:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 471506207D;
	Tue,  8 Dec 2026 12:46:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F371F00936;
	Tue,  8 Dec 2026 12:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733960;
	bh=j9PhDMDZmlYdCFOVIYnR08ScYfyykA7HIwtlJqZTlPA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DZwuVH9WQO1P2lASyfcrvJ99dhQkHR0fsuL/z+X7Y2QGjljzNqEGt3jkvhiszY5at
	 f5UXoOVbSuJvO1BgJ9UXWDKQVvn/jCklzhhv3F8DWQgKezhfCFGi+w91+xzkp9d++F
	 ykOnQNs0pze6KG/+84xgXMSg/E/HYpsGCxtc4Dla6MhZ0V6rtkGDCcr1Eju69rxQTR
	 3Ut1Bj/FVSI5jpkRbn/lHIv85l1wfIlwCAIuNjdthkRmdProNYygmCGd2+9CVVUkV0
	 N2JtmED/XPpgeI19gBfcqAZK7ldJ67eB2LQ8LDH5NLQIjGh6Vz4PMtP3lZgemU0rr0
	 pNXVMpqTfjerQ==
Message-ID: <sashiko-outbox-256498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 03/15] nvme-keyring: drop nvme_tls_psk_revoked()
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-3-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-3-78b559207d47@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:45:58 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme-tcp: nvme_tcp_tls_done() breaks reconnect stop on
  revoked/expired keys
--

commit ddbd293718c4f3f17c0923edea5838c583a741d3
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: drop nvme_tls_psk_revoked()

This commit replaces nvme_tls_psk_revoked() and nvme_tls_key_lookup() with
nvme_tls_psk_validate_key() using key_validate(), and updates callers to
call key_lookup() followed by nvme_tls_psk_validate_key().

> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 62a594b8ab9bf..55710558b4ea7 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c

[ ... ]

> @@ -2037,18 +2038,26 @@ static void nvme_tcp_tls_done(void *data, int sta=
tus, key_serial_t pskid)
>  		goto out_complete;
>  	}
> =20
> -	tls_key =3D nvme_tls_key_lookup(pskid);
> +	tls_key =3D key_lookup(pskid);
>  	if (IS_ERR(tls_key)) {
> -		dev_warn(ctrl->ctrl.device, "queue %d: Invalid key %x\n",
> +		dev_warn(ctrl->ctrl.device, "queue %d: key %08x not found\n",
>  			 qid, pskid);
>  		queue->tls_err =3D -ENOKEY;
> -	} else {
> -		queue->tls_enabled =3D true;
> -		if (qid =3D=3D 0)
> -			ctrl->ctrl.tls_pskid =3D key_serial(tls_key);
> +		goto out_complete;
> +	}
> +	ret =3D nvme_tls_psk_validate_key(tls_key);
> +	if (ret) {
>  		key_put(tls_key);
> -		queue->tls_err =3D 0;
> +		dev_warn(ctrl->ctrl.device, "queue %d: key %08x invalid\n",
> +			 qid, pskid);
> +		queue->tls_err =3D ret;
> +		goto out_complete;
>  	}

[Severity: Medium]
Can assigning ret directly to queue->tls_err prevent reconnect attempts from
stopping on revoked or expired TLS PSKs?

Previously, nvme_tcp_tls_done() mapped all lookup errors to -ENOKEY.  Now
nvme_tls_psk_validate_key() calls key_validate(), which returns -EKEYREVOKED
for revoked keys and -EKEYEXPIRED for expired keys.

When that error propagates to nvme_tcp_reconnect_or_remove(),
nvmf_should_reconnect() only stops retries for -EKEYREJECTED and -ENOKEY, so
the host keeps rescheduling reconnects instead of removing the controller.

Because nvme_tcp_consume_tls_record() returns -EKEYEXPIRED for TLS KeyUpdate
records where reconnect is wanted, normalizing validation failures to -ENOK=
EY
in nvme_tcp_tls_done() would avoid conflating the two.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D3

