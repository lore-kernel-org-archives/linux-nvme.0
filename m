Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0C5606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 12:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fJbuGGEZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqAL7+6P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tTx8nacYy7xxZ3br+x8SYxb3gFIVJTRWyE72f22jl1M=; b=fJbuGGEZoAyS3s
	yEL9hLXtJtMyBxTK1YR8Z9sK6xH3/hSODjHlLvALubk6k3EVebaasTYg0D6B+JMVLHcaviJFSjazz
	l2Db6ZbaWuMKDPaTKIz9HK3da3sd2mR13ut0QwBofWV93faMRZkk+88M6tQ6hnqIgukXB6dDpPqiu
	b+k+PuBhtFmqFviHc37+wNwHoYGQXWSEcv81kHKr7f4HCxg9i7itVEbrpi/W93aNIOy0/n7eUzy81
	UgBtHYtXA0xe5780E5Zvvz1pcr8q9P3fpx8r4Q1jg7VgronPgasdlGr8ctkf2GafRC5GdLEnB6dtD
	Ao3zs4zf2e4/dFSBStuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMFQ-000000032iI-3Nlw;
	Sat, 12 Dec 2026 12:30:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMFP-000000032i0-03h2
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 12:30:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5E755605CF;
	Sat, 12 Dec 2026 12:30:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022E11F00936;
	Sat, 12 Dec 2026 12:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078642;
	bh=tTx8nacYy7xxZ3br+x8SYxb3gFIVJTRWyE72f22jl1M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YqAL7+6PEJ0+HU/R9Am4SKXqwCbOdrgIKZP83Iztwo9luEPKRKUkgzLEeQNUkrQHw
	 7aRatqUzQOpBP9zFMJpooQBmg6snwOCblWWWcpQqn+zI7JuYATIc6TGjr4vd50rVkM
	 yOOfjr3rhQJKtdVrkTanS0wT3LpxkzHPyCDeAzw+uIABwQrh8SQsHUt2XNewLpRva5
	 /abcwUIDN13e6BVsehujoi8L/aWtjRAEVxJtI6xG/gWjDffz5nLohTaFGyRQwYIhrW
	 /biYQQfQ8ayKVi6OpL9vXxTxJTXGwu6mJUDYP8ddZzByIv3gd2amQ3MyKMZ/Liu6gU
	 a3QfDjbZnjs0A==
Message-ID: <sashiko-outbox-265535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] nvmet-rdma: handle commands of established queue
 outside the CM handler
To: =?utf-8?b?U2hpbidpY2hpcm8gS2F3YXNha2k=?= <shinichiro.kawasaki@wdc.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261212121201.1189846-5-shinichiro.kawasaki@wdc.com>
References: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
 <20261212121201.1189846-5-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 12:30:41 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvmet-rdma: connect-fail state and release_work race with
  remove_one()
--

commit 7c9ab44d74b3430c035fb3ef29431e32f1b6e0d4
Author: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

nvmet-rdma: handle commands of established queue outside the CM handler

This commit defers moving an RDMA queue to NVMET_RDMA_Q_LIVE and executing
commands on rsp_wait_list to a work item on nvmet_wq, avoiding lock inversi=
on
between rdma_cm's handler_mutex and nvmet_config_sem.

Link: https://lore.kernel.org/linux-rdma/av-vJXx2CZppcnAW@shinmob/

> diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
> index b8a1c70edb28d..bcd442274a294 100644
> --- a/drivers/nvme/target/rdma.c
> +++ b/drivers/nvme/target/rdma.c

[ ... ]

> @@ -1788,9 +1819,10 @@ static void nvmet_rdma_queue_connect_fail(struct r=
dma_cm_id *cm_id,
>  	WARN_ON_ONCE(queue->state !=3D NVMET_RDMA_Q_CONNECTING);
> =20
>  	/*
> -	 * Drop the commands kept on rsp_wait_list, and move the queue to
> -	 * DISCONNECTING so that no command of the failed connection is
> -	 * executed.
> +	 * The ESTABLISHED event may have queued establish_work, which leaves
> +	 * the queue CONNECTING with commands on rsp_wait_list. Drop them, and
> +	 * move the queue to DISCONNECTING so that neither the work nor
> +	 * nvmet_rdma_recv_done() executes commands of the failed connection.
>  	 */
>  	spin_lock_irqsave(&queue->state_lock, flags);
>  	nvmet_rdma_drop_wait_cmds(queue);

[Severity: Medium]
Can nvmet_rdma_queue_connect_fail() race with nvmet_rdma_remove_one() and
leave queue->release_work running after ib_device removal?

nvmet_rdma_queue_connect_fail() sets queue->state to
NVMET_RDMA_Q_DISCONNECTING before taking nvmet_rdma_queue_mutex, and queues
release_work after releasing the mutex.  If nvmet_rdma_remove_one() runs in
between, __nvmet_rdma_queue_disconnect() sees NVMET_RDMA_Q_DISCONNECTING and
skips queueing release_work:

CPU0                                CPU1
nvmet_rdma_queue_connect_fail()
  queue->state =3D
    NVMET_RDMA_Q_DISCONNECTING
                                    nvmet_rdma_remove_one()
                                      mutex_lock(&nvmet_rdma_queue_mutex)
                                      list_del_init(&queue->queue_list)
                                      __nvmet_rdma_queue_disconnect(queue)
                                        /* already DISCONNECTING; skips
                                         * queueing release_work */
                                      mutex_unlock(&nvmet_rdma_queue_mutex)
                                      flush_workqueue(nvmet_wq)
                                    /* IB core continues device removal */
  mutex_lock(&nvmet_rdma_queue_mutex)
  mutex_unlock(&nvmet_rdma_queue_mutex)
  queue_work(nvmet_wq,
    &queue->release_work)           <-- runs after remove_one() returns

Even if nvmet_rdma_queue_connect_fail() acquires nvmet_rdma_queue_mutex
first, it unlocks the mutex before calling queue_work(), so
nvmet_rdma_remove_one() can still miss the unlinked queue and finish
flush_workqueue(nvmet_wq) early.

When release_work later runs, nvmet_rdma_destroy_queue_ib() destroys
queue->cm_id before ib_destroy_qp(), ib_cq_pool_put(), DMA unmaps, and the
dev->ref put.  That lets cma_remove_one() and ib_unregister_device() proceed
while IB objects are still being torn down, causing a use-after-free of
struct ib_device.

Performing the state transition, queue_list removal, and release_work
queueing together under nvmet_rdma_queue_mutex, as in
nvmet_rdma_queue_disconnect(), would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212121201.1189=
846-1-shinichiro.kawasaki@wdc.com?part=3D4

