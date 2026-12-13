Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6314E606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 04:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KhOoX2wL;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5Qjbz/R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M1Zcm77tLvsCuEOLKBHz7RTINRgRiN2pyZ6hXgWqruE=; b=KhOoX2wLcEpo5P
	5EIj6HJIoeFrwA1LW70GWbiG77dBVSbXCXQucvCUpG2NVQsWHRXPoRTz+3huu5vozXq2Lhp+yrx15
	VQkRJz8n4WOrJlMwuZPHGIFsJuZd1yweXbKLzsblMxb3VTINuvjeM4Kq2rLts4oTZoqAqut+iCsKm
	cvXOeKtFkxNmzk4oyL12O8hTtPq3vpiYsZGubZGbbTeX3oisFhDDhFOyKDM6KqNdCVINq86aAm6dH
	pvZYNygXpVALqLugrxh0FlY4UiBw1na6VFOQpHYAtttAA5FwrphY2glK0dLl84Co7vE1SQhgMCtMW
	yiKwjGLRlbW8HT+CpoVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcamy-00000003wIr-3C6N;
	Sun, 13 Dec 2026 04:02:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcamx-00000003wIl-29xE
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 04:02:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E46C4413AA;
	Sun, 13 Dec 2026 04:02:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B550F1F01562;
	Sun, 13 Dec 2026 04:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797134538;
	bh=M1Zcm77tLvsCuEOLKBHz7RTINRgRiN2pyZ6hXgWqruE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N5Qjbz/RjlQuiAyTtV5lpPnBZwHel9VIkzHLCZKswP3eFVrPr59WsGPQ2jr1FW1Qz
	 Qvy6kWNliXyCgww72dsRQZ57tpNMqrOD+rKTx6QO3QvcXdqZcodIL3+cmuD8dbEh0B
	 GYpuelbcBmy4dz+9RxGkTp8CrNInXsQnHNQ6wRDgBqvL6QsVzuEZhxfiSG10BE7Dwx
	 6PGT4E2A1xaZrLfQKmxrBXttjnpoBH932ngY2s+iBcvvWbqTWBZbNsXSKW/UjGpsvu
	 K0GKWEoNP1Q8E0B+e7WFSKysbEHA5bgikVUBFP81qOBN/ZWNoB4+5gaINmwkyo9iGl
	 LqWtrhVAcH+Jg==
Message-ID: <sashiko-outbox-266259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] block: don't hold the RCU read lock across ->poll in
 iocb_bio_iopoll()
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr>
References: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 04:02:18 +0000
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
- [Medium] block: bio_poll() fallback TOCTOU can enter blk_mq_poll()
  under RCU
- [Low] block: blk_flush_plug() called under rcu_read_lock() in
  iocb_bio_iopoll()
--

commit a00ba86379dff52e023e7fbc1c28244a7d79bfc3
Author: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

block: don't hold the RCU read lock across ->poll in iocb_bio_iopoll()

This commit resolves the block device, request queue, and poll cookie
under rcu_read_lock() in iocb_bio_iopoll(), takes a queue usage
reference, and drops the RCU read lock before calling blk_mq_poll() so
blk-mq ->poll handlers can sleep.

> diff --git a/block/blk-core.c b/block/blk-core.c
> index 8836c7028568b..02c0afa5be00b 100644
> --- a/block/blk-core.c
> +++ b/block/blk-core.c

[ ... ]

> @@ -1052,15 +1055,42 @@ int iocb_bio_iopoll(struct kiocb *kiocb, struct i=
o_comp_batch *iob,
>  	 * For cases 2) and 3) above the RCU grace period ensures that bi_bdev
>  	 * is still allocated. Because partitions hold a reference to the whole
>  	 * device bdev and thus disk, the disk is also still valid.  Grabbing
> -	 * a reference to the queue in bio_poll() ensures the hctxs and requests
> -	 * are still valid as well.
> +	 * a reference to the queue ensures the hctxs and requests are still
> +	 * valid as well.
>  	 */
>  	rcu_read_lock();
>  	bio =3D READ_ONCE(kiocb->private);
> -	if (bio)
> +	if (!bio)
> +		goto out_unlock;
> +
> +	bdev =3D READ_ONCE(bio->bi_bdev);
> +	cookie =3D READ_ONCE(bio->bi_cookie);
> +	if (!bdev || cookie =3D=3D BLK_QC_T_NONE)
> +		goto out_unlock;
> +
> +	q =3D bdev_get_queue(bdev);
> +	if (!queue_is_mq(q)) {
> +		/* ->poll_bio is passed @bio, which only RCU keeps alive */
>  		ret =3D bio_poll(bio, iob, flags);
> +		goto out_unlock;
> +	}

[Severity: Medium]
Can this fallback to bio_poll() still enter blk_mq_poll() with
rcu_read_lock() held?

Because bio slabs use SLAB_TYPESAFE_BY_RCU and are shared across
bio-based and blk-mq devices, @bio can be recycled between the
READ_ONCE(bio->bi_bdev) here and the second one inside bio_poll():

CPU0                                CPU1
iocb_bio_iopoll()
  rcu_read_lock()
  bdev =3D READ_ONCE(bio->bi_bdev)
    (bio-based device, !queue_is_mq)
                                    bio completes and is freed
                                    bio reallocated for nvme-tcp
  bio_poll(bio, ...)
    bdev =3D READ_ONCE(bio->bi_bdev)
    queue_is_mq(q) =3D=3D true
    blk_mq_poll() -> nvme_tcp_poll()
      lock_sock()                   <-- sleeps under rcu_read_lock()

On a system with both a bio-based device and nvme-tcp, this hits the
same sleeping-in-invalid-context (or scheduling-while-atomic on
CONFIG_PREEMPT_RCU=3Dn) bug this patch fixes.

Dispatching ->poll_bio directly on the already-resolved queue @q after
taking q_usage_counter avoids re-reading bio->bi_bdev and prevents
entering blk_mq_poll() under RCU.

> +
> +	blk_flush_plug(current->plug, false);
> +	if (!percpu_ref_tryget(&q->q_usage_counter))
> +		goto out_unlock;
> +
> +	/*
> +	 * The queue reference keeps the hctxs and the requests alive, and
> +	 * nothing below dereferences @bio or @bdev, so ->poll may sleep.
> +	 */
>  	rcu_read_unlock();

[Severity: Low]
Is it safe to call blk_flush_plug() while holding rcu_read_lock() and
before pinning @q with q_usage_counter?

If current->plug is non-NULL, blk_flush_plug() ->
blk_mq_flush_plug_list() -> blk_mq_run_dispatch_ops() calls
might_sleep_if(true) and runs blocking ->queue_rq() callbacks for
BLK_MQ_F_BLOCKING queues such as nvme-tcp.

Besides sleeping under rcu_read_lock(), a schedule() here on
CONFIG_PREEMPT_RCU=3Dn ends the RCU grace period before
percpu_ref_tryget(&q->q_usage_counter) pins @q, allowing
blk_free_queue_rcu() to free @q (use-after-free).

Current in-tree io_uring callers flush their plug before polling, so
this is latent today, but moving blk_flush_plug() before
rcu_read_lock() avoids both hazards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213034847.7238=
72-1-yhlee@isslab.korea.ac.kr?part=3D1

