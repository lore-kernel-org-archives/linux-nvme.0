Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05ACD606A31D
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 23:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BRQ+OsNV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Obwnb4EK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IiXB4XruSmL8peOazEJqFStB45u4g2NlmYjlj1c43l8=; b=BRQ+OsNVZNnacc/x+m5yxiAuXT
	Q+6HfwMY4u5kcktW7aq7P3Ssq9pTvKZECtd2kRCznMY/Iu42aG1NLHzFdLps+2xQUDVm4aTuu3QQJ
	rLBnM4oDr1sT8V8PgbnXM5lsae+bHWrfYHHmkqwq2QJOBjSzsVP3WH3kOH6SlQW/dAWg2NhcUxIXY
	k6ALGo69Ys/3sIeqC3+wcZdQbxopDe+tizggnip1vsCrc/0/oPrQEEKjFYa9vuY44jxLeWmTJuXIf
	mlL1U8N3FrI9BP+kN9rCoEv960BdSPzVY1e0qNwYPfD385jt76unYFlRm86StQ0kEMsn8N7NzXxyG
	WZsns1Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xai0f-00000007j0p-1H6w;
	Mon, 07 Dec 2026 23:20:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xai0e-00000007j0i-1Aqb
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 23:20:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0CC9243C35;
	Mon,  7 Dec 2026 23:20:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C664A1F00936;
	Mon,  7 Dec 2026 23:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685639;
	bh=IiXB4XruSmL8peOazEJqFStB45u4g2NlmYjlj1c43l8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Obwnb4EKRixnhxyt0jnzQ01Baid0cq2QtewMk+/AoFyyeWn4RR0WwAtiJt2jr0v8B
	 o1xv+TVarDCrMEFA39E3JtB3pcG0ATBngNNibBIPjryRWOyd0yn6M6bhHQhOgGRdNf
	 TtdVPZfGS1qSdQAhP+6Y6NhWL1zyoHUud2xUmadKt0obD20nNBPSx0AVEbcxdYqfeY
	 gWIVR/ElpJ2iy4ik9lXhAL5LP8HWk92volt8KD+JqcfbbKTY/J04XUkKJSTF0F8J1l
	 PDYqChFOTnI+8rkhfmUx8OXvhfPAy4DLhUbUsiwcxWnSCpvsRw/RbbRQcQ6ywLs+7C
	 3sMknsQHcA8RQ==
Date: Mon, 7 Dec 2026 16:20:38 -0700
From: Keith Busch <kbusch@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Keith Busch <kbusch@meta.com>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH 2/4] lib/irq_poll: add timer driven interrupt polling
Message-ID: <axc_Rj44jI-dHpUH@kbusch-mbp>
References: <20261207215220.2842115-1-kbusch@meta.com>
 <20261207215220.2842115-3-kbusch@meta.com>
 <sashiko-outbox-255301@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-255301@kernel.org>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:35:00PM +0000, sashiko-bot@kernel.org wrote:
> > +void irq_poll_timer_start(struct irq_poll_timer *ipt, u32 period_ns)
> > +{
> > +	if (test_and_set_bit(IRQ_POLL_TIMER_POLLING, &ipt->flags))
> > +		return;
> > +	ipt->period_ns = period_ns;
> > +	disable_irq_noflush(ipt->irq);
> 
> [Severity: High]
> Should this call disable_irq_nosync() instead of disable_irq_noflush()?
> disable_irq_noflush() does not exist in the tree, which breaks builds
> whenever CONFIG_IRQ_POLL is enabled.

The build failure is a false positive: disable_irq_noflush() comes from
the tip tree's irq/msi branch, which this series depends on. I listed
those commits as prerequisite-patch-id's in the cover letter, but that
may not be the best way to communicate it.

I think we need a formal way to tell you which branch a series applies
to. Is there a trailer or convention you'd like submitters to use?

