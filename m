Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA92606A32D
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 05:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vfm0SpBw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7YNh2ha
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qSpe3bgDMoT1FNrpWcqvPRahnfzjxu72zC/aAa2aBMo=; b=vfm0SpBwumod3T
	tovSYScP0TRiyA9/2eSstsx/mIXaef8tFzDmbW9FAysvM+3/vSnj67GzIL+An9AlobHcfBDpbqnP8
	M09XkakP620faAMadQFdNDHq2a2x/8+poKBA6PEnRJ89dyJypuBJG9I9UXqt+sPBU6kQVDWI/LkaI
	eLCTffl7o9xZOA+TY4OWKXXNhrIAI2M36K/aSQUs5PwwJAVLckxz3NrZ8uMTpPPIcmIIGIbS9nO2c
	dgFusNqDfuz1fJ4zQgNfPibQSgJq7SyyXsBAhnVwEod2OgNKAz/LNK4rmIBF0z/3lDGqMZjuD5zrv
	MQMBtKmirDzdsupdbBGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen3F-000000046I5-0mjA;
	Sat, 19 Dec 2026 05:32:13 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen3C-000000046HP-2J35
	for linux-nvme@lists.infradead.org;
	Sat, 19 Dec 2026 05:32:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A309E601D8;
	Sat, 19 Dec 2026 05:32:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47C581F000D9;
	Sat, 19 Dec 2026 05:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797658329;
	bh=qSpe3bgDMoT1FNrpWcqvPRahnfzjxu72zC/aAa2aBMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q7YNh2hasP0zUjicKw3/pJM4UTZJw8CSq/y0zwTQ21a+j4cWz1eta5JI/eXRz9io8
	 3UAg2H3+KFv3L+JxgyuKGI6OCyUjES0QZJCNHAVnWdDoBCi3qSQg1moyh3/pLpTNvE
	 ByxHvn2T19vHsl46+Lx3NerOaphLf+wMR/mihVnx8Ja0cXmaZu+h9/b1dSNQHeP612
	 3d+Ni9Je8yOABmUHlS30QN6RPJS4xtoWXPFhwBeKpT/6iTEGhFdARCPnHpVVu+2fLq
	 lKAjDAF/gyJo2+zppg36144OI2KrOrPSd8EkYUlQS89mEV5e6kO2/kw+RAHq9EuQ95
	 vmjjYre+aDu8Q==
Message-ID: <sashiko-outbox-279044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvmet: tie I/O queues to the admin queue's
 authentication
To: "Sihyeon Park" <me@7xz.dev>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261219-nvmet-io-connect-fix-v2-1-bb5736bd1105@7xz.dev>
References: <20261219-nvmet-io-connect-fix-v2-1-bb5736bd1105@7xz.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 05:32:08 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] nvmet: UAF and heap overflow on shared ctrl auth state
  across queues
- [Medium] nvmet: nvmet_alloc_ctrl() publishes controller before
  nvmet_setup_auth()
--

commit bdba7780c26e3535d4c7b82f27526d50fcafa78e
Author: Sihyeon Park <me@7xz.dev>

nvmet: tie I/O queues to the admin queue's authentication

This commit records the admin queue's TLS PSK on the controller, rejects
I/O queue Connects whose TLS PSK does not match it, and re-enables
DH-HMAC-CHAP authentication on non-TLS I/O queues.

[ ... ]

> diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> index e31d65228c119..94c3991ea89b0 100644
> --- a/drivers/nvme/target/core.c
> +++ b/drivers/nvme/target/core.c
> @@ -1681,6 +1681,8 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_al=
loc_ctrl_args *args)
>  	memcpy(ctrl->hostnqn, args->hostnqn, NVMF_NQN_SIZE);
>  	if (args->hostid)
>  		uuid_copy(&ctrl->hostid, args->hostid);
> +	/* Set before the controller can be found by I/O queue Connect */
> +	ctrl->admin_tls_keyid =3D nvmet_queue_tls_keyid(args->sq);
> =20
>  	kref_init(&ctrl->ref);
>  	ctrl->subsys =3D subsys;

[Severity: Medium]
Can an I/O queue Connect still observe ctrl->host_key as NULL before
nvmet_setup_auth() finishes?

