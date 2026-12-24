Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BA4606A689
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 03:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xkWW+wIO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUtheHEj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E2e0W3z0P1/seUvcJ3hqJrojzvwc99Lct5skPCHKPmE=; b=xkWW+wIOuxDeAs
	pQTw/lQju/ctTL913r/oHfO5RGHt0MIiYEuuyyzpELqWtUn0Ct3qbj/pjg7lKOXhnDpSOtpiE5hK6
	B2Hhcn5SpGWry7HpXRARz0FYy1BKyL9yJrhkdYGjwEILjp56djjXtDL31XBfR89sC85nSSpL9XEVw
	9ixi9f8ce1mQLWFFkC9bqE12kbsedcsdhtXlSVNocLtTP+o8NCX+arWKCoXBbs3WdFgO7ScVjFHmS
	/wKb9ImfgWaaY7jPkOU2PPN7re5Ahz7sYYrmGf7dqDuc5zQD8YN8K0YkabFywZ8MbrDrk/mFHpcj7
	vS1mtMF/Nqu2ufdxRy3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZbj-0000000ENHd-0bmO;
	Thu, 24 Dec 2026 03:35:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZbg-0000000ENHI-1ADa
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 03:35:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B714041197;
	Thu, 24 Dec 2026 03:35:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89BF81F000D9;
	Thu, 24 Dec 2026 03:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083307;
	bh=E2e0W3z0P1/seUvcJ3hqJrojzvwc99Lct5skPCHKPmE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZUtheHEjA5r+B/aGDpU3wj2R8wRb44bIST+QoCV6FaHlLVCeBxdVSyMiRJWJxoj97
	 m5hfF3HU5IDg8qXHhZAv2H7b6EVGq/VYM3xgdkguXnjtPpH8gI/erL0lVsmYKWcuH9
	 JEOJb+SLiprp0iqsXbO/NU1o37lF76OvfDlReRu1yJJzWJq1gHTakFf5Y9G5Q8yZNg
	 5VXtFU4HkH9jskgc8Ls8c6b6ns6HzJ8XRVmVLx3XuOkDjDiyZ1uJazx7ub0zsn4/sD
	 kZtOJMEqC5ezsdedV3GWZjnwve1cLW3SZdV5EWohYYvYPU0N5ZD1O93uw4XZKfUg5A
	 BlpIYdpXQHqBw==
Message-ID: <sashiko-outbox-286818@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] nvme-pci: serialize admin queue access with
 lifecycle changes
To: lvyongzhao <lvyongzhao@bytedance.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261224031632.676-2-lvyongzhao@bytedance.com>
References: <20261224031632.676-2-lvyongzhao@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 03:35:07 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nvme-pci: nvme_pci_subsystem_reset() leaves admin queue
  permanently paused
- [Medium] nvme-pci: returning IRQ_NONE when admin queue not live causes
  INTx storms
- [Medium] nvme-pci: synchronize_rcu() and extra IRQ syncs in
  nvme_setup_io_queues()
--

commit 69c4d1c55631bb85057195ab062a86a1b67ac039
Author: lvyongzhao <lvyongzhao@bytedance.com>

nvme-pci: serialize admin queue access with lifecycle changes

This commit routes blk-mq admin requests and direct AER submissions through
a shared SQ-locked admission check and adds a per-device admin_poll_lock
mutex to serialize admin timeout polls and IRQ handling with admin queue
suspension, publication, and subsystem reset.

> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index f58fe6e63f7d7..464015105dada 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c

[ ... ]

