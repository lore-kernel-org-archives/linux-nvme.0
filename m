Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D289606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 08:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZkuJn7Ry;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IttEXfP4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=odSItCVYL3cnj+oPC8BI32RECyeYFa9lpoiG66O5M/w=; b=ZkuJn7RyqUvXAO
	Y7EQ6m8k29+hywzSrg4SGQ7pj2BtoK7DWACQcGIqS+bVGoY6F8Rgz4Cx7BJuxbiUqbx+R+D2wGIIb
	+WHzQyP9htlvm4mGr0KP6gDDPytmJzv3Xgrj5FRrWionUM+apXlXXyq5Gu4OPHOvqMV/h7W5SmEli
	3F69SQXo5h54DBUxWd9b8ZEywxUT5/xa8SL7S14cfA/mVoMQQS0PeJfwYRTyZyl8MLysbl0H2hUek
	wdsAzouIjcEt7KFVcZwaTF0M9Ib6tNfG85omgxiwakzOfo/ySfkVTyeBJz5dwzjnMo0MK79j75bq8
	oA9MswcOzm4MPaV5nkFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfC41-00000005qgc-2iAx;
	Sun, 20 Dec 2026 08:14:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfC3z-00000005qgU-3s47
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 08:14:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5437A4086B;
	Sun, 20 Dec 2026 08:14:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F161F000D9;
	Sun, 20 Dec 2026 08:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797754479;
	bh=odSItCVYL3cnj+oPC8BI32RECyeYFa9lpoiG66O5M/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IttEXfP427a71qyLxJHVXxDCH8i+litY+3VBj79v735DN/VGGGr3hS5TAT5Qdhqut
	 idoNwJyBDlPfvPHjB/35wZ6NHPmjbDZe7vk0NCyhscYrdCLdK5elObRh5duGSyjpL7
	 0Q/2ra6uQXgJQC95k05wOCUytFkP3vxEpOzazU4RstSN4efKl2Q6wOmlhYHHKVoHWX
	 sQ1aof2K759B8tCTnlbX4wP+eeuljnUc6fGTpkJjks3zh45idgL+OVc5whPktCY4SS
	 u6NPx47F/eVQ6K78sCpVgx4P5izz77R065g+Tw4cVbtaRVDBMepc2PSOoYxuAUeXQZ
	 P0AhVE69/qDbQ==
Message-ID: <sashiko-outbox-280156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] nvme-pci: free the host memory buffer on
 hibernation
To: =?utf-8?b?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261220075435.1269722-3-ramonjesusmiranda@gmail.com>
References: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
 <20261220075435.1269722-3-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 08:14:38 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] nvme-pci: GFP_KERNEL HMB alloc in nvme_reset_work() can
  deadlock on restore
- [Medium] nvme-pci: nvme_simple_suspend() skips HMB free on error or
  false hmb
- [Medium] nvme-pci: nvme_simple_suspend() HMB free races with
  nvme_reset_work()
- [Medium] nvme-pci: nvme_simple_suspend() sends HMB admin cmd on
  unready queue
- [Medium] nvme-pci: freeing HMB on freeze forces high-order realloc on
  thaw/restore
- [Low] nvme-pci: missing Fixes trailer for hibernation HMB reuse bug
  fix
--

commit 355cfc58ff2679b99886df8b676da9695f0fd90c
Author: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

> nvme-pci: free the host memory buffer on hibernation
>
> The host memory buffer stays allocated over freeze and poweroff, so its
> descriptors and contents are saved in the hibernation image. After
> restore, nvme_setup_host_mem() finds the buffer and enables it with
> NVME_HOST_MEM_RETURN, which tells the controller that the contents are
> unchanged. They are not: the pages hold what they held at snapshot
> time, while the controller kept using the buffer to write the image
> and then used the boot kernel's buffer.
>
> Disable the buffer and free it in nvme_simple_suspend(). A new one is
> allocated on thaw and restore and enabled without Memory Return.
>
> Written with the help of an AI coding assistant (Claude).
>
> Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

[Severity: Low]
This fixes a hibernation data-integrity bug where host_mem_descs is
reused with NVME_HOST_MEM_RETURN after restore.  Should this include:

  Fixes: 87ad72a59a38 ("nvme-pci: implement host memory buffer support")

> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index 522068cfacb6f..f666c8370a7a7 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c
> @@ -4326,6 +4326,16 @@ static int nvme_simple_suspend(struct device *dev)
>  {
>  	struct nvme_dev *ndev =3D pci_get_drvdata(to_pci_dev(dev));
> =20
> +	/*
> +	 * Give the host memory buffer back and free it. Otherwise it is saved
> +	 * in the hibernation image and nvme_setup_host_mem() re-enables it
> +	 * after restore with NVME_HOST_MEM_RETURN, although its contents are
> +	 * those of snapshot time and the controller has used it, and the boot
> +	 * kernel's buffer, since then.
> +	 */
> +	if (ndev->hmb && !nvme_set_host_mem(ndev, 0))
> +		nvme_free_host_mem(ndev);
> +
>  	/*
>  	 * Before a restore the controller is handed over to the image kernel
>  	 * within milliseconds and nothing is mounted: disable it, but do not

[Severity: High]
Can freeing the host memory buffer here deadlock hibernation restore in
nvme_reset_work()?

nvme_dev_disable() freezes all namespace queues during freeze/poweroff,
and they stay frozen until nvme_reset_work() reaches nvme_unfreeze().  On
restore, hibernation_snapshot() calls pm_restore_gfp_mask() right after
dpm_resume(PMSG_RESTORE) queues nvme_reset_work() asynchronously, so
__GFP_IO and __GFP_FS are active again when nvme_reset_work() runs
nvme_setup_host_mem().

Because dev->host_mem_descs is now NULL, nvme_alloc_host_mem() allocates
multi-megabyte HMB chunks with GFP_KERNEL without PF_MEMALLOC_NOIO.
Under memory pressure or fragmentation, direct reclaim can submit swap
writes to this same NVMe controller via swap_bdev_submit_write() ->
__bio_queue_enter(), blocking forever waiting for nvme_reset_work()
itself to unfreeze the queue.

Using GFP_NOIO in nvme_alloc_host_mem(), or bracketing nvme_reset_work()
with memalloc_noio_save() and memalloc_noio_restore(), avoids re-entering
block I/O during reclaim.

[Severity: Medium]
Can nvme_free_host_mem() race with nvme_reset_work() because it runs
before nvme_disable_prepare_reset() waits for an active reset?

nvme_reset_wq is not WQ_FREEZABLE, and nvme_simple_resume() schedules
nvme_reset_work() asynchronously without flushing it.  Because
nvme_simple_suspend() does not wait for nvme_wait_reset() first, it can
free the HMB concurrently with nvme_reset_work() -> nvme_setup_host_mem()
without a shared lock:

CPU0 (suspend)                    CPU1 (nvme_reset_work)
nvme_simple_suspend()             nvme_setup_host_mem()
  nvme_set_host_mem(ndev, 0)        nvme_free_host_mem()
  nvme_free_host_mem()                dma_free_noncontiguous(hmb_sgt)
                                      dev->hmb_sgt =3D NULL
    nvme_free_host_mem_multi()
      dev->host_mem_desc_bufs[0]  <-- NULL pointer dereference

This can also double free dev->hmb_sgt or cause a DMA use-after-free if
nvme_setup_host_mem() programs freed host_mem_descs_dma into the
controller.  Freeing the HMB only after nvme_disable_prepare_reset()
succeeds serializes against nvme_reset_work().

[Severity: Medium]
Does gating nvme_free_host_mem() on ndev->hmb && !nvme_set_host_mem()
leave stale host_mem_descs in the hibernation image?

If nvme_set_host_mem(ndev, 0) fails (a case nvme_suspend() already
handles for real hardware), or if an earlier failed nvme_suspend() left
ndev->hmb false while keeping ndev->host_mem_descs allocated,
nvme_free_host_mem() is skipped.  An in-flight nvme_reset_work() can also
allocate a fresh HMB while nvme_wait_reset() sleeps inside
nvme_disable_prepare_reset().

Because nvme_setup_host_mem() checks dev->host_mem_descs rather than
dev->hmb, restore will still re-enable the stale snapshot-time HMB with
NVME_HOST_MEM_RETURN.  Calling nvme_disable_prepare_reset() first and
then freeing HMB unconditionally (and clearing ndev->hmb =3D false), as
nvme_remove() does, closes these gaps without needing an extra Set
Features command.

[Severity: Medium]
Can nvme_set_host_mem(ndev, 0) hang indefinitely if admin_q is already
quiesced?

nvme_dev_disable() never clears dev->hmb, and when shutdown is false it
leaves admin_q quiesced.  After nvme_error_detected() or a failed
nvme_try_sched_reset() in nvme_timeout(), nvme_simple_suspend() submits
the synchronous Set Features command onto a quiesced admin_q, where
blk_execute_rq() never dispatches it and blocks forever in blk_wait_io()
while holding device_lock(dev).

It can also inject a Set Features command mid-reset during
NVME_CTRL_CONNECTING or submit to a dead controller.  Disabling the
controller via nvme_disable_prepare_reset() first and freeing HMB without
calling nvme_set_host_mem() avoids touching an unready admin_q.

[Severity: Medium]
Does freeing HMB on .freeze and .poweroff cause allocation stalls and
permanent HMB shrinkage on systems without IOMMU page merging?

On non-IOMMU or iommu=3Dpt systems, nvme_alloc_host_mem_multi() requests
4 MiB (order-10) chunks with GFP_KERNEL and without __GFP_NORETRY.
Reallocating from scratch on .thaw (while the hibernation image is pinned
and pm_restrict_gfp_mask() is active) and on .restore (against fragmented
memory) can stall in direct compaction while I/O queues are quiesced.

When the first high-order chunk fails, nvme_alloc_host_mem_multi() stops
with a partial allocation that nvme_alloc_host_mem() accepts whenever
!min || dev->host_mem_size >=3D min, permanently shrinking HMB capacity (or
leaving the SSD without HMB if below min) until the next reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220075435.1269=
722-1-ramonjesusmiranda@gmail.com?part=3D2

