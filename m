Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AE8606A31D
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 23:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZEBswq/x;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKnSpbkJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b9zmp4/N+aH20yRzvrVE+WLGoP6DjbuhWUACWVQGNm8=; b=ZEBswq/x6QcmFQlXtKpsV83vAb
	oEKjTsVihLvZoNhAqKgLrqgVS3lCXkmHJhZXdPIUVIQJgxSgcIJ/3s6AcsDIxO3TDGa6F+BdPzEnI
	LJlvXsL7MN7oNty8HCbDneyAXneKiX3+FsHf6bVoV8vBC2GEdoJhzIrnaOpdeA50Bh9SVTc+kumCL
	8j1OCM9c6X7cVKcP45SF96tO8qNgHGcXg0ZVC14dGsFnN78Njx0at2rgjHOKp+RBAtYNJZ4o8S9l4
	jTWVOFq1da46pTOBbHf6wy4PGfyUK++E+VbozYWVAcCDDIY0/hJ8kV5wgcoQOLqF8H4oSbrgrxuj8
	DfgwuWnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahjV-00000007hks-127N;
	Mon, 07 Dec 2026 23:02:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahjU-00000007hke-0ozL
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 23:02:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 480E0601FA;
	Mon,  7 Dec 2026 23:02:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E300D1F00936;
	Mon,  7 Dec 2026 23:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684575;
	bh=b9zmp4/N+aH20yRzvrVE+WLGoP6DjbuhWUACWVQGNm8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LKnSpbkJU/os7uWQpb8ylrP6eIXIE5RcNY87b5lNq7fvky+5AodwVpmIRMfAt6H3D
	 BqQpG8xjOh1Cxw247/4cxb9q9ixcomBtsVPmFhx+ObwBf0JF5UsI1IRjFxEpQJgiU8
	 3bPGAjGp5g4NxH+wGPAx2qrQgnCiXtWm5++5ccfHr7/B23bsi7RS2kjmrGnShBm4M0
	 JxJ9EMHPt97FT+hJM0QpNU7nXWou5vYMJxbYg+nJtEwX7tmlq0HAnhijrEG1UHC6mr
	 IK8PpuVKtp5C5YYAzHo4sNbFEbNWnGjAS147/kkdwV6921wchfWtGlcRODAgGb7Wui
	 K+LDtrjA0acGg==
Message-ID: <sashiko-outbox-255348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] nvme-pci: add adaptive interrupt polling
To: "Keith Busch" <kbusch@meta.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261207215220.2842115-5-kbusch@meta.com>
References: <20261207215220.2842115-1-kbusch@meta.com>
 <20261207215220.2842115-5-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:02:54 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] nvme-pci: build failure from undefined disable_irq_noflush() in
  irq_poll
- [High] nvme-pci: force_irqthreads() allows concurrent CQ polling
  without lock
- [Medium] nvme-pci: nvme_adaptive_poll() stays polling after mode
  returns to IRQ
- [Medium] nvme-pci: stale num_vecs and unlocked adaptive_irq_poll
  across resets
- [Medium] nvme-pci: post-drain period check aborts adaptive polling on
  first poll
- [Medium] nvme-pci: nvme_adaptive placement splits dbbuf pointers and
  shares cacheline
- [Medium] nvme-pci: jiffies idle check resets adaptive polling on
  HZ=3D1000
- [Low] nvme-pci: nvme_adaptive_period() checks hrtimer_resolution
  before clamp
- [Low] nvme-pci: doubling nvme_queue pushes kcalloc_node() past costly
  order
--

commit fa13d57d8274130031346dee99f03ce866491951
Author: Keith Busch <kbusch@kernel.org>

nvme-pci: add adaptive interrupt polling

This commit adds timer-driven adaptive interrupt polling for nvme-pci I/O
queues using irq_poll_timer, controlled per controller through the new
adaptive_irq_poll sysfs attribute.

Link: https://lore.kernel.org/linux-nvme/8d42a690-79f7-4431-bffb-73decfc97d=
ad@bytedance.com/

