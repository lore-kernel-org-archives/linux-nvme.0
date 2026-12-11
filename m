Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BDE606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 03:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZLO49RxS;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=noSVASdX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Subject:From:To:Mime-Version:Message-Id:
	Date:Cc:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7bZUzLFnwJY7ouoSvF6BRNb1PQ42J0kG0FpzXDPUHA4=; b=ZLO49RxSf+3XR8
	PPx3meCQWi2uWp5Hi7GpdMWuRwXDKmYTGSdL+37amEmgDNX1FoFYu+L9+/jOllUTFNOXQLIP3LSWi
	Tb5hdTv+YJ5S6AapThGT0Vs2dc3YFnbISctbMIRax1OA9NnY/LZHzg4WFpbuOw0HLppLmQDZH4crD
	yfBEhwIGs8zIPUgmGOst/EwDsASpFP9a31FL3h5JoJSjf74JaaMDhx3mqzPgbHJnONktWU1CewACt
	ta4Wxny6TsmK3HUsMOhskiVAMcVipV0TjI6P35TAcPCR35XmHBadtCtdsdwOqzpbyrRNHqta4KOCh
	ThDFVxJIRfIpQgYD1lFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrmQ-0000000HE4l-0NBC;
	Fri, 11 Dec 2026 03:58:46 +0000
Received: from va-1-115.ptr.blmpb.com ([209.127.230.115])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrmM-0000000HE2k-1tlp
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 03:58:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796961513; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=7bZUzLFnwJY7ouoSvF6BRNb1PQ42J0kG0FpzXDPUHA4=;
 b=noSVASdXDFHX3+GA0XDlBm9Zu9oNdcc1hkNoXv6TPNF4t8Qa1elYglVxP0+RjVSemkMI1G
 UH4/C8wfIaUurS4GhQIXpwsdhBqJaryWyIIFbovjySA8+/gUkzjh0JePLO5jn2I3e/jSC6
 7x5UMQB0/Mqf0bs2iLiJeGbDRUs07n6ClNy5EjddsYbfDG8pGSd8AgKeDr6tf6shhxjnmV
 Hfrb8xhgd+JhxW/BepB/FiSaM3N5bEK8lPhe8/rLDdKzmE1kjRsK8qvUF2Ju1D5QMHpdfV
 4+KKZzHisY2dFc1RMvJ9h1p5IdG43GHOOyvTLt/KoHckqjT6bJhacOdqDsw68A==
Cc: "Keith Busch" <kbusch@meta.com>, <linux-nvme@lists.infradead.org>, 
	<linux-kernel@vger.kernel.org>, <hch@lst.de>, <tglx@kernel.org>
