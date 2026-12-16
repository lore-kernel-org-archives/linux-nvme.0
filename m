Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E12606A326
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 16:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oL3V7b5/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYOjV56w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zOQL8huQ8/qZxyBvUEBtBnLGCVTXKtMFYS6uDVrssus=; b=oL3V7b5/lmAkd4
	bRZ7qbAt9beSAeba4vaKk0ZW6RUAJXsqDYMO/MCaIZr4T4MGzJSv2Nov5/DC6NYZ0N0BCxxacNPlS
	eH0r8yx3dx8Hhee1Pn09S0s7h+KPSt2YFR1iSmfc5DNc/60sUNsZk8FujJIuitR3GRsTGOXdfcuEn
	IRvlziF2kYWOFcGtV95vb7lVvxdZ6OhhJ8XtE0MmBGuWNdPwCQvPpiE0z7/1MhHTZAGHTXAT+zL1r
	TlzI5rvmPx6PJYeIUaw5CaXili5Zzoc25Tl2A/P2gNEcFS+7q2sAWZEj9y40NfB7UrVHBw21kYL1V
	y6PXjQQFMz6S0AsD5mcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsCJ-0000000EUAn-2e1g;
	Wed, 16 Dec 2026 16:49:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsCH-0000000EUA9-3OUj
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 16:49:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3127162D8E;
	Wed, 16 Dec 2026 16:49:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D16D1F00936;
	Wed, 16 Dec 2026 16:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439784;
	bh=zOQL8huQ8/qZxyBvUEBtBnLGCVTXKtMFYS6uDVrssus=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AYOjV56w+QgVkKWG7xe4HavLUdBt9BdHKmb0x245zhMvn5G/17ryBN+CX2g1c6iod
	 lHD/Fbx9rCWeooBwItdsK3Lj6Amgl6a4UOpg3e6IhcOHgxV01+6J6zrnvQOYDkqbnE
	 4cEy9smD1vv70sF2fIHlUcas7UvJ+RCAbW+vNhz2+xxaG8J4o8sko+f8djA1OmEoc3
	 WbHA15m5Y485JpGLUhJRtoavC5y1aVPChuI8aD1p57mS/FLM/CIqkwAPOALY18fv6W
	 28vmfULG+n18wv3zW1A5Si2bVmGK0Tr5NWjAkFEaywRVL969+r54hBwLItf76zxP2v
	 B/aBs3tTrv3yw==
Message-ID: <sashiko-outbox-273534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 05/11] nvme-auth: wait for authentication to finish
 when changing keys
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v10-5-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-5-2aa8028e00fa@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:49:43 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme-auth: unsynchronized key update and flush_work() in
  sysfs secret stores
--

commit 94a1423f249b596dc83ba53b78d4ac2631b4af67
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: wait for authentication to finish when changing keys

This commit adds flush_work(&ctrl->dhchap_auth_work) to
dhchap_secret_store() and dhchap_ctrl_secret_store() so sysfs key
updates wait for the queued authentication work to finish.

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 35f871e3e0c0a..45aeb858bb23a 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -865,6 +865,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
> =20
>  	return count;
>  }
> @@ -922,6 +923,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device=
 *dev,
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
> =20
>  	return count;
>  }

[Severity: Medium]
Can concurrent writes to dhchap_secret and dhchap_ctrl_secret still
mutate keys mid-authentication or cause flush_work() to return before
authentication runs?

kernfs only serializes writes per open file descriptor, and
ctrl->dhchap_auth_mutex is only held around the key pointer update and
briefly inside nvme_queue_auth_work().  Nothing serializes the full
nvme_auth_stop(), key update, queue_work(), and flush_work() sequence:

CPU0                              CPU1
dhchap_secret_store()
  update ctrl->host_key
  queue_work(..., &ctrl->dhchap_auth_work)
                                  dhchap_ctrl_secret_store()
                                    nvme_auth_stop(ctrl)
                                      cancel_work_sync(...)  <-- cancels
  flush_work(&ctrl->dhchap_auth_work)  <-- returns early

If CPU1 then fails nvme_auth_parse_key(), re-authentication never runs.
Even if both writers pass nvme_auth_stop() (or __nvme_complete_rq()
queues ctrl->dhchap_auth_work on NVME_SC_AUTH_REQUIRED), one store can
swap a key mid-authentication, failing auth and interrupting I/O.

Later commit "nvme: parse dhchap keys during option parsing" drops
nvme_auth_stop() from both handlers, removing the cancellation race, but
still allows concurrent key updates during active authentication.

Serializing key replacement, queue_work(), and flush_work() with a
dedicated mutex (distinct from ctrl->dhchap_auth_mutex to avoid
deadlocking with nvme_queue_auth_work()) would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D5

