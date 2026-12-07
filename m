Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F076A606A682
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 21:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GAgYI4q0;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Tq3katfp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IBCXmxc/NxjyZuHG1vKUfKc1gpt3F1+KMhXHhFjeJzM=; b=GAgYI4q067LLWZbyQToG28EQiW
	R0VjJ50LCrsNYOnFEQqg/0NVg0RWyWz235d6e8fdfQVZq/W7IrjVNoZ9XoSFsWONFcfa7fFyEfsNU
	WnPggtzHS6+4R1F9WvPF+FL0yjvh/AxEq7fgBXcpCSTgHh1MiFFjS6K5z9E4mKT+7ww7E6FgqORaa
	oEPw8ytsP87uIbrnzCbmyxHSImbpCjGFFLYfymP4VBvpvj/6tajaov/6kVvnc1+75Ani7cdOxeoD/
	ENFPg2hdOHAe0S8uufbLVVpPICrbRyawzfYHsaA69eX00dLdFWVDrRObT8VtT7KOhFho5TOYNztD3
	YGXWacCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagdm-00000007XPW-2PTC;
	Mon, 07 Dec 2026 21:52:58 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagdk-00000007XOF-0Dt8
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 21:52:57 +0000
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWG1n847539
	for <linux-nvme@lists.infradead.org>; Mon, 7 Dec 2026 13:52:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=IBCXmxc/NxjyZuHG1vKUfKc1gpt3F1+KMhXHh
	FjeJzM=; b=Tq3katfpUFVRfW3XpRHIanVFVrUkUdPMIS5v8rECMoJKcfzkXm65y
	RTXEdSenQSE2Jp15KaCwdvB+bolHHZ4lNJZ/mBFjX5gLBrNZ9j0etJQcT3xZZvO7
	yrVw/A45sGyj7/SQ4zsoU2Te7dzj5O/Rl600jkmNYBVQaI0OuNKsYXawXflUbJdZ
	ijlcCkmkPKtwDBYnJMWsk8Cmw7yplnlbeqFHxZCc0K0qFza0tBei4sleiCQ+mZ7c
	Hz/YeX/tgwBIVnkBfSatd36rN4FvhNQHy3yVuMe+4jv5XQKC2e41L/BfMOSkJ3ma
	GDdz9MIcm+SltlJisdTtLDkS2KNtfzmKQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd58a8xp0-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 07 Dec 2026 13:52:55 -0800 (PST)
Received: from twshared39890.34.frc3.facebook.com (2620:10d:c0a8:1c::1b) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 21:52:52 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id D06F0304BC5B0; Mon,  7 Dec 2026 13:52:34 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>
CC: <linux-kernel@vger.kernel.org>, <hch@lst.de>, <tglx@kernel.org>,
        <changfengnan@bytedance.com>, Keith Busch <kbusch@kernel.org>
Subject: [PATCH 2/4] lib/irq_poll: add timer driven interrupt polling
Date: Mon, 7 Dec 2026 13:52:18 -0800
Message-ID: <20261207215220.2842115-3-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261207215220.2842115-1-kbusch@meta.com>
References: <20261207215220.2842115-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX8/FjFcbgisPO
 wrBFIi+ZD3UJ/rMk0j8Q9az+zBhWE7aw6hmXL08BMjtbCflGudA5gumUFqO/bvfo4XUxyFVKLOs
 qDY+zEsrvJ5vlM1vsKXxp/euO9QAdxlBu9uk5hvCU0tULRuGOJUfabuMc6QgW7lBdYDEOmqsNfp
 3ycUsk3/QViOmgWzpg7I0SSMRKaZ4RL6oyMqbOTLFcKFwVogJJwDT0/Pb+uPKOlRTXL6KYovFeK
 N0B0qJ3Svyztm+wu92jj0ZhTYjIZba0kScKcPBF6vEK2uQnGnIFFh7f9AWyCr/TgSKVF7mL+8X5
 4q2jGFP6jrtK7A5ALXWNbDW/otdf+nP8bBMTRG5paO1ip92pr0YPbZTkP5cr10UGGmBeSehAeGg
 PAKL9yAubXu0+WB05JPNxNfomIPCoxd+O9ZV3SC0uWN4Mt2Jhuu6gxeZJ675iAcZAphRlgfXWr8
 JfBF0hzoLgDkYPixIwQ==
