Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146B3606A31C
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 21:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iXpO5z9I;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=DmhMkhGc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uu0VCv77fKXGZ+RDq5Jrz00stqpbDrgMO6oDT6JAHWk=; b=iXpO5z9IKvWZa3dlzRsyh6WTvh
	beDm+eP15J2AF02zdRIHdKe3IT8n5eeKqlydcZJGqnp7fdn4M8QcOIFWGkD2O/bB1TEZRAeUQ1QE7
	5yrh+YHzTAHKzVY2mMBl0F7bu4Q4bqzGjGCXK9TRK+ndrCw3udfh2jaIgFwcanXSwtM+n9MLBscaT
	kWrJQ+yjiBZOR70ysK/Y9Erbik37VpR7o/YJa4zhMYX8mcsg2W61qaJqmWXrpEuiGFALV26G17Sm0
	Tz8mDye50yU4914dq2RaEdqCCgdrv+SH0ReO74wOlazWx48fx/oJNsG6DtuK3rYo5R4xHFTJSeTHv
	FHUyqhlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagdq-00000007XTi-2zvd;
	Mon, 07 Dec 2026 21:53:02 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagdn-00000007XPp-1yoH
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 21:53:01 +0000
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWG1u847539
	for <linux-nvme@lists.infradead.org>; Mon, 7 Dec 2026 13:52:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=uu0VCv77fKXGZ+RDq5Jrz00stqpbDrgMO6oDT
	6JAHWk=; b=DmhMkhGcPjOErT7lB/3tJRH7BAnEOYnNuS2byrwiqr3FdI4NWzvAv
	Sx2SqH2/mXi6kAdhcKwI6uRkXDBqPdhi0QCKvJW/+P65K0/4AX7ozzTWderF9Yh2
	KcxJOKjIy9ymYyXHxqq35ZXY3km3G8ynqdW9Vsrf4Q/6PYwgQKrInOTdjgOuohRR
	UODBApUIuCen14bZc8g2DDvPAkIrZoHH8sVuKRYD/lYn4JoUljg9VjJftTiS6sYN
	PLorEh5odrK+A+bAHc9jpCAUfsTJ6DRBhD/P+0uGxAyC43qTynwvKZ8PXhVz4gAp
	LtVIQPjHolQ/OwvPYLAsLL2njH5AgUI8Q==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd58a8xp0-13
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 07 Dec 2026 13:52:58 -0800 (PST)
Received: from twshared31921.34.frc3.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 21:52:57 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 76484304BC5EB; Mon,  7 Dec 2026 13:52:44 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>
CC: <linux-kernel@vger.kernel.org>, <hch@lst.de>, <tglx@kernel.org>,
        <changfengnan@bytedance.com>, Keith Busch <kbusch@kernel.org>
Subject: [PATCH 4/4] nvme-pci: add adaptive interrupt polling
Date: Mon, 7 Dec 2026 13:52:20 -0800
Message-ID: <20261207215220.2842115-5-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261207215220.2842115-1-kbusch@meta.com>
References: <20261207215220.2842115-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX4f5/GNhW6yUN
 jpYl0vQ/FpFYrP2NEmxSuOerBm/ZTXBV30Of3az/lT7cARJp8Qy485Eg6rvcCPSSAFH/W2W3VHy
 6KQsojZrKS1d+mp6VuxCK9ESJSSP7WNka3xc79u1F68vTLlIvipB3Xz2A1Li8xFz3vcwzcVes/k
 sVhFoFvDchQxwxDUdyvT9Zohs8OMMmkfaQjfs8jMwW5kNvglcSZ5wXlea2S/XiGVzUc0CFN6QYJ
 FoqxxPbwaMR5pugDjFT+oqjLNK0H/ODojWgk5oFSCuqAj/uQeU4Le5T7jCM5mXO1mFp2PQg4ww6
 EZZgJdDKFcvdQDfq1mb5hM19yVNGdWLcatKR6d3V3uohr5k8/KbtxhD1r20b6qhLAUfWdGuYztN
 6pAUeXcbcHHHTkCbjIPCWOKuqorCIhR5YPiAui5MFcBNuqpaINaFg0FJcKcHKKDBmZLG6tyJ2oQ
 Q8EOlmWiI8wyYYOyRFg==