> @@ -1868,7 +1943,10 @@ static irqreturn_t nvme_irq(int irq, void *data)
>  	struct nvme_queue *nvmeq =3D data;
>  	DEFINE_IO_COMP_BATCH(iob);
> =20
> -	if (nvme_poll_cq(nvmeq, &iob)) {
> +	if (!nvmeq->qid && !nvme_admin_queue_live(nvmeq))
> +		return IRQ_NONE;
> +
> +	if (nvme_poll_cq(nvmeq, &iob, true)) {
>  		if (!rq_list_empty(&iob.req_list))
>  			nvme_pci_complete_batch(&iob);
>  		return IRQ_HANDLED;
> @@ -1880,6 +1958,9 @@ static irqreturn_t nvme_irq_check(int irq, void *da=
ta)
>  {
>  	struct nvme_queue *nvmeq =3D data;
> =20
> +	if (!nvmeq->qid && !nvme_admin_queue_live(nvmeq))
> +		return IRQ_NONE;
> +
>  	if (nvme_cqe_pending(nvmeq))
>  		return IRQ_WAKE_THREAD;
>  	return IRQ_NONE;

[Severity: Medium]
Can returning IRQ_NONE here trigger an interrupt storm on level-triggered
INTx?

When the controller falls back to INTx via PCI_IRQ_ALL_TYPES, the line stays
asserted until the admin CQ doorbell is updated.  The admin IRQ is enabled
while nvme_admin_queue_live() is false in three windows: in
nvme_publish_admin_queue() between queue_request_irq() and setting
NVMEQ_ENABLED, in nvme_suspend_admin_queue() between enable_irq() and
pci_free_irq(), and in nvme_pci_subsystem_reset() after setting
NVMEQ_ADMIN_PAUSED and calling enable_irq().

If an unacknowledged admin completion asserts INTx on the CPU running any of
those transitions, the handler returns IRQ_NONE repeatedly and livelocks the
CPU until note_interrupt() disables the shared IRQ line.

[ ... ]

> @@ -1957,17 +2036,27 @@ static int nvme_pci_subsystem_reset(struct nvme_c=
trl *ctrl)
>  		goto unlock;
>  	}
> =20
> +	mutex_lock(&dev->admin_poll_lock);
> +	irq =3D pci_irq_vector(to_pci_dev(dev->dev), adminq->cq_vector);
> +	disable_irq(irq);
> +	spin_lock(&adminq->sq_lock);
> +	set_bit(NVMEQ_ADMIN_PAUSED, &adminq->flags);
> +	spin_unlock(&adminq->sq_lock);
> +	enable_irq(irq);
> +
>  	writel(NVME_SUBSYS_RESET, dev->bar + NVME_REG_NSSR);
> =20
>  	if (!nvme_change_ctrl_state(ctrl, NVME_CTRL_CONNECTING) ||
>  	    !nvme_change_ctrl_state(ctrl, NVME_CTRL_LIVE))
> -		goto unlock;
> +		goto unlock_poll;
> =20
>  	/*
>  	 * Read controller status to flush the previous write and trigger a
>  	 * pcie read error.
>  	 */
>  	readl(dev->bar + NVME_REG_CSTS);
> +unlock_poll:
> +	mutex_unlock(&dev->admin_poll_lock);
>  unlock:
>  	mutex_unlock(&dev->shutdown_lock);
>  	return ret;

[Severity: High]
Does this leave NVMEQ_ADMIN_PAUSED set permanently when NSSR does not trigg=
er
PCIe error recovery?

NVMEQ_ADMIN_PAUSED is only cleared in nvme_publish_admin_queue(), which runs
during probe or nvme_reset_work().  On platforms without AER/DPC/EEH recove=
ry
or on virtualized controllers where NSSR resets the subsystem in-band and
sets CSTS.NSSRO without a link-down event, nvme_pci_subsystem_reset() retur=
ns
the controller to NVME_CTRL_LIVE with NVMEQ_ADMIN_PAUSED still set.

Because nvme_admin_queue_rq() immediately fails requests with BLK_STS_IOERR
while paused, subsequent admin commands and Keep Alive requests can no long=
er
queue and time out into nvme_should_reset() to detect CSTS.NSSRO.  The admin
queue remains wedged until a manual controller reset or an unrelated I/O
timeout occurs.

[ ... ]

> +static void nvme_suspend_admin_queue(struct nvme_dev *dev)
> +{
> +	struct nvme_queue *adminq =3D &dev->queues[0];
> +	struct pci_dev *pdev =3D to_pci_dev(dev->dev);
> +	int irq;
> +
> +	lockdep_assert_held(&dev->shutdown_lock);
> +	if (!test_bit(NVMEQ_ENABLED, &adminq->flags))
> +		return;
> +
> +	mutex_lock(&dev->admin_poll_lock);
> +	irq =3D pci_irq_vector(pdev, adminq->cq_vector);
> +	/* Finish every CQ consumer before withdrawing SQ admission. */
> +	disable_irq(irq);
> +	spin_lock(&adminq->sq_lock);
> +	clear_bit(NVMEQ_ENABLED, &adminq->flags);
> +	spin_unlock(&adminq->sq_lock);
> +	enable_irq(irq);
> +	pci_free_irq(pdev, adminq->cq_vector, adminq);
> +	mutex_unlock(&dev->admin_poll_lock);
> +
> +	dev->online_queues--;
> +	if (dev->ctrl.admin_q)
> +		nvme_quiesce_admin_queue(&dev->ctrl);
> +}

[Severity: Medium]
Does nvme_suspend_admin_queue() add an unnecessary synchronize_rcu() stall
and extra IRQ synchronizations to every probe, reset, and resume?

nvme_setup_io_queues() now calls nvme_suspend_admin_queue() while holding
dev->shutdown_lock, and dev->ctrl.admin_q is already allocated before
nvme_setup_io_queues() runs.  Because nvme_pci_ctrl_ops does not set
NVME_F_BLOCKING, nvme_quiesce_admin_queue() -> blk_mq_quiesce_queue() blocks
on a global synchronize_rcu() even though nvme_admin_queue_rq() already
serializes SQ and doorbell access under adminq->sq_lock via
nvme_admin_queue_live().

In addition, disable_irq() followed by enable_irq() and pci_free_irq() runs
synchronize_irq() twice in a row, and nvme_publish_admin_queue() ->
nvme_poll_irqdisable() runs a third.  This adds a global RCU grace period
stall per controller during multi-device boot, SR-IOV VF bringup, and resum=
e.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224031632.676-=
2-lvyongzhao@bytedance.com?part=3D1