> diff --git a/drivers/nvme/host/Kconfig b/drivers/nvme/host/Kconfig
> index 31974c7dd20c9..ea10680a374ef 100644
> --- a/drivers/nvme/host/Kconfig
> +++ b/drivers/nvme/host/Kconfig
> @@ -6,6 +6,7 @@ config BLK_DEV_NVME
>  	tristate "NVM Express block device"
>  	depends on PCI && BLOCK
>  	select NVME_CORE
> +	select IRQ_POLL
>  	help

[Severity: High]
Does selecting IRQ_POLL here break every BLK_DEV_NVME build?

In commit "lib/irq_poll: add timer driven interrupt polling",
irq_poll_timer_start() calls disable_irq_noflush(), which does not exist in
the tree.  The genirq helper is disable_irq_nosync().

> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index 61b8df8632514..0a609f0b05423 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c

[ ... ]

> @@ -391,6 +411,8 @@ struct nvme_queue {
>  #define NVMEQ_ENABLED		0
>  #define NVMEQ_SQ_CMB		1
>  #define NVMEQ_POLLED		3
> +#define NVMEQ_ADAPTIVE		4	/* adaptive irq handler installed */
> +	struct nvme_adaptive adaptive;
>  	__le32 *dbbuf_sq_db;
>  	__le32 *dbbuf_cq_db;
>  	__le32 *dbbuf_sq_ei;

[Severity: Medium]
Does placing struct nvme_adaptive before the dbbuf pointers split them acro=
ss
cachelines and introduce false sharing?

On 64-bit SMP, the four read-mostly dbbuf pointers previously shared one
cacheline.  Inserting the 176-byte struct nvme_adaptive puts dbbuf_sq_db and
dbbuf_cq_db onto the same 64-byte cacheline as completion-written adaptive
fields while pushing dbbuf_sq_ei and dbbuf_cq_ei onto the next cacheline,
adding a cacheline miss on submission and completion even when
adaptive_irq_poll is disabled and false sharing with nvme_write_sq_db() when
enabled.  Moving adaptive to the end of struct nvme_queue, cacheline-aligne=
d,
would avoid both.

[Severity: Low]
Does embedding struct nvme_adaptive in every struct nvme_queue push
nvme_pci_alloc_dev() past PAGE_ALLOC_COSTLY_ORDER?

Doubling sizeof(struct nvme_queue) from 192 to 384 bytes makes the contiguo=
us
kcalloc_node() for dev->queues exceed 32 KB starting at 86 queues (49 KB on=
 a
128-CPU host), risking compaction stalls or probe failures under fragmented
memory.  Switching to kvcalloc_node()/kvfree() or allocating adaptive
out-of-line would avoid high-order allocations.

[ ... ]

> +static void nvme_adaptive_account(struct nvme_adaptive *ad, unsigned int=
 found)
> +{
> +	unsigned long j =3D jiffies;
> +	u64 now;
> +
> +	if (!found)
> +		return;
> +
> +	/* a full tick without completions ends the workload; start over */
> +	if (!ad->sample_start || time_after(j, ad->last_jiffies + 1)) {
> +		ad->sample_start =3D ktime_get_ns();
> +		ad->sample_cqes =3D 0;
> +		ad->mode =3D NVME_ADAPTIVE_IRQ;
> +		ad->hold =3D 0;
> +		ad->backoff =3D 0;
> +	}

[Severity: Medium]
Can this jiffies idle check reset active polling on CONFIG_HZ_1000 kernels?

With HZ=3D1000, time_after(j, ad->last_jiffies + 1) triggers after 2 ticks
(1..2 ms), while NVME_ADAPTIVE_MAX_PERIOD_NS is 1 ms and
NVME_ADAPTIVE_MAX_EMPTY allows one empty poll (up to 2 ms between completio=
ns
without updating last_jiffies).  A 1 ms poll with slight timer jitter or one
empty poll above 500 us resets ad->mode to NVME_ADAPTIVE_IRQ and discards
sample_cqes, repeatedly forcing new 32768-CQE interrupt measurement phases.

[ ... ]

> +static u32 nvme_adaptive_period(struct nvme_queue *nvmeq)
> +{
> +	/* a stale tail, or a head moved by a timeout drain, skews one period */
> +	int outstanding =3D data_race(nvmeq->sq_tail) - data_race(nvmeq->cq_hea=
d);
> +	u64 period;
> +
> +	if (outstanding < 0)
> +		outstanding +=3D nvmeq->q_depth;
> +	period =3D div_u64((u64)outstanding * nvmeq->adaptive.irq_ns *
> +			 NVME_ADAPTIVE_DRAIN_PCT, 100);
> +	if (period < max(NVME_ADAPTIVE_MIN_PERIOD_NS, hrtimer_resolution))
> +		return 0;
> +	return min_t(u64, period, NVME_ADAPTIVE_MAX_PERIOD_NS);
> +}

[Severity: Low]
Should period be clamped to NVME_ADAPTIVE_MAX_PERIOD_NS before comparing
against hrtimer_resolution?

When hrtimer_resolution exceeds 1 ms (for example, highres=3Doff with HZ=3D=
250,
where hrtimer_resolution is 4 ms), an unclamped period above 4 ms passes the
check and then clamps down to 1 ms.  hrtimer_forward() then rounds that 1 ms
interval back up to 4 ms, masking interrupts for multi-millisecond ticks.

> +
> +static int nvme_adaptive_poll(struct irq_poll_timer *ipt, int budget,
> +			      bool *done)
> +{
> +	struct nvme_queue *nvmeq =3D
> +		container_of(ipt, struct nvme_queue, adaptive.ipt);
> +	struct nvme_adaptive *ad =3D &nvmeq->adaptive;
> +	DEFINE_IO_COMP_BATCH(iob);
> +	unsigned int found;
> +
> +	/* when disabled, stay under budget so this pass hands back */
> +	if (!READ_ONCE(nvmeq->dev->adaptive_irq_poll))
> +		budget--;
> +
> +	/* a timeout may be draining the queue; try again next period */
> +	if (!spin_trylock(&nvmeq->cq_poll_lock))
> +		return 0;
> +
> +	found =3D nvme_poll_cq_bounded(nvmeq, &iob, budget);
> +	spin_unlock(&nvmeq->cq_poll_lock);
> +
> +	nvme_pci_complete_batch(&iob);
> +	nvme_adaptive_account(ad, found);
> +	ad->empty_polls =3D found ? 0 : ad->empty_polls + 1;
> +
> +	/* stop once the queue would drain before the next poll, or stalls */
> +	*done =3D ad->mode =3D=3D NVME_ADAPTIVE_IRQ ||
> +		!READ_ONCE(nvmeq->dev->adaptive_irq_poll) ||
> +		!test_bit(NVMEQ_ENABLED, &nvmeq->flags) ||
> +		nvme_adaptive_period(nvmeq) < ipt->period_ns ||
> +		ad->empty_polls >=3D NVME_ADAPTIVE_MAX_EMPTY;
> +	return found;
> +}

[Severity: Medium]
Can nvme_adaptive_poll() stay stuck polling after ad->mode returns to
NVME_ADAPTIVE_IRQ?

lib/irq_poll.c:irq_poll_timer_run() {
    ...
	work =3D ipt->poll(ipt, budget, &done);
	/* irq_poll still owns @iop and runs it again */
	if (work >=3D budget)
		return work;
    ...
}

Because NVME_ADAPTIVE_POLL_CQES (8192) is an exact multiple of
NVME_ADAPTIVE_BUDGET (64), a saturated queue hitting the sample boundary on=
 a
full-budget pass sets ad->mode =3D NVME_ADAPTIVE_IRQ and *done =3D true, but
irq_poll_timer_run() ignores *done because found =3D=3D budget.  Unlike the
adaptive_irq_poll check, budget is not decremented when ad->mode is already
NVME_ADAPTIVE_IRQ, so subsequent passes keep polling, contaminate ad->irq_ns
with polled completions, and on a saturated queue never re-enable interrupt=
s.

[Severity: Medium]
Does checking nvme_adaptive_period(nvmeq) < ipt->period_ns after draining t=
he
CQ end polling on the very first poll?

nvme_adaptive_irq() sets ipt->period_ns to 66% of the initial outstanding
drain time (O_0 * irq_ns).  When the hrtimer fires and nvme_adaptive_poll()
drains ~66% of the queue before closed-loop submitters can refill sq_tail,
outstanding drops to O_1 (about 34% of depth).  Calling nvme_adaptive_perio=
d()
again multiplies O_1 * irq_ns by 66% a second time, so whenever ipt->period=
_ns
is below the 1 ms cap the comparison reduces to O_1 < O_0, setting *done =3D
true on the first poll and thrashing between masking and unmasking the IRQ.

[ ... ]

> +/* Each I/O queue needs its own MSI-X vector. */
> +static bool nvme_adaptive_supported(struct nvme_dev *dev)
> +{
> +	return !use_threaded_interrupts && to_pci_dev(dev->dev)->msix_enabled &&
> +		dev->num_vecs > 1;
> +}

[Severity: High]
Can force_irqthreads() (threadirqs or CONFIG_PREEMPT_RT) cause concurrent
unlocked CQ polling between nvme_adaptive_irq() and nvme_adaptive_poll()?

nvme_adaptive_supported() only checks !use_threaded_interrupts, and
pci_request_irq() does not pass IRQF_NO_THREAD, so forced threading turns
nvme_adaptive_irq() into a threaded handler on an edge-triggered MSI-X vect=
or.
An MSI-X interrupt arriving before irq_poll_timer_start() sets IRQTF_RUNTHR=
EAD,
and irq_wait_for_interrupt() does not check irqd_irq_disabled():

CPU0                                  CPU1 (irq_thread migrated)
irq_thread -> nvme_adaptive_irq()
  <hardirq: MSI-X sets IRQTF_RUNTHREAD>
  irq_poll_timer_start()
    hrtimer_start()  (pinned to CPU0)
                                      irq_wait_for_interrupt()
                                        clears IRQTF_RUNTHREAD
                                        nvme_adaptive_irq()
<softirq: hrtimer expires>                nvme_poll_cq()
nvme_adaptive_poll()
  nvme_poll_cq_bounded()  <-- concurrent unlocked CQ poll

Because nvme_adaptive_irq() does not take cq_poll_lock, both contexts race =
on
cq_head, cq_phase, and cqes[], causing double request completion, double DMA
unmap, and use-after-free.  Checking !force_irqthreads() in
nvme_adaptive_supported() (or passing IRQF_NO_THREAD) would prevent this.

[ ... ]

> +static ssize_t adaptive_irq_poll_store(struct device *dev,
> +		struct device_attribute *attr, const char *buf, size_t count)
> +{
> +	struct nvme_dev *ndev =3D to_nvme_dev(dev_get_drvdata(dev));
> +	bool enable;
> +	int ret;
> +
> +	ret =3D kstrtobool(buf, &enable);
> +	if (ret)
> +		return ret;
> +	if (enable && !nvme_adaptive_supported(ndev))
> +		return -EOPNOTSUPP;
> +
> +	/* polling queues hand back to interrupts on their next poll */
> +	WRITE_ONCE(ndev->adaptive_irq_poll, enable);
> +	return count;
> +}

[Severity: Medium]
Can adaptive_irq_poll_store() race with controller resets and observe stale
dev->num_vecs?

nvme_adaptive_supported() reads msix_enabled and dev->num_vecs without
dev->shutdown_lock while resets call pci_free_irq_vectors() and update
dev->num_vecs in nvme_setup_io_queues().  nvme_dev_disable() also does not
clear dev->num_vecs, so after nvme_pci_enable() allocates a single vector (=
or
permanently if nvme_setup_io_queues() returns early with nr_io_queues =3D=
=3D 0),
stale dev->num_vecs > 1 lets enabling adaptive_irq_poll succeed instead of
returning -EOPNOTSUPP.  In addition, if a reset downgrades the controller t=
o a
single vector or non-MSI-X, dev->adaptive_irq_poll is never cleared and sys=
fs
continues reporting 1 while adaptive polling is inactive.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207215220.2842=
115-1-kbusch@meta.com?part=3D4

