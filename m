Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED2C606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 11:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ttaeUklq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWfOG8im
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y0rwOErRjsvLiGhqwvxFLCivisbuQf6TCc63ngMlvoo=; b=ttaeUklq78a60K
	GfAltez9idq6aaGtjwe9drZPJaJmRM7W4v+HZnWgPXVxJ6AzDPgsgngstvpM/oeF2B5lu/xvfOuQ0
	E/jRWjMth3+dRXDhxCYyp+GP6nRfpsx+a5rwrZ0IVhxvPSAGHn8mNDB0ByBOBJ29ox1Z5kVc0d61X
	XyT+/QwVEjoHvK/Kp/+FW79vaFFU/OeS/ndOvfxVModWyJdsh6dpZmJG9xHeHdREbEKWxpuv3/c8r
	3aIMOjsONZRturzleF6G8Vy1XZNcbjoYW6EeZah+Yreaa6Fssld7ZJkkD0+TFxkeEziJDRuJ30T6q
	s8RKTHQRVob9FIV6NjMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchUe-00000004fYw-22ri;
	Sun, 13 Dec 2026 11:11:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchUc-00000004fYo-2lh9
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 11:11:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 04DFF410CB;
	Sun, 13 Dec 2026 11:11:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2D51F00936;
	Sun, 13 Dec 2026 11:11:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797160308;
	bh=Y0rwOErRjsvLiGhqwvxFLCivisbuQf6TCc63ngMlvoo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oWfOG8imhnJUwQBf2+G01srHDBSwbQ3c1BXMz61oFJw1/uFFUHeB0QQ/ETUIXNhM+
	 pOgLw5oulJMJRS89tO5gPwMuiJDQlxn+D2j1wfeKd7WDiIBaZbSABBE0JBlDdqH5UP
	 QZax/XLAa5qbNQZrP2JApL9DykW0txPZ+utkaiDN5o3qdXYBHxwd54va8Rg/PAw6Yy
	 eY6HIEHwBI1edKQtchFWmumpXfQRSidVL/Ubq7kq0tgjMSCirX28Vj0qHxDy1YYjUg
	 FRBEkpQfKSNgD0qb8P8UhSge9urfyl6RX1f7o1o/UHWoTSFZuco2+7ykQ/jV20d9gm
	 J1/4yha64QxbA==
Message-ID: <sashiko-outbox-266667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] nvmet-rdma: repost SRQ receive buffers of
 dropped commands
To: =?utf-8?b?U2hpbidpY2hpcm8gS2F3YXNha2k=?= <shinichiro.kawasaki@wdc.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261213105846.1389508-3-shinichiro.kawasaki@wdc.com>
References: <20261213105846.1389508-1-shinichiro.kawasaki@wdc.com>
 <20261213105846.1389508-3-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:11:48 +0000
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
- [Medium] nvmet-rdma: IRQ-disabled SRQ posting and pr_err() under
  state_lock
--

commit 0f44458775f9d2ea28f09760f25c9c928fe7fdd5
Author: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

nvmet-rdma: repost SRQ receive buffers of dropped commands

This patch adds nvmet_rdma_drop_rsp() to repost SRQ receive buffers
before releasing dropped responses, and uses it in
nvmet_rdma_recv_not_live() and __nvmet_rdma_queue_disconnect().

> diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
> index e7dd5903bdfd8..4fcbe50a224df 100644
> --- a/drivers/nvme/target/rdma.c
> +++ b/drivers/nvme/target/rdma.c
> @@ -510,6 +510,18 @@ static int nvmet_rdma_post_recv(struct nvmet_rdma_de=
vice *ndev,
>  	return ret;
>  }
> =20
> +/*
> + * Release a response whose command capsule is not executed. The receive=
 buffer
> + * of a queue is freed with the queue, but the one of an SRQ is shared b=
y all
> + * queues of the device, so post it again.
> + */
> +static void nvmet_rdma_drop_rsp(struct nvmet_rdma_rsp *rsp)
> +{
> +	if (rsp->cmd->nsrq)
> +		nvmet_rdma_post_recv(rsp->queue->dev, rsp->cmd);
> +	nvmet_rdma_put_rsp(rsp);
> +}
> +
>  static void nvmet_rdma_process_wr_wait_list(struct nvmet_rdma_queue *que=
ue)
>  {
>  	unsigned long flags;
> @@ -1026,7 +1038,7 @@ static bool nvmet_rdma_recv_not_live(struct nvmet_r=
dma_queue *queue,
>  	else if (queue->state =3D=3D NVMET_RDMA_Q_CONNECTING)
>  		list_add_tail(&rsp->wait_list, &queue->rsp_wait_list);
>  	else
> -		nvmet_rdma_put_rsp(rsp);
> +		nvmet_rdma_drop_rsp(rsp);
>  	spin_unlock_irqrestore(&queue->state_lock, flags);
>  	return ret;
>  }
> @@ -1713,7 +1725,7 @@ static void __nvmet_rdma_queue_disconnect(struct nv=
met_rdma_queue *queue)
>  					       struct nvmet_rdma_rsp,
>  					       wait_list);
>  			list_del(&rsp->wait_list);
> -			nvmet_rdma_put_rsp(rsp);
> +			nvmet_rdma_drop_rsp(rsp);
>  		}
>  		fallthrough;
>  	case NVMET_RDMA_Q_LIVE:

[Severity: Medium]
Can nvmet_rdma_drop_rsp() be called outside queue->state_lock in both
nvmet_rdma_recv_not_live() and __nvmet_rdma_queue_disconnect()?

Both callers invoke nvmet_rdma_drop_rsp() with IRQs disabled under
queue->state_lock.  For SRQ commands, nvmet_rdma_post_recv() runs a DMA
sync, takes the shared SRQ spinlock in ib_post_srq_recv() with a doorbell
write per WR, and logs an unratelimited pr_err() on failure.

In __nvmet_rdma_queue_disconnect(), queue->rsp_wait_list can hold up to
srq_size entries (default 1024) because nvmet_rdma_get_rsp() falls back
to discrete allocations once rsp_tags is exhausted.

During device removal when the HCA is in an error state, each iteration
fails ib_post_srq_recv() and prints to the console with IRQs disabled,
extending interrupt latency and contending with live queues on the shared
SRQ lock.

__nvmet_rdma_queue_disconnect() could splice queue->rsp_wait_list onto a
local list and drain it after spin_unlock_irqrestore() before queueing
release_work, and nvmet_rdma_recv_not_live() could drop the response after
releasing queue->state_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213105846.1389=
508-1-shinichiro.kawasaki@wdc.com?part=3D2

