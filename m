Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7469606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 14:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KogWnDZh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScB/wLo5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SbkpczCyJcjL+2tfPXXzGQ0kbTqnnazqLCDPAKCZkr4=; b=KogWnDZh40W/qQ
	vrEaKF3sg6SVYkXAkZ6phjMDphRMHqjPievHo+C2N/5so9ZltUSSt7DkGqFrs8s+gCv14EuBBU3bt
	YXMIdpfAtaJJfF14eJW/MP9PjqlbcNX+CdzooEuucCWhEMWgFhrijqBhfBd0hf3CcH8Z01hCulrd9
	kuZRGLXV/07Or61zeKDr7Du99tasE9MWO+40qh4w3U/C50m9Q1ZVH270akuRRsuarrwtqdP5ECsFQ
	Q8d/bXjNApcH80NR68jdfjwSMUup7kE6gt5arGPfhUhExp9/f/00Gjj71dRnn10Nr15u08XB9oGtk
	LN4XNlaiRBgCyVE1UzLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCrA-0000000H8Vg-0DWZ;
	Thu, 17 Dec 2026 14:53:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCr8-0000000H8VX-2yX3
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 14:53:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A93643902;
	Thu, 17 Dec 2026 14:53:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF25D1F00936;
	Thu, 17 Dec 2026 14:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519198;
	bh=SbkpczCyJcjL+2tfPXXzGQ0kbTqnnazqLCDPAKCZkr4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ScB/wLo50FCK697E3l8UHaymopJJJ6BU3mvUmQ6qB7rL2VpZIbhQUc7uWDDmEQb0B
	 eO702e9GLLrXXFofUjJ0ZoO1vnmRPget95dIOEo5ch8dq58lDOhbF48hIKlh5mZayq
	 obmJznYMqyPzLPQxfqHJtuIui+2MW7ioMes7lRvymglE/lmWQ50qMuh9k9JMzzWNlW
	 +/hb6kDLN3gf30rjkC/6qBZrG75RxWbGhsc87r33L+YNcQvuNZxBR5qN4EOAg2mgs6
	 5jw48lWUwd1x2qhfXcqD5C6s55WADTG7UQQUkto9Q2po5wbl7+yC3HC3Y8zp/vBsWL
	 YjRpdvt0XoQSA==
Message-ID: <sashiko-outbox-275517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-loop: set dma_alignment from the namespace backend
To: "Chung-Wei Lan" <zwwe1f@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261217143505.401025-1-zwwe1f@gmail.com>
References: <20261217143505.401025-1-zwwe1f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:53:17 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] nvmet: nvmet_file_dma_alignment() under-reports overlayfs and
  legacy fs align
- [Medium] nvme-loop: race between nvme_loop_get_dma_alignment() and
  controller reset
- [Low] nvme-loop: data race on nvmet_ns.dma_alignment without
  NVMET_NS_IO_LIVE check
- [Low] nvme-loop: nvme_loop_get_dma_alignment() ignores nvmet
  passthrough backends
--

commit 03db41ea432a712c0206b8a4f631e025e74941d5
Author: Chung-Wei Lan <zwwe1f@gmail.com>

nvme-loop: set dma_alignment from the namespace backend

This commit records each nvmet namespace backend's DMA alignment when
enabled and adds a get_dma_alignment() transport callback so nvme-loop
propagates that alignment to host namespace queue limits.

> diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-c=
md-file.c
> index 695963dd932ee..e0cc2c3878efd 100644
> --- a/drivers/nvme/target/io-cmd-file.c
> +++ b/drivers/nvme/target/io-cmd-file.c
> @@ -30,6 +30,26 @@ void nvmet_file_ns_disable(struct nvmet_ns *ns)
>  	}
>  }
> =20
> +/*
> + * Direct I/O hands the pages of a command to the file system, so the me=
mory
> + * alignment it needs for direct I/O applies to them.  For a file system=
 that
> + * doesn't report it, use the one of its block device, if it has one.
> + */
> +static unsigned int nvmet_file_dma_alignment(struct nvmet_ns *ns)
> +{
> +	struct block_device *sb_bdev =3D ns->file->f_mapping->host->i_sb->s_bde=
v;
> +	struct kstat st;
> +
> +	if (ns->buffered_io)
> +		return 0;
> +	if (!vfs_getattr(&ns->file->f_path, &st, STATX_DIOALIGN, 0) &&
> +	    (st.result_mask & STATX_DIOALIGN) && st.dio_mem_align)
> +		return min(st.dio_mem_align - 1, PAGE_SIZE - 1);
> +	if (sb_bdev)
> +		return bdev_dma_alignment(sb_bdev);
> +	return 0;
> +}

[Severity: Medium]
Can nvmet_file_dma_alignment() still under-report alignment for overlayfs
and legacy direct-I/O filesystems?

