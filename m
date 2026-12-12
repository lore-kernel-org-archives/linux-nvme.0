Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76500606A31D
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 12:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lbJasJ0x;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bT0gozRi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S+7UYZwagrrljGrAiyNTwsM9EVs1+8aLCg0daAVUBIg=; b=lbJasJ0xejx1Qb
	iC/7cy3Hue2TZdZii23KVMORZpAyK0ELFZz6j7LgfL5Joh63d1ZQGjO34OjK66HDNZPU6EWJqYU3j
	pv/3vRO9lItz9k5hryZmDpzxX+/b0FtM209+7VdUSy6l8F+344GXPLIN5xc6NlYSKxHuJJS7Scail
	clUtWBClP4Z0FhrPChcWsuXGqVEMn2Fow+OGABQA1oh1kMAWyvakQWXXwcJ83FF33puHHKio4AgO+
	Cx3K2W8zENKkze7H7CNc2EpyBdioW+FnpUdxYTe4Bp4JWp+ToxHuuRtLqdDPeZoCpN+GHhk/AIE55
	E+elJidec+3gzb3oUzJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMCC-000000032QC-1LXY;
	Sat, 12 Dec 2026 12:27:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMCA-000000032Ps-25B4
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 12:27:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A462F609D3;
	Sat, 12 Dec 2026 12:27:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AF781F00936;
	Sat, 12 Dec 2026 12:27:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078441;
	bh=S+7UYZwagrrljGrAiyNTwsM9EVs1+8aLCg0daAVUBIg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bT0gozRi6CjFylL+MMJEXsJGKKMhteBSP9maByL63YzJZnUySWZgtF2OjLrS+zmwZ
	 kV8vv0rspJxcE+g//JfwjDPlcizR5JYGPkdlHi+9uaauiEn0A17NB8F6qI7LZTYKAC
	 P8lQrllThTAQRGL7pyor1XDO8n5Rvgk4SNzVh9jsx6OMxCCPtFFgPBCLMIMZakZuEp
	 3LVyR9/wI1oSC44G9Wq1IIcadWN44CEo5g9r3vQqcI85aFpurp8BbUeTD6E3kQpSbZ
	 Yjjq6xSRVQLaFKiJNEPjEQbkNSVPfuvkJRW37F+J2/iwBd1iBiTXD8/jno3CXA6QK+
	 YuI94yPqFl7Mw==
Message-ID: <sashiko-outbox-265531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] nvmet-rdma: execute waiting commands in two
 batches
To: =?utf-8?b?U2hpbidpY2hpcm8gS2F3YXNha2k=?= <shinichiro.kawasaki@wdc.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261212121201.1189846-6-shinichiro.kawasaki@wdc.com>
References: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
 <20261212121201.1189846-6-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 12:27:20 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nvmet-rdma: Batch 2 Connect races with LIVE
  nvmet_rdma_recv_done()
- [Medium] nvmet-rdma: establish work does not await async RDMA READ
  Connect completion
- [Medium] nvmet-rdma: missing release/acquire ordering and WRITE_ONCE()
  on queue->state
--

commit 497c83320e29b99868304daf630a656b1d63dee0
Author: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

nvmet-rdma: execute waiting commands in two batches

This commit changes nvmet_rdma_establish_queue_work() to drain
queue->rsp_wait_list in two batches, executing the first batch while the
queue is still in NVMET_RDMA_Q_CONNECTING and the second after moving it
to NVMET_RDMA_Q_LIVE.

> diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
> index bcd442274a294..4ede213ed4538 100644
> --- a/drivers/nvme/target/rdma.c
> +++ b/drivers/nvme/target/rdma.c
> @@ -1704,35 +1704,49 @@ static void nvmet_rdma_drop_wait_cmds(struct nvme=
t_rdma_queue *queue)
>  	}
>  }
> =20
> +static void nvmet_rdma_handle_wait_cmds(struct nvmet_rdma_queue *queue,
> +		struct list_head *cmds, enum nvmet_rdma_queue_state state)
> +{
> +	struct nvmet_rdma_rsp *cmd, *tmp;
> +
> +	list_for_each_entry_safe(cmd, tmp, cmds, wait_list) {
> +		list_del(&cmd->wait_list);
> +		if (READ_ONCE(queue->state) =3D=3D state)
> +			nvmet_rdma_handle_command(queue, cmd);
> +		else
> +			nvmet_rdma_drop_rsp(cmd);
> +	}
> +}
> +

[ ... ]

