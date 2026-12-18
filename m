Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796EB606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 20:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d6FidF4+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO0huJWR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YZOWa+Wv+ZtE6BAttC7DSf161jwBh6OsqAXrvHBeLLw=; b=d6FidF4+od6zBgLFSWKNiaFVEE
	0APQs1ioMMvuXZhDnCV0RAt/IDH4I9vLm2oAWwsR53LasITgI0rrHTjVDiyn9aErlD0sDf7+c9mao
	hBD03Nrh5NNHZ/LPDXa3QIVyZPIiZ3scsPXsuwJ0c8R4d9X8zn1AWU4LO5w5ANwEjH1BqrTXNb5iN
	0E4h6a8AugXWXTu3JzDbeVqiVF17yWxl0haYLMj3JaPHoA4YzM1pjgw1Etsx1ELU2M7zOzJgJoIXZ
	mokZGiFNNeeSEXfu6SeF7blCMKgYHeaDSF8t41iriPCJlqvapMFTIkDPCM8uXHebekPsoqcOvPJhI
	+Z86cjZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeID-00000003bIO-09Gy;
	Fri, 18 Dec 2026 20:11:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeIC-00000003bIG-06DH
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 20:11:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 80F4843DBB;
	Fri, 18 Dec 2026 20:11:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47BC11F000DD;
	Fri, 18 Dec 2026 20:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624663;
	bh=YZOWa+Wv+ZtE6BAttC7DSf161jwBh6OsqAXrvHBeLLw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TO0huJWRi1eq9g/Fp8KHO2sZ79IFsfjtCiujBvSvAkztPtrGbU8Ai3B+RjPSHssNj
	 T5d/2EPuonwtYW3HKp0fdoUQykjUrOAM0v4TwnyV59Br+DPRvH2hLRlDjGF2voHrlq
	 64yNeszAhKrY0J5N7NNUapYOUb46NV0cZTs5ft4Ud8r0nq70VWnFcfNdtPHYhjqEb+
	 8npTONQsEX/liFBx6dCH4BMptZPUYs0LSFf3lcv80fAS2fTBqV7IackaAe+AwYmsMH
	 Rh/nzgJz1EzaGLM0gcMnDoxViV16oS66UHf5znX4RvDCADywO2Zy04AM72YRT6Jll/
	 WDsnBcWaBW64Q==
Date: Fri, 18 Dec 2026 13:11:01 -0700
From: Keith Busch <kbusch@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Keith Busch <kbusch@meta.com>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH v2 06/11] block: remove blk_rq_count_integrity_sg
Message-ID: <ayWTVXLnAnoLlcC7@kbusch-mbp>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-7-kbusch@meta.com>
 <sashiko-outbox-275707@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-275707@kernel.org>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 04:55:15PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] block: blk_insert_cloned_request() drops cross-bio integrity
>   coalescing
> --
> 
> commit ee75bdf3d8f22b9d59b9fa1266c902f6ba73528d
> Author: Keith Busch <kbusch@kernel.org>
> 
> block: remove blk_rq_count_integrity_sg
> 
> This commit removes blk_rq_count_integrity_sg() and replaces its callers
> in blk_rq_integrity_map_user() and blk_insert_cloned_request() with a
> per-bio helper, bio_integrity_nr_segs(), backed by bip_count_segs().
> 
> > diff --git a/block/blk-mq.c b/block/blk-mq.c
> > index 51eb684a1d176..1d31b52c21196 100644
> > --- a/block/blk-mq.c
> > +++ b/block/blk-mq.c
> > @@ -3356,9 +3356,12 @@ blk_status_t blk_insert_cloned_request(struct request *rq)
> >  	 */
> >  	if (blk_integrity_rq(rq) && rq->bio) {
> >  		unsigned short max_int_segs = queue_max_integrity_segments(q);
> > +		struct bio *bio;
> >  
> > -		rq->nr_integrity_segments =
> > -			blk_rq_count_integrity_sg(rq->q, rq->bio);
> > +		rq->nr_integrity_segments = 0;
> > +		__rq_for_each_bio(bio, rq)
> > +			rq->nr_integrity_segments +=
> > +				bio_integrity_nr_segs(rq->q, bio);
> 
> [Severity: Medium]
> Does summing bio_integrity_nr_segs() per bio regress multi-bio cloned
> requests by dropping cross-bio integrity coalescing?
> 
> blk_rq_count_integrity_sg() coalesced physically contiguous integrity
> vectors across adjacent bios, whereas summing per bio guarantees
> rq->nr_integrity_segments >= 2 on every multi-bio cloned request even
> when blk_map_iter_next() still merges them into one segment.

Everywhere else sums segment counts per bio: bio and request merges add
each bio's segments without coalescing across bios, same as data
segments since eded341c085b. The clone recount was the only place that
coalesced, so the clone now gets the same treatment as the I/O issued
directly.

> On dm-multipath requests with contiguous integrity buffers across bios
> (such as slices of a split user metadata buffer), inflating the count
> above 1 forces per-I/O allocations on drivers whose fast path checks for
> 1 segment, such as nvme_pci_setup_meta_iter() and scsi_alloc_sgtables().

Per the reasoning in eded341c085b, coalescing adjacent bios' integrity
isn't worth the extra tracking.