Overlayfs mounts with get_tree_nodev(), so i_sb->s_bdev is NULL even though
it forwards O_DIRECT bvecs to the backing file.  Over a filesystem without
STATX_DIOALIGN (such as ext2 or btrfs), this returns 0 and misaligned direct
I/O fails on the target as an I/O error on the host instead of EINVAL.

Legacy filesystems using __blockdev_direct_IO() (such as fat or udf) also
lack STATX_DIOALIGN and require bdev_logical_block_size() alignment rather
than bdev_dma_alignment().  On a backing device with dma_alignment 3 (such
as NVMe or null_blk), misaligned direct I/O again fails with an I/O error.

[ ... ]

> diff --git a/drivers/nvme/target/loop.c b/drivers/nvme/target/loop.c
> index 80b67608eb155..01800c21b99b5 100644
> --- a/drivers/nvme/target/loop.c
> +++ b/drivers/nvme/target/loop.c
> @@ -489,6 +489,30 @@ static void nvme_loop_reset_ctrl_work(struct work_st=
ruct *work)
>  	nvme_delete_ctrl(&ctrl->ctrl);
>  }
> =20
> +/*
> + * The pages of a request go to the backend of the namespace as they are=
, so
> + * the DMA alignment the backend needs applies to them.
> + */
> +static unsigned int nvme_loop_get_dma_alignment(struct nvme_ns *ns)
> +{
> +	struct nvmet_sq *sq =3D &to_loop_ctrl(ns->ctrl)->queues[0].nvme_sq;
> +	unsigned int dma_alignment =3D 0;
> +	struct nvmet_ns *tns;
> +
> +	/* the admin queue keeps the target controller around */
> +	if (!percpu_ref_tryget_live(&sq->ref))
> +		return 0;
> +	if (sq->ctrl) {

[Severity: Medium]
Can nvme_loop_get_dma_alignment() race with admin queue teardown and
re-initialization during controller reset?

nvme_loop_get_dma_alignment() runs from nvme_scan_work(), which
nvme_loop_reset_ctrl_work() does not flush before destroying and
re-initializing queues[0].nvme_sq:

CPU0                              CPU1
nvme_loop_reset_ctrl_work()       nvme_scan_work()
  nvme_loop_shutdown_ctrl()         ...
    nvmet_sq_destroy(sq)              nvme_loop_get_dma_alignment()
      percpu_ref_exit(&sq->ref)
  nvme_loop_configure_admin_queue()
    nvmet_sq_init(sq)
      percpu_ref_init(&sq->ref)
        __alloc_percpu_gfp()
                                        percpu_ref_tryget_live(&sq->ref)
        kzalloc_obj() fails
        free_percpu(...)
        percpu_count_ptr =3D 0
                                        percpu_ref_put(&sq->ref)
                                          <-- use-after-free

Because percpu_ref_init() publishes percpu_count_ptr before allocating
ref->data, a kzalloc_obj() failure frees the percpu counter while CPU1 holds
a reference, and leaves percpu_count_ptr =3D=3D 0 which __ref_is_percpu() t=
reats
as a live NULL percpu pointer.

Even without allocation failure, the two plain loads of sq->ctrl race with
cmpxchg(&req->sq->ctrl, NULL, ctrl) in nvmet_install_queue(), and returning
0 during the reset window lets an in-flight scan commit dma_alignment =3D 3.

> +		rcu_read_lock();
> +		tns =3D xa_load(&sq->ctrl->subsys->namespaces, ns->head->ns_id);

[Severity: Low]
Does this miss nvmet passthrough subsystems?

For a passthrough subsystem, subsys->namespaces is empty, so this always
returns 0 while nvmet_passthru_map_sg() still passes req->sg pages directly
to the backend queue.  If that backend needs dma_alignment > 3 (such as a
stacked nvme-loop controller), misaligned direct I/O fails with EIO.

Similarly, nvme_init_ctrl_finish() configures ctrl->admin_q without a
transport dma_alignment callback, so passthrough admin queue constraints
such as NVME_QUIRK_ADMIN_PAGE_ALIGN are not propagated either.

> +		if (tns)
> +			dma_alignment =3D tns->dma_alignment;
> +		rcu_read_unlock();

[Severity: Low]
Is there a data race on tns->dma_alignment when a namespace is re-enabled
concurrently with a host rescan?

nvmet_ns_alloc() publishes ns in subsys->namespaces before enabling it, and
nvmet_ns_disable() leaves it there with ns->dma_alignment intact.  The
enable paths write ns->dma_alignment with plain stores under subsys->lock,
while this reads it under rcu_read_lock() without checking NVMET_NS_IO_LIVE.

A concurrent rescan can therefore race with those stores or read a stale or
failed-enable value (for example if nvmet_bdev_zns_enable() fails).  Using
WRITE_ONCE() before setting NVMET_NS_IO_LIVE and checking NVMET_NS_IO_LIVE
with READ_ONCE() would prevent both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217143505.4010=
25-1-zwwe1f@gmail.com?part=3D1