>  static void nvmet_rdma_establish_queue_work(struct work_struct *work)
>  {
>  	struct nvmet_rdma_queue *queue =3D
>  		container_of(work, struct nvmet_rdma_queue, establish_work);
>  	unsigned long flags;
> +	LIST_HEAD(cmds);
> =20
>  	spin_lock_irqsave(&queue->state_lock, flags);
> -	if (queue->state !=3D NVMET_RDMA_Q_CONNECTING)
> -		goto out_unlock;
> -	queue->state =3D NVMET_RDMA_Q_LIVE;
> -
> -	while (!list_empty(&queue->rsp_wait_list)) {
> -		struct nvmet_rdma_rsp *cmd;
> +	list_splice_init(&queue->rsp_wait_list, &cmds);
> +	spin_unlock_irqrestore(&queue->state_lock, flags);
> =20
> -		cmd =3D list_first_entry(&queue->rsp_wait_list,
> -					struct nvmet_rdma_rsp, wait_list);
> -		list_del(&cmd->wait_list);
> +	nvmet_rdma_handle_wait_cmds(queue, &cmds, NVMET_RDMA_Q_CONNECTING);

[Severity: Medium]
Does nvmet_rdma_handle_wait_cmds() actually wait for a non-inline Connect
command to complete before the queue transitions to NVMET_RDMA_Q_LIVE?

When Fabrics Connect uses a keyed SGL instead of inline data,
nvmet_rdma_execute_command() posts an asynchronous RDMA read via
rdma_rw_ctx_post() and returns without calling rsp->req.execute().
nvmet_install_queue() only runs later in nvmet_rdma_read_data_done().

Admin queues never allocate inline pages in nvmet_rdma_alloc_cmd(), so
Admin Connect always takes this path.  The queue moves to
NVMET_RDMA_Q_LIVE while queue->nvme_sq.ctrl is still NULL, so subsequent
commands still fail in nvmet_req_init() with NVME_SC_INVALID_OPCODE.

> =20
> -		spin_unlock_irqrestore(&queue->state_lock, flags);
> -		nvmet_rdma_handle_command(queue, cmd);
> -		spin_lock_irqsave(&queue->state_lock, flags);
> +	spin_lock_irqsave(&queue->state_lock, flags);
> +	if (queue->state =3D=3D NVMET_RDMA_Q_CONNECTING) {
> +		list_splice_init(&queue->rsp_wait_list, &cmds);
> +		queue->state =3D NVMET_RDMA_Q_LIVE;
>  	}

[Severity: Medium]
Is a plain store to queue->state sufficient to order queue->nvme_sq
initialization with lockless readers in nvmet_rdma_recv_done()?

After batch 1 runs Connect and initializes queue->nvme_sq.ctrl and
queue->nvme_sq.qid, this plain store publishes NVMET_RDMA_Q_LIVE without
release semantics, and nvmet_rdma_recv_done() checks queue->state
locklessly without acquire semantics.

On weakly ordered architectures, nvmet_rdma_recv_done() -> nvmet_req_init()
can observe NVMET_RDMA_Q_LIVE while reading stale queue->nvme_sq.ctrl
(NULL, failing with NVME_SC_INVALID_OPCODE) or stale queue->nvme_sq.qid
(0, misrouting an I/O command to nvmet_parse_admin_cmd()).

In addition, the new lockless READ_ONCE(queue->state) in
nvmet_rdma_handle_wait_cmds() has a data race with the plain stores in
nvmet_rdma_establish_queue_work(), __nvmet_rdma_queue_disconnect(), and
nvmet_rdma_queue_connect_fail().

Using smp_store_release() here paired with smp_load_acquire() in
nvmet_rdma_recv_done(), and WRITE_ONCE() on the disconnecting stores,
would fix both.

> -
> -out_unlock:
>  	spin_unlock_irqrestore(&queue->state_lock, flags);
> +
> +	nvmet_rdma_handle_wait_cmds(queue, &cmds, NVMET_RDMA_Q_LIVE);
>  }

[Severity: High]
Can a Connect command in this second batch race with
nvmet_rdma_recv_done() now that queue->state is already NVMET_RDMA_Q_LIVE?

The first critical section releases queue->state_lock while still
NVMET_RDMA_Q_CONNECTING even when queue->rsp_wait_list is empty.  This
introduces a regression window where a Connect capsule lands in the second
batch and runs on nvmet_wq concurrently with nvmet_rdma_recv_done().

nvmet_wq                           ib_comp_wq
nvmet_rdma_establish_queue_work()
  queue->state =3D NVMET_RDMA_Q_LIVE
  spin_unlock_irqrestore(...)
  nvmet_rdma_handle_wait_cmds()
    ...
    nvmet_install_queue()
      cmpxchg(&sq->ctrl, ...)
                                   nvmet_rdma_recv_done()
                                     nvmet_req_init()
                                       ctrl !=3D NULL, sq->qid =3D=3D 0
                                       nvmet_parse_admin_cmd()  <-- wrong
      nvmet_sq_setup()
        sq->qid =3D qid

If a remote peer sends nvme_admin_async_event on an I/O queue in this
window, nvmet_execute_async_event() holds a percpu_ref on the I/O sq.
During teardown, nvmet_sq_destroy() skips nvmet_async_events_failall()
because ctrl->sqs[0] !=3D sq, hanging in wait_for_completion(&sq->free_done=
).

Checking list_empty(&queue->rsp_wait_list) in the first critical section
closes the empty-list regression, though a Connect arriving during a
non-empty first batch would still run concurrently with live receives.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212121201.1189=
846-1-shinichiro.kawasaki@wdc.com?part=3D5

