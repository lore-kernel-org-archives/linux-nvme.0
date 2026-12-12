Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B707E606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 12:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DmMGOcsC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGRK1kjp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/5waymRgSFsPlUYIG6m+voxnDet/FA7K4qY5R4oJ6ak=; b=DmMGOcsCZg4hbH
	BRJRs8dcSA1bDdI188JY8GCVyV8P2kvT4zhZaPshgNRDefPhRIZAlagitV0iLmVRBZm4aneobVpmL
	Goyhgrxvuaie06EQjSZsk0Yo0oyYSd2VlgXcIHlDAO1cvWbzV8UDuti6J0bH7vs+4CHcY35D81uTI
	hRKG6o87pLQGACj+vYFoYZTyku+f4wEi3PFfXnEInwb4S4c17b7PurxPgNJefGW0HvVgU3+H2fQBC
	ucco4V9LOVI/t6/yl1tYz7xeC65G8GKca5JWTh+VTQx2UcLAOfXSN/vmUFM0shqsGa5cl0ic9tYfL
	9TYR5XLR5OAegJJVCKHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcM9x-0000000326d-0Hiy;
	Sat, 12 Dec 2026 12:25:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcM9w-0000000326Q-0MV9
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 12:25:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2292443620;
	Sat, 12 Dec 2026 12:25:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E77031F00936;
	Sat, 12 Dec 2026 12:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078303;
	bh=/5waymRgSFsPlUYIG6m+voxnDet/FA7K4qY5R4oJ6ak=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LGRK1kjpB0WKwmgpje0By8CgRkW4r04jN+WMZ8mIkiBxUUM50JVNGQyy5EHZgsFX5
	 bl/qFxfvpZUT+uh7JbHUt0rxIJeiEj5X72rqDx5SGQHwpWtYd56P3GZBtIQwslTZ0X
	 0XzJRT71OM9Tp3zL7YZJO4nC4K5sy8GQjNap7Cse5VtLykNBtjYaBky3aJdmPhsiVw
	 duV0jwhIY7aRYMdjSefHwTEuDUKiBNDvzYQMprmaffw9u91w9ixSlPOrOAHCiKDAf4
	 ymW+yB5lH7nvlXzDkZkeuyoagmels/VEJQGY43q+XcIlrBLhmi7dMfYPJpDIgvI41I
	 ZovLgXLZymyVg==
Message-ID: <sashiko-outbox-265529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] nvmet-rdma: drop waiting commands on connect
 failure
To: =?utf-8?b?U2hpbidpY2hpcm8gS2F3YXNha2k=?= <shinichiro.kawasaki@wdc.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261212121201.1189846-4-shinichiro.kawasaki@wdc.com>
References: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
 <20261212121201.1189846-4-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 12:25:02 +0000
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
- [High] nvmet-rdma: premature DISCONNECTING state in
  nvmet_rdma_queue_connect_fail()
--

commit d1be445a1a7c53b184984422e43e21061a4c7b87
Author: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

nvmet-rdma: drop waiting commands on connect failure

This commit factors out dropping waiting commands from
__nvmet_rdma_queue_disconnect() into nvmet_rdma_drop_wait_cmds(), and
updates nvmet_rdma_queue_connect_fail() to drop those commands and move
the queue to NVMET_RDMA_Q_DISCONNECTING.

> diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
> index 9fd0ed43fc01e..b8a1c70edb28d 100644
> --- a/drivers/nvme/target/rdma.c
> +++ b/drivers/nvme/target/rdma.c

[ ... ]

> @@ -1774,8 +1783,20 @@ static void nvmet_rdma_queue_disconnect(struct nvm=
et_rdma_queue *queue)
>  static void nvmet_rdma_queue_connect_fail(struct rdma_cm_id *cm_id,
>  		struct nvmet_rdma_queue *queue)
>  {
> +	unsigned long flags;
> +
>  	WARN_ON_ONCE(queue->state !=3D NVMET_RDMA_Q_CONNECTING);
> =20
> +	/*
> +	 * Drop the commands kept on rsp_wait_list, and move the queue to
> +	 * DISCONNECTING so that no command of the failed connection is
> +	 * executed.
> +	 */
> +	spin_lock_irqsave(&queue->state_lock, flags);
> +	nvmet_rdma_drop_wait_cmds(queue);
> +	queue->state =3D NVMET_RDMA_Q_DISCONNECTING;
> +	spin_unlock_irqrestore(&queue->state_lock, flags);
> +
>  	mutex_lock(&nvmet_rdma_queue_mutex);
>  	if (!list_empty(&queue->queue_list))
>  		list_del_init(&queue->queue_list);

[Severity: High]
Can setting queue->state to NVMET_RDMA_Q_DISCONNECTING before taking
nvmet_rdma_queue_mutex race with nvmet_rdma_remove_one() and cause a
use-after-free of ib_device resources?

Commit 80095787f776 ("nvmet-rdma: queue the release work under the mutex")
relies on every queue that still holds device resources either being on
nvmet_rdma_queue_list in a non-disconnecting state or already having
release_work queued before nvmet_rdma_queue_mutex is dropped:

CPU0                                  CPU1
nvmet_rdma_queue_connect_fail()       nvmet_rdma_remove_one()
  queue->state =3D
    NVMET_RDMA_Q_DISCONNECTING
                                        mutex_lock(&nvmet_rdma_queue_mutex)
                                        list_del_init(&queue->queue_list)
                                        __nvmet_rdma_queue_disconnect(queue)
                                          /* skips queue_work() */
                                        mutex_unlock(&nvmet_rdma_queue_mute=
x)
                                        flush_workqueue(nvmet_wq)
                                        /* returns before queue teardown */
  mutex_lock(&nvmet_rdma_queue_mutex)
  mutex_unlock(&nvmet_rdma_queue_mutex)
  queue_work(nvmet_wq,
             &queue->release_work)    <-- use-after-free on ib_device

Because queue->state is already NVMET_RDMA_Q_DISCONNECTING when
nvmet_rdma_remove_one() calls __nvmet_rdma_queue_disconnect(), it skips
queuing release_work and flush_workqueue(nvmet_wq) returns early.

When release_work later runs, nvmet_rdma_destroy_queue_ib() calls
rdma_destroy_id() before freeing the QP, CQ pool entry, DMA mappings, and
dev->ref, so cma_remove_one() unblocks and IB core teardown can race with
the remaining cleanup.

Calling nvmet_rdma_queue_disconnect(queue) instead would unlink the queue,
drop rsp_wait_list, update queue->state, and queue release_work together
under nvmet_rdma_queue_mutex, closing both this regression and the existing
window after mutex_unlock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212121201.1189=
846-1-shinichiro.kawasaki@wdc.com?part=3D3

