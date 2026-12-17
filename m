Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FA7606A339
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 17:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p/i9HRMc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAySOM/d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8D7QKjFMbkpx2ua+tVspjxhX+gfyILh2NTpDk7r1J40=; b=p/i9HRMc3/rmvq
	w10wqNSuInCUc3cJAeS/XKorPHydJ/nHbdO4rNaVrF4lt9r+JlSmYw+4HFdhTECZtXQwuPQP+t/eb
	HqsYdYy5umgHxzs58eBEbtM0FLqFxX0LDlFVMk41QXJtsQV7L6FU+Hk7yGPHl4eGxuEo7O1vgw6s1
	82QYcy7xPxIFOMyEfrJfMvJzaAIbUjKRXaRd302zz5z9vUb4fasborPVi1twm/yTL34XhSLY/835H
	CSEbPFYxSC7rycx/OdWuy3A/wh5iY49VADH4xMQopXewz9phSMtBarr8Sp6o4xj6HmN67zfVj8Ayy
	Ru2zy/2ICIH8n77eU4OA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF2B-0000000HWC5-3gdQ;
	Thu, 17 Dec 2026 17:12:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF28-0000000HWBb-2qtZ
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 17:12:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7125545C5D;
	Thu, 17 Dec 2026 17:12:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4509F1F000D9;
	Thu, 17 Dec 2026 17:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527568;
	bh=8D7QKjFMbkpx2ua+tVspjxhX+gfyILh2NTpDk7r1J40=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YAySOM/d+I9fdQkwuMqwZeicJvSmSvBRa++JxvPm/GN9Kd+mDc8DyayuWtfsDcvRB
	 4eCjO/lvIY9gOnfGMZiSH9wV+talYTlzfDDuypxxBMHN2J1lIMk5hZ+7zHHQY4t4dc
	 TE1jBqwp1mkFSVW+db5xyj4iGwn3kkdbkzb9D4e0tT1HJjsToLNbcTJgMtmbJY+YuW
	 iKCEhajvklmL496x0yLwnbvuMy+TzB6zD9A5+Rztt71T4u3dlGwFYoepsML+LrhoiR
	 LhYqj68WNklUVcsC9mWvrEAYIgxnqic51ev1xgQg/a0w19NNg0u55mmOdIpm3rpjbS
	 xI6kNUIcaIzmw==
Message-ID: <sashiko-outbox-275740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/11] blk-mq-dma: coalesce aligned integrity
 mappings
To: "Keith Busch" <kbusch@meta.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261217162413.3308252-12-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-12-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:12:47 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] blk-mq-dma: IOVA total_len mismatch for passthrough
  integrity mappings
- [Medium] blk-mq-dma: unconditional bio walk in
  blk_rq_integrity_gap_mask()
- [Medium] blk-mq-dma: single-segment integrity mappings take
  synchronous IOVA path
- [Medium] blk-mq-dma: blk_rq_integrity_gap_mask() misses
  biovec_phys_mergeable()
--

commit 38761cf98fbc61699113e7488b4d885da062e61a
Author: Keith Busch <kbusch@kernel.org>

blk-mq-dma: coalesce aligned integrity mappings

This commit computes a gap mask for a request's integrity payload from the
cached per-bio gaps and bio boundaries, and removes the exclusion that
prevented integrity mappings from using IOVA coalescing.

> diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
> index d14ef449396ff..064305b9070c1 100644
> --- a/block/blk-mq-dma.c
> +++ b/block/blk-mq-dma.c

[ ... ]