X-Proofpoint-ORIG-GUID: ZZQhL1kqZqp32ushwOoPexcsD607IxDv
X-Proofpoint-GUID: ZZQhL1kqZqp32ushwOoPexcsD607IxDv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX0z2Asm8ePCeB
 qhKlzwNl7wKD3fRqvbtia48Xq8e91sUhRxUAgjic2st8osNxVvR1dPkO2N/M+JuXTDw5rIofZ+r
 mHSHAUkgzsLMd7g+lj/ypPmBDb5MSHw=
X-Authority-Analysis: v=2.4 cv=A5f5rKWG c=1 sm=1 tr=0 ts=6b172abb cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=U_y8lYiYyhHBU5rMqhb2:22 a=VwQbUJbxAAAA:8 a=968KyxNXAAAA:8 a=JfrnYn6hAAAA:8
 a=q36ou9EUtnZ6AFg8JZ0A:9 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_135259_532951_D5158D97 
X-CRM114-Status: GOOD (  27.51  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keith Busch <kbusch@kernel.org>

At high per-queue completion rates, interrupt overhead can limit
throughput. Let I/O queues switch to timer driven polling when that
measurably completes I/O faster than interrupts, and switch back when it
stops helping or the queue goes idle. Each poll period follows the
queue's interrupt completion rate and its outstanding commands. This is
off by default and enabled per controller through the adaptive_irq_poll
sysfs attribute.

Based on work by Fengnan Chang.

Link: https://lore.kernel.org/linux-nvme/8d42a690-79f7-4431-bffb-73decfc9=
7dad@bytedance.com/
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 Documentation/ABI/stable/sysfs-nvme |  12 ++
 drivers/nvme/host/Kconfig           |   1 +
 drivers/nvme/host/pci.c             | 292 +++++++++++++++++++++++++++-
 3 files changed, 300 insertions(+), 5 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stab=
le/sysfs-nvme
index 1826df9161d24..80caaa4752e23 100644
--- a/Documentation/ABI/stable/sysfs-nvme
+++ b/Documentation/ABI/stable/sysfs-nvme
@@ -138,6 +138,18 @@ Description:
 		visible when the controller supports HMB (hmpre !=3D 0).
 		PCI transport only.
=20
+What:		/sys/class/nvme/nvmeX/adaptive_irq_poll
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	linux-nvme@lists.infradead.org
+Description:
+		Shows or sets (0 or 1) whether I/O queues may switch from
+		interrupts to timer driven polling when that completes I/O
+		faster. The poll period follows each queue's completion
+		rate and outstanding commands. Defaults to 0. Writing 1
+		fails with EOPNOTSUPP unless each I/O queue has its own
+		MSI-X vector. PCI transport only.
+
 What:		/sys/class/nvme/nvmeX/state
 Date:		November 2016
 KernelVersion:	4.11
diff --git a/drivers/nvme/host/Kconfig b/drivers/nvme/host/Kconfig
index 31974c7dd20c9..ea10680a374ef 100644
--- a/drivers/nvme/host/Kconfig
+++ b/drivers/nvme/host/Kconfig
@@ -6,6 +6,7 @@ config BLK_DEV_NVME
 	tristate "NVM Express block device"
 	depends on PCI && BLOCK
 	select NVME_CORE
+	select IRQ_POLL
 	help
 	  The NVM Express driver is for solid state drives directly
 	  connected to the PCI or PCI Express bus.  If you know you
diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 61b8df8632514..0a609f0b05423 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -13,6 +13,7 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/irq_poll.h>
 #include <linux/kstrtox.h>
 #include <linux/memremap.h>
 #include <linux/mm.h>
@@ -337,6 +338,7 @@ struct nvme_dev {
 	unsigned int nr_allocated_queues;
 	unsigned int nr_write_queues;
 	unsigned int nr_poll_queues;
+	bool adaptive_irq_poll;
 	struct nvme_descriptor_pools descriptor_pools[];
 };
=20
@@ -365,6 +367,24 @@ static inline struct nvme_dev *to_nvme_dev(struct nv=
me_ctrl *ctrl)
  * An NVM Express queue.  Each device has at least two (one for admin
  * commands and one for I/O commands).
  */
+/*
+ * Adaptive interrupt polling state, owned by whichever of the interrupt
+ * handler or the poller currently consumes the completion queue.
+ */
+struct nvme_adaptive {
+	struct irq_poll_timer ipt;
+	u64 sample_start;
+	unsigned long last_jiffies;
+	u32 sample_cqes;
+	u32 irq_ns;
+	u16 hold;
+	u8 mode;
+	u8 backoff;
+	u8 poll_samples;
+	u8 empty_polls;
+	bool trial_started;
+};
+
 struct nvme_queue {
 	struct nvme_dev *dev;
 	struct nvme_descriptor_pools descriptor_pools;
@@ -391,6 +411,8 @@ struct nvme_queue {
 #define NVMEQ_ENABLED		0
 #define NVMEQ_SQ_CMB		1
 #define NVMEQ_POLLED		3
+#define NVMEQ_ADAPTIVE		4	/* adaptive irq handler installed */
+	struct nvme_adaptive adaptive;
 	__le32 *dbbuf_sq_db;
 	__le32 *dbbuf_cq_db;
 	__le32 *dbbuf_sq_ei;
@@ -1838,12 +1860,12 @@ static inline void nvme_update_cq_head(struct nvm=
e_queue *nvmeq)
 	}
 }
=20
-static inline unsigned int nvme_poll_cq(struct nvme_queue *nvmeq,
-					struct io_comp_batch *iob)
+static inline unsigned int nvme_poll_cq_bounded(struct nvme_queue *nvmeq=
,
+		struct io_comp_batch *iob, unsigned int budget)
 {
 	unsigned int found =3D 0;
=20
-	while (nvme_cqe_pending(nvmeq)) {
+	while (found < budget && nvme_cqe_pending(nvmeq)) {
 		/*
 		 * load-load control dependency between phase and the rest of
 		 * the cqe requires a full read memory barrier
@@ -1859,6 +1881,12 @@ static inline unsigned int nvme_poll_cq(struct nvm=
e_queue *nvmeq,
 	return found;
 }
=20
+static inline unsigned int nvme_poll_cq(struct nvme_queue *nvmeq,
+					struct io_comp_batch *iob)
+{
+	return nvme_poll_cq_bounded(nvmeq, iob, UINT_MAX);
+}
+
 static irqreturn_t nvme_irq(int irq, void *data)
 {
 	struct nvme_queue *nvmeq =3D data;
@@ -1871,6 +1899,212 @@ static irqreturn_t nvme_irq(int irq, void *data)
 	return IRQ_NONE;
 }
=20
+/*
+ * Adaptive interrupt polling: fast queues get a short polling trial and=
 keep
+ * polling only while it completes faster than interrupts.
+ */
+#define NVME_ADAPTIVE_MIN_PERIOD_NS	(10 * NSEC_PER_USEC)
+#define NVME_ADAPTIVE_MAX_PERIOD_NS	NSEC_PER_MSEC
+#define NVME_ADAPTIVE_DRAIN_PCT		66
+#define NVME_ADAPTIVE_SAMPLE_CQES	32768
+#define NVME_ADAPTIVE_POLL_CQES		8192
+#define NVME_ADAPTIVE_MARGIN_PCT	1
+#define NVME_ADAPTIVE_MAX_BACKOFF	10
+#define NVME_ADAPTIVE_REVALIDATE	64
+#define NVME_ADAPTIVE_BUDGET		64
+#define NVME_ADAPTIVE_MAX_EMPTY		2
+
+enum {
+	NVME_ADAPTIVE_IRQ,
+	NVME_ADAPTIVE_TRIAL,
+	NVME_ADAPTIVE_POLL,
+};
+
+static void nvme_adaptive_reset(struct nvme_adaptive *ad)
+{
+	ad->sample_start =3D 0;
+	ad->sample_cqes =3D 0;
+	ad->irq_ns =3D 0;
+	ad->mode =3D NVME_ADAPTIVE_IRQ;
+	ad->backoff =3D 0;
+	ad->hold =3D 0;
+	ad->poll_samples =3D 0;
+	ad->empty_polls =3D 0;
+	ad->trial_started =3D false;
+}
+
+static void nvme_adaptive_fail(struct nvme_adaptive *ad)
+{
+	ad->mode =3D NVME_ADAPTIVE_IRQ;
+	ad->hold =3D 0;
+	if (ad->backoff < NVME_ADAPTIVE_MAX_BACKOFF)
+		ad->backoff++;
+}
+
+static void nvme_adaptive_sample(struct nvme_adaptive *ad, u64 now)
+{
+	u64 ns =3D div_u64(now - ad->sample_start, ad->sample_cqes);
+
+	switch (ad->mode) {
+	case NVME_ADAPTIVE_IRQ:
+		ad->irq_ns =3D max_t(u64, ns, 1);
+		if (ns <=3D NVME_ADAPTIVE_MIN_PERIOD_NS &&
+		    ++ad->hold >=3D (1U << ad->backoff)) {
+			ad->hold =3D 0;
+			ad->mode =3D NVME_ADAPTIVE_TRIAL;
+			ad->trial_started =3D false;
+		}
+		break;
+	case NVME_ADAPTIVE_TRIAL:
+		/* a trial must poll and beat the interrupt rate by the margin */
+		if (ad->trial_started &&
+		    ns * 100 < (u64)ad->irq_ns * (100 - NVME_ADAPTIVE_MARGIN_PCT)) {
+			ad->mode =3D NVME_ADAPTIVE_POLL;
+			ad->poll_samples =3D 0;
+		} else {
+			nvme_adaptive_fail(ad);
+		}
+		break;
+	case NVME_ADAPTIVE_POLL:
+		/* keep polling within the margin; re-measure interrupts at times */
+		if (ns * 100 > (u64)ad->irq_ns * (100 + NVME_ADAPTIVE_MARGIN_PCT)) {
+			nvme_adaptive_fail(ad);
+		} else if (++ad->poll_samples >=3D NVME_ADAPTIVE_REVALIDATE) {
+			/* polling has proven itself; forgive earlier failures */
+			ad->mode =3D NVME_ADAPTIVE_IRQ;
+			ad->backoff =3D 0;
+		}
+		break;
+	}
+}
+
+static void nvme_adaptive_account(struct nvme_adaptive *ad, unsigned int=
 found)
+{
+	unsigned long j =3D jiffies;
+	u64 now;
+
+	if (!found)
+		return;
+
+	/* a full tick without completions ends the workload; start over */
+	if (!ad->sample_start || time_after(j, ad->last_jiffies + 1)) {
+		ad->sample_start =3D ktime_get_ns();
+		ad->sample_cqes =3D 0;
+		ad->mode =3D NVME_ADAPTIVE_IRQ;
+		ad->hold =3D 0;
+		ad->backoff =3D 0;
+	}
+
+	/* read the clock only at sample boundaries */
+	ad->last_jiffies =3D j;
+	ad->sample_cqes +=3D found;
+	if (ad->sample_cqes < (ad->mode =3D=3D NVME_ADAPTIVE_IRQ ?
+			       NVME_ADAPTIVE_SAMPLE_CQES :
+			       NVME_ADAPTIVE_POLL_CQES))
+		return;
+
+	now =3D ktime_get_ns();
+	nvme_adaptive_sample(ad, now);
+	ad->sample_start =3D now;
+	ad->sample_cqes =3D 0;
+}
+
+/*
+ * Wait for about two thirds of the outstanding commands to complete, or=
 0 if
+ * that is too short to poll.
+ */
+static u32 nvme_adaptive_period(struct nvme_queue *nvmeq)
+{
+	/* a stale tail, or a head moved by a timeout drain, skews one period *=
/
+	int outstanding =3D data_race(nvmeq->sq_tail) - data_race(nvmeq->cq_hea=
d);
+	u64 period;
+
+	if (outstanding < 0)
+		outstanding +=3D nvmeq->q_depth;
+	period =3D div_u64((u64)outstanding * nvmeq->adaptive.irq_ns *
+			 NVME_ADAPTIVE_DRAIN_PCT, 100);
+	if (period < max(NVME_ADAPTIVE_MIN_PERIOD_NS, hrtimer_resolution))
+		return 0;
+	return min_t(u64, period, NVME_ADAPTIVE_MAX_PERIOD_NS);
+}
+
+static int nvme_adaptive_poll(struct irq_poll_timer *ipt, int budget,
+			      bool *done)
+{
+	struct nvme_queue *nvmeq =3D
+		container_of(ipt, struct nvme_queue, adaptive.ipt);
+	struct nvme_adaptive *ad =3D &nvmeq->adaptive;
+	DEFINE_IO_COMP_BATCH(iob);
+	unsigned int found;
+
+	/* when disabled, stay under budget so this pass hands back */
+	if (!READ_ONCE(nvmeq->dev->adaptive_irq_poll))
+		budget--;
+
+	/* a timeout may be draining the queue; try again next period */
+	if (!spin_trylock(&nvmeq->cq_poll_lock))
+		return 0;
+
+	found =3D nvme_poll_cq_bounded(nvmeq, &iob, budget);
+	spin_unlock(&nvmeq->cq_poll_lock);
+
+	nvme_pci_complete_batch(&iob);
+	nvme_adaptive_account(ad, found);
+	ad->empty_polls =3D found ? 0 : ad->empty_polls + 1;
+
+	/* stop once the queue would drain before the next poll, or stalls */
+	*done =3D ad->mode =3D=3D NVME_ADAPTIVE_IRQ ||
+		!READ_ONCE(nvmeq->dev->adaptive_irq_poll) ||
+		!test_bit(NVMEQ_ENABLED, &nvmeq->flags) ||
+		nvme_adaptive_period(nvmeq) < ipt->period_ns ||
+		ad->empty_polls >=3D NVME_ADAPTIVE_MAX_EMPTY;
+	return found;
+}
+
+static irqreturn_t nvme_adaptive_irq(int irq, void *data)
+{
+	struct nvme_queue *nvmeq =3D data;
+	DEFINE_IO_COMP_BATCH(iob);
+	unsigned int found;
+	u32 period;
+
+	found =3D nvme_poll_cq(nvmeq, &iob);
+	if (!found)
+		return IRQ_NONE;
+
+	nvme_pci_complete_batch(&iob);
+	if (!READ_ONCE(nvmeq->dev->adaptive_irq_poll))
+		return IRQ_HANDLED;
+
+	nvme_adaptive_account(&nvmeq->adaptive, found);
+	if (nvmeq->adaptive.mode =3D=3D NVME_ADAPTIVE_IRQ ||
+	    !test_bit(NVMEQ_ENABLED, &nvmeq->flags))
+		return IRQ_HANDLED;
+
+	period =3D nvme_adaptive_period(nvmeq);
+	if (!period)
+		return IRQ_HANDLED;
+
+	/* time a trial from its first handoff, not from the interrupts before =
*/
+	if (nvmeq->adaptive.mode =3D=3D NVME_ADAPTIVE_TRIAL &&
+	    !nvmeq->adaptive.trial_started) {
+		nvmeq->adaptive.trial_started =3D true;
+		nvmeq->adaptive.sample_start =3D ktime_get_ns();
+		nvmeq->adaptive.sample_cqes =3D 0;
+	}
+
+	nvmeq->adaptive.empty_polls =3D 0;
+	irq_poll_timer_start(&nvmeq->adaptive.ipt, period);
+	return IRQ_HANDLED;
+}
+
+/* Each I/O queue needs its own MSI-X vector. */
+static bool nvme_adaptive_supported(struct nvme_dev *dev)
+{
+	return !use_threaded_interrupts && to_pci_dev(dev->dev)->msix_enabled &=
&
+		dev->num_vecs > 1;
+}
+
 static irqreturn_t nvme_irq_check(int irq, void *data)
 {
 	struct nvme_queue *nvmeq =3D data;
@@ -2283,8 +2517,11 @@ static void nvme_suspend_queue(struct nvme_dev *de=
v, unsigned int qid)
 	nvmeq->dev->online_queues--;
 	if (!nvmeq->qid && nvmeq->dev->ctrl.admin_q)
 		nvme_quiesce_admin_queue(&nvmeq->dev->ctrl);
-	if (!test_and_clear_bit(NVMEQ_POLLED, &nvmeq->flags))
+	if (!test_and_clear_bit(NVMEQ_POLLED, &nvmeq->flags)) {
+		if (test_and_clear_bit(NVMEQ_ADAPTIVE, &nvmeq->flags))
+			irq_poll_timer_stop(&nvmeq->adaptive.ipt);
 		pci_free_irq(to_pci_dev(dev->dev), nvmeq->cq_vector, nvmeq);
+	}
 }
=20
 static void nvme_suspend_io_queues(struct nvme_dev *dev)
@@ -2403,14 +2640,31 @@ static int queue_request_irq(struct nvme_queue *n=
vmeq)
 {
 	struct pci_dev *pdev =3D to_pci_dev(nvmeq->dev->dev);
 	int nr =3D nvmeq->dev->ctrl.instance;
+	int irq, ret;
=20
 	if (use_threaded_interrupts) {
 		return pci_request_irq(pdev, nvmeq->cq_vector, nvme_irq_check,
 				nvme_irq, nvmeq, "nvme%dq%d", nr, nvmeq->qid);
-	} else {
+	}
+
+	if (!nvmeq->qid || !nvme_adaptive_supported(nvmeq->dev)) {
 		return pci_request_irq(pdev, nvmeq->cq_vector, nvme_irq,
 				NULL, nvmeq, "nvme%dq%d", nr, nvmeq->qid);
 	}
+
+	irq =3D pci_irq_vector(pdev, nvmeq->cq_vector);
+	if (irq < 0)
+		return irq;
+
+	irq_poll_timer_init(&nvmeq->adaptive.ipt, irq, NVME_ADAPTIVE_BUDGET,
+			    nvme_adaptive_poll);
+	nvme_adaptive_reset(&nvmeq->adaptive);
+
+	ret =3D pci_request_irq(pdev, nvmeq->cq_vector, nvme_adaptive_irq,
+			NULL, nvmeq, "nvme%dq%d", nr, nvmeq->qid);
+	if (!ret)
+		set_bit(NVMEQ_ADAPTIVE, &nvmeq->flags);
+	return ret;
 }
=20
 static void nvme_init_queue(struct nvme_queue *nvmeq, u16 qid)
@@ -3042,6 +3296,33 @@ static ssize_t hmb_store(struct device *dev, struc=
t device_attribute *attr,
 }
 static DEVICE_ATTR_RW(hmb);
=20
+static ssize_t adaptive_irq_poll_show(struct device *dev,
+		struct device_attribute *attr, char *buf)
+{
+	struct nvme_dev *ndev =3D to_nvme_dev(dev_get_drvdata(dev));
+
+	return sysfs_emit(buf, "%d\n", READ_ONCE(ndev->adaptive_irq_poll));
+}
+
+static ssize_t adaptive_irq_poll_store(struct device *dev,
+		struct device_attribute *attr, const char *buf, size_t count)
+{
+	struct nvme_dev *ndev =3D to_nvme_dev(dev_get_drvdata(dev));
+	bool enable;
+	int ret;
+
+	ret =3D kstrtobool(buf, &enable);
+	if (ret)
+		return ret;
+	if (enable && !nvme_adaptive_supported(ndev))
+		return -EOPNOTSUPP;
+
+	/* polling queues hand back to interrupts on their next poll */
+	WRITE_ONCE(ndev->adaptive_irq_poll, enable);
+	return count;
+}
+static DEVICE_ATTR_RW(adaptive_irq_poll);
+
 static umode_t nvme_pci_attrs_are_visible(struct kobject *kobj,
 		struct attribute *a, int n)
 {
@@ -3066,6 +3347,7 @@ static struct attribute *nvme_pci_attrs[] =3D {
 	&dev_attr_cmbloc.attr,
 	&dev_attr_cmbsz.attr,
 	&dev_attr_hmb.attr,
+	&dev_attr_adaptive_irq_poll.attr,
 	NULL,
 };
=20
--=20
2.52.1