nvmet_alloc_ctrl() adds ctrl to subsys->ctrls and drops subsys->lock
before calling nvmet_setup_auth().  With non-TLS I/O queues now checking
ctrl->host_key via nvmet_connect_result() -> nvmet_has_auth(), a
concurrent I/O Connect can race with authentication setup:

CPU0 (Admin Connect)              CPU1 (I/O Connect)
nvmet_alloc_ctrl()
  list_add_tail(&ctrl->subsys_entry, ...)
  mutex_unlock(&subsys->lock)
                                  nvmet_execute_io_connect()
                                    nvmet_ctrl_find_get()
                                    nvmet_connect_result()
                                      nvmet_has_auth()
                                        ctrl->host_key =3D=3D NULL  <-- race
  nvmet_setup_auth()
    ctrl->host_key =3D host_key

In that window, the I/O Connect completion omits NVME_CONNECT_AUTHREQ_ATR,
so subsequent I/O commands on that queue fail with NVME_SC_AUTH_REQUIRED
once ctrl->host_key is set.  If nvmet_setup_auth() fails after CPU1 takes
a reference, nvmet_ctrl_put() does not free ctrl and leaves a
half-initialized controller with ctrl->sqs[0] =3D=3D NULL on subsys->ctrls.

Moving nvmet_setup_auth() before taking nvmet_config_sem and subsys->lock
(and calling nvmet_destroy_auth() on the later error paths) would ensure
ctrl is published only after authentication state is initialized.

> diff --git a/drivers/nvme/target/fabrics-cmd.c b/drivers/nvme/target/fabr=
ics-cmd.c
> index 35d8c2abfcaf0..43c13b36bc2ad 100644
> --- a/drivers/nvme/target/fabrics-cmd.c
> +++ b/drivers/nvme/target/fabrics-cmd.c
> @@ -253,10 +253,6 @@ static u32 nvmet_connect_result(struct nvmet_ctrl *c=
trl, struct nvmet_sq *sq)
>  	bool needs_auth =3D nvmet_has_auth(ctrl, sq);
>  	key_serial_t keyid =3D nvmet_queue_tls_keyid(sq);
> =20
> -	/* Do not authenticate I/O queues */
> -	if (sq->qid)
> -		needs_auth =3D false;
> -
>  	if (keyid)
>  		pr_debug("%s: ctrl %d qid %d should %sauthenticate, tls psk %08x\n",
>  			 __func__, ctrl->cntlid, sq->qid,

[Severity: Critical]
Does re-enabling DH-HMAC-CHAP on I/O queues expose shared authentication
fields on struct nvmet_ctrl to use-after-free and heap buffer overflow?

nvmet_execute_auth_send() and nvmet_execute_auth_receive() only hold the
per-queue req->sq->auth_lock, leaving ctrl->host_key, ctrl->ctrl_key,
ctrl->dh_tfm, ctrl->dh_key, ctrl->shash_id, and ctrl->dh_gid unprotected
across queues.  When qid 0 handles a NEGOTIATE message concurrently with
an I/O queue authenticating:

CPU0 (qid 0 NEGOTIATE)            CPU1 (qid N REPLY)
nvmet_execute_auth_send()         nvmet_execute_auth_send()
  mutex_lock(&sqs[0]->auth_lock)    mutex_lock(&sqs[N]->auth_lock)
  nvmet_setup_auth(ctrl, sq, true)
    nvme_auth_free_key(ctrl->host_key)
                                    nvmet_auth_reply()
                                      nvmet_auth_host_hash()
                                        nvme_auth_transform_key(
                                          ctrl->host_key, ...)
                                          <-- use-after-free

The same race applies to ctrl->ctrl_key and, via nvmet_setup_dhgroup(),
ctrl->dh_tfm and ctrl->dh_key.

Concurrent nvmet_auth_negotiate() calls on two queues also overwrite
ctrl->shash_id without controller-level locking.  Because
nvmet_auth_host_hash() and nvmet_auth_ctrl_hash() read ctrl->shash_id
once in nvme_auth_hmac_init() and again in the shash_len !=3D
nvme_auth_hmac_hash_len(ctrl->shash_id) check, a concurrent switch from
SHA-512 to SHA-256 lets nvme_auth_hmac_final() write 64 bytes into a
32-byte kmalloc() response buffer.  A remote peer or a multi-queue host
running re-authentication can trigger both races across queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-nvmet-io-c=
onnect-fix-v2-1-bb5736bd1105@7xz.dev?part=3D1