> @@ -199,8 +199,7 @@ static bool blk_dma_map_iter_start(struct request *re=
q, struct device *dma_dev,
>  		return false;
>  	}
> =20
> -	/* the request's gap mask describes the data, not the integrity */
> -	if (!iter->iter.is_integrity && blk_can_dma_map_iova(req, dma_dev) &&
> +	if (blk_can_dma_map_iova(gap_mask, dma_dev) &&
>  	    dma_iova_try_alloc(dma_dev, state, vec.paddr, total_len))
>  		return blk_rq_dma_map_iova(req, dma_dev, state, iter, &vec);
>  	memset(state, 0, sizeof(*state));

[Severity: Critical]
Can enabling the IOVA path for integrity mappings cause out-of-bounds IOMMU
mappings or DMA past the metadata buffer on NVMe passthrough requests?

blk_rq_integrity_dma_map_iter_start() computes total_len via
bio_integrity_bytes(&req->q->limits.integrity, blk_rq_sectors(req)), while
nvme_map_user_request() maps an arbitrary meta_len via
blk_rq_integrity_map_user() (reachable without CAP_SYS_ADMIN).

When meta_len exceeds total_len, blk_rq_dma_map_iova() links all bytes in
bip->bip_iter past the allocated IOVA range, and nvme_unmap_metadata() only
unlinks iter.len (total_len), leaking those PTEs after the user pages are
unpinned.

When meta_len is smaller than total_len, nvme_pci_setup_meta_iter() programs
an SGL of length total_len, which can DMA past a bounce-copied kmalloc
buffer from bio_integrity_copy_user() into adjacent slab memory and trigger
WARN_ON(unmapped !=3D size) in dma_iova_unlink().

If total_len is zero with a non-zero meta_len (for example when data_len is
smaller than one integrity interval), dma_iova_try_alloc() hits
WARN_ON_ONCE(!size).

Summing bip->bip_iter.bi_size across the request's integrity bios instead of
calling bio_integrity_bytes() would match the length actually linked.

[Severity: Medium]
Should single-segment integrity mappings skip the IOVA path here?

For a single-segment integrity payload, bip_gap_bit is 0 so gap_mask is 0
and blk_can_dma_map_iova() returns true.  Single-segment NVME_REQ_USERCMD
requests (via nvme_pci_metadata_use_sgls()) and multi-bvec contiguous
fallbacks from nvme_pci_setup_meta_mptr() now take dma_iova_try_alloc().

On IOMMU domains with deferred IOTLB flushing (IOMMU_DOMAIN_DMA_FQ),
dma_iova_unlink() forces a synchronous iommu_iotlb_sync() on every
completion instead of using __iommu_dma_unmap()'s deferred fq_domain path,
with no coalescing benefit.

Checking whether any segments remain after the initial blk_map_iter_next()
before entering the IOVA path would preserve direct mapping for
single-segment payloads.

[ ... ]

> @@ -321,6 +321,38 @@ int __blk_rq_map_sg(struct request *rq, struct scatt=
erlist *sglist,
>  EXPORT_SYMBOL(__blk_rq_map_sg);
> =20
>  #ifdef CONFIG_BLK_DEV_INTEGRITY
> +/*
> + * Gap mask of the integrity payload from the gaps cached within each bi=
o's
> + * payload and the boundaries between them.
> + */
> +static unsigned long blk_rq_integrity_gap_mask(struct request *req)
> +{
> +	struct bio_integrity_payload *prev =3D NULL;
> +	unsigned int gap_bit =3D 0;
> +	struct bio *bio;
> +
> +	__rq_for_each_bio(bio, req) {
> +		struct bio_integrity_payload *bip =3D bio_integrity(bio);
> +		struct bio_vec bv;
> +
> +		if (!bip)
> +			break;
> +		/* gaps are only cached along with the segment count */
> +		if (WARN_ON_ONCE(!bip->bip_nr_segs))
> +			return ~0UL;
> +		gap_bit =3D min_not_zero(gap_bit, (unsigned int)bip->bip_gap_bit);
> +		if (prev) {
> +			bv =3D mp_bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
> +			gap_bit =3D min_not_zero(gap_bit,
> +					(unsigned int)prev->bip_tail_bit);
> +			gap_bit =3D min_not_zero(gap_bit,
> +					(unsigned int)ffs(bv.bv_offset));
> +		}
> +		prev =3D bip;
> +	}
> +	return ~(((1UL << gap_bit) >> 1) - 1);
> +}

[Severity: Medium]
Does folding prev->bip_tail_bit and ffs(bv.bv_offset) unconditionally here
defeat IOVA coalescing when adjacent integrity bios are physically
contiguous?

blk_map_iter_next() merges physically contiguous integrity vectors across
bio boundaries via biovec_phys_mergeable(), just as bio_seg_gap() guards
data boundary gaps with !biovec_phys_mergeable().

When adjacent bios in a merged request share physically contiguous integrity
pages at a sub-page offset (such as user metadata spanning multiple extents=
),
this reports a sub-page gap that gets merged away, forcing
nvme_pci_setup_meta_iter() onto a descriptor-pool SGL and separate mappings.

[ ... ]

> @@ -358,7 +390,8 @@ bool blk_rq_integrity_dma_map_iter_start(struct reque=
st *req,
>  		.bvecs =3D bio_integrity(bio)->bip_vec,
>  		.is_integrity =3D true,
>  	};
> -	return blk_dma_map_iter_start(req, dma_dev, state, iter, len);
> +	return blk_dma_map_iter_start(req, dma_dev, state, iter, len,
> +				      blk_rq_integrity_gap_mask(req));
>  }

[Severity: Medium]
Can calling blk_rq_integrity_gap_mask() unconditionally here add an
unnecessary bio walk on the submission hot path?

On non-IOMMU or iommu.passthrough=3D1 hosts, dma_get_merge_boundary(dma_dev)
returns 0 and the IOVA path is skipped, so the O(nr_bios) walk is wasted.
Even with an IOMMU enabled, the loop keeps scanning after an unaligned
boundary has already disqualified coalescing.

Computing the integrity gap mask only after verifying
dma_get_merge_boundary(dma_dev) is non-zero, and breaking early once a gap
collides with that boundary, would avoid the wasted traversal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217162413.3308=
252-1-kbusch@meta.com?part=3D11