X-Proofpoint-ORIG-GUID: ogm5g1MBrUdQRh7c4cFwGyebiXep_mFN
X-Proofpoint-GUID: ogm5g1MBrUdQRh7c4cFwGyebiXep_mFN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfXziGUnUgwvsEk
 j094qfdSx8FHy7qhFhky7O0z734FNIMJ6Uwzgr/8gkBw1Kpm+t9LuOadixA1XvuO4oy58aagXYl
 BH9Eb8oXzvo9xU1u6SKZjmd6uyHX98g=
X-Authority-Analysis: v=2.4 cv=A5f5rKWG c=1 sm=1 tr=0 ts=6b172ab7 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=U_y8lYiYyhHBU5rMqhb2:22 a=VwQbUJbxAAAA:8 a=CJDXbXiJGSXbp4RTwtQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_135256_153066_5074DC86 
X-CRM114-Status: GOOD (  18.85  )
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

Add irq_poll_timer, which lets an interrupt handler switch its source to
polling: the interrupt is masked without flushing, an hrtimer schedules
the poll function, and the interrupt is re-enabled when the poll
function reports it is done. Drivers keep only the policy of when to
poll.

Based on work by Fengnan Chang.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 include/linux/irq_poll.h |  25 +++++++++
 lib/irq_poll.c           | 114 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 139 insertions(+)

diff --git a/include/linux/irq_poll.h b/include/linux/irq_poll.h
index 16aaeccb65cbd..db9828d090f83 100644
--- a/include/linux/irq_poll.h
+++ b/include/linux/irq_poll.h
@@ -2,6 +2,8 @@
 #ifndef IRQ_POLL_H
 #define IRQ_POLL_H
=20
+#include <linux/hrtimer.h>
+
 struct irq_poll;
 typedef int (irq_poll_fn)(struct irq_poll *, int);
=20
@@ -23,4 +25,27 @@ extern void irq_poll_complete(struct irq_poll *);
 extern void irq_poll_enable(struct irq_poll *);
 extern void irq_poll_disable(struct irq_poll *);
=20
+struct irq_poll_timer;
+typedef int (irq_poll_timer_fn)(struct irq_poll_timer *, int budget,
+				bool *done);
+
+/*
+ * Timer driven polling of an interrupt source: the interrupt is masked =
and
+ * the poll function runs every period, or again right away when it used=
 its
+ * full budget, until it reports @done.
+ */
+struct irq_poll_timer {
+	struct irq_poll		iop;
+	struct hrtimer		timer;
+	irq_poll_timer_fn	*poll;
+	unsigned long		flags;
+	unsigned int		irq;
+	u32			period_ns;
+};
+
+extern void irq_poll_timer_init(struct irq_poll_timer *ipt, unsigned int=
 irq,
+				int weight, irq_poll_timer_fn *poll_fn);
+extern void irq_poll_timer_start(struct irq_poll_timer *ipt, u32 period_=
ns);
+extern void irq_poll_timer_stop(struct irq_poll_timer *ipt);
+
 #endif
diff --git a/lib/irq_poll.c b/lib/irq_poll.c
index 08b242bbdbdf2..fd54b1fb3061f 100644
--- a/lib/irq_poll.c
+++ b/lib/irq_poll.c
@@ -185,6 +185,120 @@ void irq_poll_init(struct irq_poll *iop, int weight=
, irq_poll_fn *poll_fn)
 }
 EXPORT_SYMBOL(irq_poll_init);
