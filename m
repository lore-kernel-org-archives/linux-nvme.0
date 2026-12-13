Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450BE606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 01:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GnBsfu04;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kb9ouWis
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NbEY5isJ793K5ivregVRi2jhfll9hYxZEH1XFUBJlI0=; b=GnBsfu04ZOU+6W
	ruy7fYhdwcDplcvyI/Yqu6fvg+bExrYbgfHcw3aWOGk78xnXHtGYP83zG2lK9rULVr/tYB+Zpgz01
	taxjhPYdsrvsl/vp3RPgARpcjqn/S73u4DjoP6oxv3y+cw7rBPzQjYjRpAi7lM5hwdgGvnXuMLd6q
	2AUa1fxV8d7HdQHu9uT+DHDmQgJ6k6iCCTUY3/UN1pFx52b83YqDZxFes4Auq5wJlp9bzKVfZ249X
	aC8qDsCRbpyE/YjLZH05vVoNwvy8IEmn9vdhZlZ2pxlpr7pG8dpnWc6I77rBLDLWKc6v9XSLR96Sw
	00p95i7W2tJqnDF4oCuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYc9-00000003rrH-2kFG;
	Sun, 13 Dec 2026 01:43:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYc8-00000003rrA-0w0U
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 01:43:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 34E7F437F3;
	Sun, 13 Dec 2026 01:42:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 032611F00936;
	Sun, 13 Dec 2026 01:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797126179;
	bh=NbEY5isJ793K5ivregVRi2jhfll9hYxZEH1XFUBJlI0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kb9ouWisnwoqrgqJxyeXepszBsU56QGUR4oPgy9Qb5HV/2fcMfpECiUxhSFkxikmh
	 EWIpvULXRUwtHfh0+QYKpc4NxvcfWknYI05mmVnKeBFscVRDsVGzk/IOBy9XBlh04E
	 2VQ4AxSj7u8VWykZi0PpMtHKfeYDT0KAuiosm4+qsBqik0/ciIPGHeQaXBfK7nTcJx
	 5SgEBvtOR3gdOsAF8YP4qeGr44oy6RMA0lJSXIw52OGrpiG6urL2D85KH7+dgTt0TQ
	 48iVvPnYq44Q0aUycxtFloUpnmao8tRx1W9F0cP7+MJIIfsbOU42UWB+msT3aN5ta1
	 aLfNGg6qYmC7g==
Message-ID: <sashiko-outbox-266181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] nvmet-auth: fail the transaction when the hash was
 changed
To: "Lee Seong Hyeon" <ihopenre@gmail.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261213013009.244493-3-ihopenre@gmail.com>
References: <20261213013009.244493-1-ihopenre@gmail.com>
 <20261213013009.244493-3-ihopenre@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 01:42:58 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] nvmet-auth: unsynchronized ctrl->shash_id allows
  cross-queue TOCTOU OOB
- [Medium] nvmet-auth: commit message cites nonexistent ctrl->auth_lock
--

commit 7e871aeddb52a99a8588009920357f3495498ea7
Author: Lee Seong Hyeon <ihopenre@gmail.com>

nvmet-auth: fail the transaction when the hash was changed

This commit records the hash ID used to generate a queue's challenge in
sq->dhchap_hash_id and fails the authentication transaction if
ctrl->shash_id has changed by the time the reply or Success1 request is
handled.  It also transitions the queue to the Failure1 step when building
Success1 fails.

> The check relies on
> ctrl->auth_lock to keep ctrl->shash_id stable while a command is
> processed.

[Severity: Medium]
Is this locking claim accurate?  struct nvmet_ctrl has no auth_lock field;
auth_lock is a per-queue mutex on struct nvmet_sq, so holding it does not
prevent another queue from modifying ctrl->shash_id.

> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target=
/fabrics-cmd-auth.c
> index 8b60065cbc2d9..719c83c1a8e06 100644
> --- a/drivers/nvme/target/fabrics-cmd-auth.c
> +++ b/drivers/nvme/target/fabrics-cmd-auth.c
> @@ -43,6 +43,15 @@ void nvmet_auth_sq_init(struct nvmet_sq *sq)
>  	sq->dhchap_step =3D NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
>  }
> =20
> +/*
> + * Tell whether the controller still uses the hash that the challenge of=
 the
> + * transaction on this queue was generated for.
> + */
> +static bool nvmet_auth_hash_unchanged(struct nvmet_req *req)
> +{
> +	return req->sq->dhchap_hash_id =3D=3D req->sq->ctrl->shash_id;
> +}

[Severity: Critical]
Can concurrent authentication on two queues still bypass
nvmet_auth_hash_unchanged() and trigger slab-out-of-bounds reads and writes?

Because auth_lock is per-queue while ctrl->shash_id is shared across the
controller, another queue running nvmet_auth_negotiate() can overwrite
ctrl->shash_id after the check passes.  An unauthenticated remote host can
open both queues and race them:

CPU0 (queue 0)                    CPU1 (queue 1)
nvmet_execute_auth_send()
  mutex_lock(&sq0->auth_lock)
  nvmet_auth_hash_unchanged()
  nvmet_auth_reply()
    nvmet_auth_host_hash()
      shash_len check (32)
      challenge =3D kmalloc(32)
                                  nvmet_execute_auth_send()
                                    mutex_lock(&sq1->auth_lock)
                                    nvmet_auth_negotiate()
                                      ctrl->shash_id =3D SHA-512
      nvme_auth_augmented_challenge(ctrl->shash_id, ..., challenge, 32)
        <-- 32-byte slab-OOB write

nvme_auth_augmented_challenge() writes the full digest size of
ctrl->shash_id (64 bytes) into the 32-byte challenge buffer without checking
hlen, causing a 32-byte heap buffer overflow.  Even without DH, switching
ctrl->shash_id after nvmet_auth_hash_unchanged() lets nvmet_auth_host_hash()
read 64 bytes from a 32-byte dhchap_c1 or write 64 bytes into a 32-byte
response buffer.

Two other windows remain: nvmet_auth_challenge() reads ctrl->shash_id when
sizing dhchap_c1 and again when saving sq->dhchap_hash_id, and
nvmet_auth_success1() computes data->hl from ctrl->shash_id while buffer d
is sized from sq->dhchap_hash_id and nvmet_auth_ctrl_hash() re-reads
ctrl->shash_id.

Either serialize ctrl->shash_id under a controller-wide lock and snapshot it
once per operation, or store the negotiated hash per queue in
sq->dhchap_hash_id without mutating ctrl->shash_id across queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213013009.2444=
93-3-ihopenre@gmail.com?part=3D1

