Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799CB606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VRyNx0po;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ia2IkzWm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aqry0CD3u1IVojzF4IswsQ306NTSmdQM3dr/8FG7wuE=; b=VRyNx0po7GW2qmLLxtTeXjoDp0
	4eI/zHPIjmfT3e6rurTTFQwtVERfvDuX9gF+Za16lkZqAsVy8xtYt0lEwH9jGSaQSr85JG30uG7hf
	qrGfog6aj/2620uF2Iw+F/LAHzDsFPHq16nPW5MOa5ejFKgVQdvTv45BTAlMfyy/FFwZG9AfHnZKu
	m1IboMcu6hGx7+RKOi8DMO0h8mViZyouch9PALP4NKyVoFM5k7whqAUg/2vg6jOGqZBlJmAcBuz45
	ZSDe0cveb/BcdIl28xBP4buarL+gtmMZfffp5NpE6tOiBCT9thvKS68C8gk0ScXKyikX1c3p6yCYK
	SiDzWclg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxNd-00000009T7M-0N8I;
	Tue, 08 Dec 2026 15:45:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxNV-00000009T6v-3dxl
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 15:45:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9DCBB44D31;
	Tue,  8 Dec 2026 15:45:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469A81F00A04;
	Tue,  8 Dec 2026 15:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744717;
	bh=aqry0CD3u1IVojzF4IswsQ306NTSmdQM3dr/8FG7wuE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ia2IkzWmPH2c6JklG71hhP7y3o9U9jMpu39NMJFLqlva4qotzDlLlZCYDqx8B0qxd
	 HBO74fSvsr832gbGMbddwppdHhVndgIdJuQeI92vd/WzJbf0UdbqvsQFcesVeuwExs
	 Rb6y858byXTSHTepSkzF5ER/YWNv01rf0Gc89bbVu+46TFzxkE7J6+MzpFDRBUapWi
	 ll+yRTAyUyMcooqUJJ6j0kmzymGxuSBxJmuxmL/tyBP6rfgtWo7TyhieFJYwPh9e+S
	 RXNVKFBc7QlwQ54/XhA6/H7suK4k7Yg6dkdtwX/IPPvslSnY3iFrtuORGzcX4CD8MR
	 QFS0jjgkzogvg==
Date: Tue, 8 Dec 2026 08:45:15 -0700
From: Keith Busch <kbusch@kernel.org>
To: Fengnan <changfengnan@bytedance.com>
Cc: Keith Busch <kbusch@meta.com>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, hch@lst.de, tglx@kernel.org
Subject: Re: [PATCH 0/4] timer driven interrupt polling
Message-ID: <axgmCxYxjTkTOa62@kbusch-mbp>
References: <20261207215220.2842115-1-kbusch@meta.com>
 <147571f2-7194-4390-9f1a-2fe78900fe30@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <147571f2-7194-4390-9f1a-2fe78900fe30@bytedance.com>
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:44:15PM +0800, Fengnan wrote:
> I'd like to refine the policy on top of this series and run a full
> head-to-head comparison against your current version. Before doing
> that, could you share your thinking behind two of the policy changes
> in patch 4?
> 
>     1. Dynamic period (66% * outstanding * irq_ns, 10us..1ms) and the
>        post-drain period check in nvme_adaptive_poll():
>        Was the main goal to save CPU at higher QDs and filter out low-QD /
>        rate-limited workloads? 

No, CPU savings wasn't the goal.

I couldn't arrive at a universally better period even on just one drive
under different workloads, so the period is derived rather than a set
value.

I only had one model of drive to experiment with, so the resulting
policy here may have overfit that setup. Thanks for sending your data
over. I'll try to incorporate this information into a better policy.

>        On single-drive qd256 we saw CPU drop from
>        99.9% to 68.5%, which is great for CPU efficiency, but the long
>        ~280us period left most of the throughput gain on the table (+3.4%).
>        And on qd64 writes / 12-drive qd128, re-checking period after
>        draining the CQ seems to either prevent entry or kick queues back to
>        IRQs early (as Sashiko also noted).

The post-drain check is a leftover from when the period was recomputed
on every poll, and I agree it ends polling too early. I'll fix that.
> 
>     2. Re-introducing periodic revalidation every 64 poll windows
>        (NVME_ADAPTIVE_REVALIDATE):
>        We had dropped periodic re-sampling earlier because on multi-drive
>        workloads, a single queue returning to IRQ mode while other queues
>        keep polling tends to measure an uncontended (faster) IRQ baseline
>        and then fail its next trial. Was there a specific workload shift
>        case where you found periodic revalidation necessary?

It exists to refresh irq_ns, which the period is built from. It's also
where backoff gets reset. Without it, a long workload that occasionally
fails POLL will ratchet up the backoff, then only reset after an idle
gap, even if polling wins most of the time. No specific workload shift
motivated it, though, and your point about measuring an uncontended
baseline is a good one. If dropping revalidation works better, backoff
just needs another way to decay, like after some number of successful
poll samples.