=20
+enum {
+	IRQ_POLL_TIMER_POLLING	=3D 0,
+};
+
+static enum hrtimer_restart irq_poll_timer_expire(struct hrtimer *timer)
+{
+	struct irq_poll_timer *ipt =3D
+		container_of(timer, struct irq_poll_timer, timer);
+
+	/*
+	 * Only the poller's exit and irq_poll_timer_stop() cancel the timer,
+	 * so a restart can never race with the next irq_poll_timer_start().
+	 */
+	irq_poll_sched(&ipt->iop);
+	hrtimer_forward_now(timer, ns_to_ktime(ipt->period_ns));
+	return HRTIMER_RESTART;
+}
+
+static int irq_poll_timer_run(struct irq_poll *iop, int budget)
+{
+	struct irq_poll_timer *ipt =3D
+		container_of(iop, struct irq_poll_timer, iop);
+	bool done =3D false;
+	int work =3D 0;
+
+	if (!test_bit(IRQ_POLL_TIMER_POLLING, &ipt->flags))
+		goto complete;
+
+	work =3D ipt->poll(ipt, budget, &done);
+	/* irq_poll still owns @iop and runs it again */
+	if (work >=3D budget)
+		return work;
+
+	if (done) {
+		/* the poll function's accesses must precede the handoff */
+		smp_mb__before_atomic();
+		clear_bit(IRQ_POLL_TIMER_POLLING, &ipt->flags);
+		hrtimer_cancel(&ipt->timer);
+		enable_irq(ipt->irq);
+	}
+complete:
+	/* release SCHED last so irq_poll_timer_stop() can wait on it */
+	irq_poll_complete(iop);
+	return work;
+}
+
+/**
+ * irq_poll_timer_init - Initialize a timer driven interrupt poller
+ * @ipt:       The irq_poll_timer to initialize
+ * @irq:       The interrupt that @poll_fn services
+ * @weight:    The completion budget per poll
+ * @poll_fn:   The poll function
+ *
+ * Description:
+ *     @poll_fn returns the work it did, and sets @done to switch back t=
o
+ *     interrupts. @done is only honored when less than the budget was u=
sed.
+ *     Polling masks the whole interrupt, so it must not be shared, and =
its
+ *     irqchip must mask and unmask from atomic context without a bus lo=
ck.
+ **/
+void irq_poll_timer_init(struct irq_poll_timer *ipt, unsigned int irq,
+			 int weight, irq_poll_timer_fn *poll_fn)
+{
+	irq_poll_init(&ipt->iop, weight, irq_poll_timer_run);
+	hrtimer_setup(&ipt->timer, irq_poll_timer_expire, CLOCK_MONOTONIC,
+		      HRTIMER_MODE_REL_PINNED_HARD);
+	ipt->poll =3D poll_fn;
+	ipt->flags =3D 0;
+	ipt->irq =3D irq;
+}
+EXPORT_SYMBOL_GPL(irq_poll_timer_init);
+
+/**
+ * irq_poll_timer_start - Switch an interrupt to timer driven polling
+ * @ipt:       The irq_poll_timer
+ * @period_ns: Time between polls until the poll function reports done
+ *
+ * Description:
+ *     Must be called from the handler of the interrupt @ipt services. T=
he
+ *     interrupt stays disabled until the poll function reports done.
+ *     @period_ns must not be zero. Does nothing if @ipt is already poll=
ing.
+ **/
+void irq_poll_timer_start(struct irq_poll_timer *ipt, u32 period_ns)
+{
+	if (test_and_set_bit(IRQ_POLL_TIMER_POLLING, &ipt->flags))
+		return;
+	ipt->period_ns =3D period_ns;
+	disable_irq_noflush(ipt->irq);
+	hrtimer_start(&ipt->timer, ns_to_ktime(ipt->period_ns),
+		      HRTIMER_MODE_REL_PINNED_HARD);
+}
+EXPORT_SYMBOL_GPL(irq_poll_timer_start);
+
+/**
+ * irq_poll_timer_stop - Return an interrupt to interrupt driven mode
+ * @ipt:      The irq_poll_timer
+ *
+ * Description:
+ *     Waits for the handler and any running poll function, and leaves t=
he
+ *     interrupt enabled unless the caller has disabled it. The handler =
may
+ *     start polling again afterwards unless the caller prevents it. May=
 sleep.
+ **/
+void irq_poll_timer_stop(struct irq_poll_timer *ipt)
+{
+	disable_irq(ipt->irq);
+	irq_poll_disable(&ipt->iop);
+	hrtimer_cancel(&ipt->timer);
+	/* a poller that used its full budget may still hold the disable */
+	if (test_and_clear_bit(IRQ_POLL_TIMER_POLLING, &ipt->flags))
+		enable_irq(ipt->irq);
+	irq_poll_enable(&ipt->iop);
+	enable_irq(ipt->irq);
+}
+EXPORT_SYMBOL_GPL(irq_poll_timer_stop);
+
 static int irq_poll_cpu_dead(unsigned int cpu)
 {
 	/*
--=20
2.52.1



