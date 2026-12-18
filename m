Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E668606A332
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 23:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qLKjoAKD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiP5Sx0+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qQmphiXxR+zyHmoGutq7XAek27j/cPfRk3X1SiBed3o=; b=qLKjoAKDdjXQLsiEExNsSl2tM2
	SRWLl/xf0eH9/2/nb5WM4wtRhHv+Ha/KCRqHUeDT4enTyvLCtK6SFks9XHa1woX1msHXCzUyTVbex
	qjv0ECl1J8pFW3mQoD53MXPlVz9lXZQbBHbSwk1mI0lneFJNqsoBhWYCJ5fKTiaITalOEpmSTUamH
	NIq510ryNY2AdmyS72xLgETWVbXyHc6uDp+RxBO1/mON1hvsIjiDdSPyW/ZkQzv3P9kCKLWFOfrhm
	QUfV3KLczKUw+xkEkBPEUZLTGhzWOT97yFYdJDeqifax5noT0k45RMI0Efrr638xaMzB4x9vC/Lia
	7y4kFi6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xehOo-00000003mWn-3Ojx;
	Fri, 18 Dec 2026 23:30:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xehOm-00000003mWh-2upA
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 23:30:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AB4ED45316;
	Fri, 18 Dec 2026 23:30:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8CC1F000DA;
	Fri, 18 Dec 2026 23:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636603;
	bh=qQmphiXxR+zyHmoGutq7XAek27j/cPfRk3X1SiBed3o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YiP5Sx0+78Vn40yrPBP/YTWGrgEuWrkSauGrZ7Ctuu78CPhhtHTQ50w6eMY4Qp35N
	 sGajPf5k6NCLC3r02R/KBhEUkOsH7S0LjOeqpocF9H4icMs+BBT0IoqYBOe47NT0vQ
	 06alX8qXSIYxBGIYD+biDfFtAQc6cly9gOzeuofcp4WU2T/lOD123T34O22rwOkY5Q
	 MsBnXta1E7vl8Z+YeKkb4FPNpP9uXMCEpUxhqQ5J7muD4epyS3y9HqHZYCvp5H1Sg/
	 Qw1TztZ4E4HrYXZUjRDZZvFQSx8lcnYzcD8YpkR1jqHdOafLKnCW8jFxnOazFq7ogI
	 kPqOAzeC160LA==
Date: Fri, 18 Dec 2026 16:30:01 -0700
From: Keith Busch <kbusch@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Keith Busch <kbusch@meta.com>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH v2 04/11] block: split bios to the integrity segment limit
Message-ID: <ayXB-W6RC2ILUdYN@kbusch-mbp>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-5-kbusch@meta.com>
 <sashiko-outbox-275738@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-275738@kernel.org>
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > +	if (segs <= max_segs)
> > +		return UINT_MAX;
> > +	return min_t(u64, (u64)(bytes / bi->metadata_size) << bi->interval_exp,
> > +		     UINT_MAX);
> > +}
> 
> [Severity: Medium]
> Can rounding bytes down by bi->metadata_size here cause a torn I/O when a
> segment boundary falls mid-tuple?

Segment boundaries are powers of two, so this needs a metadata size that
isn't one. I don't think we can accomodate one that isn't for a lot
reasons.

> bip_count_segs() splits multi-page integrity bio_vecs at seg_boundary_mask
> and max_segment_size boundaries, which bvec_from_pages() and
> bio_integrity_alloc_buf() do not enforce.  On a queue such as ublk configured
> with max_integrity_segments = 1, seg_boundary_mask = PAGE_SIZE - 1, and
> metadata_size = 24, a multi-page metadata buffer splits at the first page
> boundary: the first pass rounds 4096 down to 4080 bytes (170 sectors) and
> bio_submit_split() submits that prefix to hardware.

That I/O can't be done correctly at all. In this example the tuple at
4080 spans the page boundary, so it needs two segments no matter where
we split, and the queue only allows one.

Before this series the request went out anyway, over the driver's
limit: drivers mapping through blk_rq_map_integrity_sg() hit its
BUG_ON, and nvme-pci mapped only the first vector, so the device
transferred metadata past the end of it. Failing the bio instead
leaves the range undefined, like any multi-bio write that errors
partway.