Date: Fri, 11 Dec 2026 03:58:20 +0000
Message-Id: <20261211035820.485938-1-changfengnan@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
To: "Keith Busch" <kbusch@kernel.org>
From: "Fengnan Chang" <changfengnan@bytedance.com>
Subject: Re: [PATCH 0/4] timer driven interrupt polling
In-Reply-To: <ad25df5d-cb29-4a2d-a6df-b10e8820476b@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b1b74e8+e8b679+lists.infradead.org+changfengnan@bytedance.com>
References: <20261207215220.2842115-1-kbusch@meta.com> <147571f2-7194-4390-9f1a-2fe78900fe30@bytedance.com> <axgmCxYxjTkTOa62@kbusch-mbp> <ad25df5d-cb29-4a2d-a6df-b10e8820476b@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.39.5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_195842_567311_644A8C74 
X-CRM114-Status: GOOD (  11.25  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:18:37PM +0800, Fengnan wrote:
> These tests should take about 3-4 days to complete.
> We can review them together once they're done.

Hi Keith,

The tests have finished. We built both your 2026-12-07 4-patch series
and an alternative policy (SIMPLE-v2) on the same kernel base
(v7.4-rc4 + disable_irq_noflush + PCI/MSI irq_mask_noflush, identical
.config), and ran a matched test suite across 5 physical servers
(Intel and AMD, PCIe Gen4/Gen5, TLC/QLC, 14 NVMe SSD models, 1,821
matched four-pass ON-OFF-OFF-ON cases -> 1,723 common stable pairs,
plus 60x live toggle and 6x nvme-reset stress tests; 0 errors and 0
kernel warnings on both).

Could you take a look at the data and our proposed next step below?

1. Policy Logic Summary
-----------------------
- Your 2026-12-07 RFC:
  Measures 1-second wall-clock irq_ns and tracks in-flight outstanding
  IOs, dynamically setting period = clamp(66% * outstanding * irq_ns,
  10us, max), and re-checks the period after draining completions in
  nvme_irq_poll(). Exits on empty CQ or when the post-drain period
  drops below 10us.

- SIMPLE-v2:
  Uses a fixed 10us poll period and measures wall-clock ns/IO every
  8,192 completions (no clock read or division per IO). When ns <= 10us
  (>= 100k IOPS), it runs a 1-window trial and only promotes to steady
  POLL after two confirmed wins (>= 3.1% faster than IRQ), with
  exponential cooldown (0.25s..8s) on failed trials. It exits early on
  2 consecutive empty polls, a clock-free 64-poll (~0.64ms) check
  (polls * 10us > cqes * irq_ns), or an 8,192-IO regression, and
  re-verifies on an 8s refresh or 2x speedup (ns < poll_ns / 2).

2. Key Hardware Results (1,723 Common Stable Pairs)
---------------------------------------------------
Overall:
- Win/loss (>= 2pp): SIMPLE-v2 293 vs 97 (3.0x overall); restricted to
  runs where at least one side actually polled (>= 100 poll softirqs):
  258 vs 70 (3.7x). Excluding Host-E single-drive (whose OFF baseline
  shifted between reboots), SIMPLE-v2 still leads 250 vs 94 (2.7x), and
  on Host-E's 3-drive matrix where OFF baselines matched, SIMPLE-v2 won
  21 vs 3.
- Active workloads (>= +5% on either side, n=319): SIMPLE-v2 +22.24% vs
  +13.25% (+9.0pp); >= +10% coverage: 248 vs 131 cases (1.9x).
- Open-loop tail latency (92 non-QLC-write rate-limited, Poisson, and
  cold cases): p99 > +10us occurred on 1 case for SIMPLE-v2 (max
  +21.6us) vs 9 cases for your patch (max +64.0us); p99.9 > +10us was
  3 vs 21.
- Sudden load drop (QD64 -> QD1 on Host-B): your patch dropped -9.1%
  (p99 +37.5us) due to the 1s averaging lag, while SIMPLE-v2 stayed
  flat (-0.7%, p99 +0.3us).

Splitting all 1,723 pairs by actual polling engagement shows where each
policy is stronger:
- Entry gate (127 cases where only SIMPLE-v2 stayed in polling: +20.57%
  vs +0.06%):
  The 66% * outstanding * irq_ns >= 10us gate plus the post-drain
  period re-check kept polling off on fast Gen5/TLC random writes
  (+30%..+47% on SIMPLE-v2 vs ~0%), bursts, and many multi-drive cases.
  Conversely, on 5 slower-drive high-QD cases only your patch entered
  steady polling (+12.51% vs +2.61%), because fixed 10us reaped too few
  completions per wakeup to clear SIMPLE-v2's 3.1% trial margin.
- Dynamic period (133 cases where both stayed in steady polling with
  valid local APIC timer period estimates):
  * 10-20us (39 cases, fast Gen5 reads): fixed 10us wins 20 vs 2
    (+31.79% vs +28.92%).
  * 20-55us (58 cases): your dynamic period wins 29 vs 19. On heavily
    contended shared-CPU runs (6-8 jobs on 1 core), your 25-90us
    periods beat fixed 10us (+33.01% vs +30.89%, 8 wins to 2) while
    cutting CPU busy% by 5-7pp.
  * > 55us (34 cases): saves CPU on slower drives, but starts holding
    back fast Gen5 single-queue throughput (e.g. Host-C Gen5 read
    QD128: ~71us period lowered CPU busy 99% -> 80% but capped IOPS
    gain at +18.4% vs +41.2% on SIMPLE-v2).

3. Full Data, Patches, and Docs (Comment Access Enabled)
--------------------------------------------------------
All patches (including shared prerequisites), paired CSVs, raw per-pass
JSONL, fio recipes, and analysis scripts are here; comments are enabled
on the folder and docs:

- Root folder:
  https://drive.google.com/drive/folders/1rmHclB6vc_99hRuyjPCvVGzSIsi92997
- Benchmark summary report (start here):
  https://docs.google.com/document/d/1STHkVSxm4IPIcgmtOfqnr4sXxb7Yjsm9dxzwX0T3C3Q/edit
- SIMPLE-v2 design & validation doc (state machine, pseudocode, sim + HW):
  https://docs.google.com/document/d/1Ln-fJ8-xJDJ7KWRuHPKkYH2aa-S-wHmDXxD5lA7PnWU/edit
- Comparison & tuning spreadsheet (charts, 14-model breakdown, 5-group
  analysis, all 1,821 paired rows with exact fio params):
  https://docs.google.com/spreadsheets/d/1OBVWdZJk1lhBeYNAwhNyVbZz5Vp51GkIh3MIK-5nFV8/edit

4. Proposed Next Step
---------------------
The two designs complement each other well: SIMPLE-v2 handles entry,
fast exit, and open-loop tail latency much better, while your dynamic
period wins once steady polling is established on busy shared CPUs.

We suggest building on SIMPLE-v2 by adding dynamic poll-period scaling
on top of it, and then running another round of hardware tests:
- Keep IRQ and TRIAL fixed at 10us (preserving broad entry coverage and
  low open-loop tail latency, without the post-drain period re-check).
- Once promoted into steady POLL, allow the poll period to adapt within
  a bounded range (e.g. 10-50us, avoiding >55-80us starvation on fast
  Gen5 drives), and check the 64-poll early exit against the active
  period (polls * cur_period_ns > cqes * irq_ns).

Let me know what you think of the results and this direction before we
implement and test the combined version.

Thanks,
Fengnan

