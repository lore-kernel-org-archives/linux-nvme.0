Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDC8606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 18:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lcehhowd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCMFOL3o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1aowmzFtyin50b3UoF9uRdLpwnzmrnsBjYVrwPh1puA=; b=lcehhowd4VtuO3
	jli9lDsarUA5Wb6qJu0j1PUPwdmg4K5PWEtRd4L+gF2TtonhpWYe9o99aETI5QxaYTYydUPqcYlHC
	yaWU/JLL1Aoc89yH50hSO3HDLhlqrxiCkIV2fdBhl91BPO7NtCSmxbhsGK+u3vXz1yLI8yincwkB+
	22uXBMh/DUDELkpojou8Elvi6B8Tvi3yiAhSCZIsnb5CPY5vLUtyP9eKakENxU/4PECLISoIPbdQs
	E9vD43mdwsVPMlCs7t7A10I9nd86SuOkFONCQpC4YOINweGgzu7YDEEvCx+xFFkG5kHz7Q/FSkg+l
	mltUDJ/f98qAsUV9btvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAvz-00000008au2-0czo;
	Mon, 14 Dec 2026 18:38:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAvy-00000008ato-1qt1
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 18:38:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1FA0641F95;
	Mon, 14 Dec 2026 18:38:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21471F00936;
	Mon, 14 Dec 2026 18:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273482;
	bh=1aowmzFtyin50b3UoF9uRdLpwnzmrnsBjYVrwPh1puA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TCMFOL3o13gMc+gQKdgq5gaHYj5RB61CIuIVKaqBN4v4dHraV5Lwtu4C1pcK5t8jd
	 VpskIY2/lDucQu01zBEV37VzyM7Nk4mcp7FFTZAl4VsWBvBtTLDCVnOLxcksam/jax
	 OSAXWfZvwKfG4bN4EhZLYAxI/H9o2nMBf+Sw5M4BPCnWrxk3kAvqjhNDKWxVvd3EJe
	 wLIqiV47hH7dH6nDz2uMJBlBUm/qNS1V1T8SjKj08BwSdnxlhDoZLtCQPBArAG+iLd
	 Ibk4fF0JrZgMtdTyQ4zgza+RbA+bT1FNJhHx/+9k/4LHMnrSEwV+FO/zJmn+G5MXxM
	 Z+jIAZ/B8PBsQ==
Message-ID: <sashiko-outbox-269265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/11] block: don't bounce user integrity that can be
 split
To: "Keith Busch" <kbusch@meta.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261214175152.2978421-8-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
 <20261214175152.2978421-8-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:38:01 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] block: bio_integrity_splittable() fails to exclude REQ_NOWAIT
  bios
- [High] block: bio_may_need_split() omits max_fast_segment_size check
  on bip
- [High] block: bio_may_need_split() misses max_fast_segment_size check
  for integrity
- [Medium] block: bio_integrity_splittable() ignores intra-bvec segment
  breaks
- [Medium] block: unlocked q->limits read in bio_integrity_splittable()
  can divide by 0
- [Low] block: bio_integrity_map_user() skips !copy guard before
  splittable check
--

commit 99d21ba04242372ab2d3a931eea6d243660d9db8
Author: Keith Busch <kbusch@kernel.org>

block: don't bounce user integrity that can be split

This commit maps multi-vector user integrity buffers directly instead of
bounce-copying them when bio splitting can keep the integrity payload within
max_integrity_segments.

> diff --git a/block/bio-integrity.c b/block/bio-integrity.c
> index 704ed759bc1fb..11f0b49f51a92 100644
> --- a/block/bio-integrity.c
> +++ b/block/bio-integrity.c
> @@ -427,6 +427,29 @@ unsigned int __bio_integrity_max_split_bytes(struct =
bio *bio)
>  	return (bytes / bi->metadata_size) << bi->interval_exp;
>  }
> =20
> +/*
> + * Bio splitting can keep the integrity payload within the segment limit=
 if
> + * every vector boundary falls between the metadata of two split units.
> + */
> +static bool bio_integrity_splittable(struct request_queue *q, struct bio=
 *bio,
> +		struct bio_vec *bv, unsigned int nr_bvecs)
> +{
> +	unsigned int unit =3D bio_integrity_bytes(&q->limits.integrity,
> +			bio_split_alignment(bio, &q->limits) >> SECTOR_SHIFT);
> +	unsigned int i, offset =3D 0;
> +
> +	if (blk_op_is_passthrough(bio->bi_opf) ||
> +	    !queue_max_integrity_segments(q))
> +		return false;

[Severity: High]
Does bio_integrity_splittable() also need to reject REQ_NOWAIT bios?

__blkdev_direct_IO() sets REQ_NOWAIT before calling bio_integrity_map_iter(=
).
When bio_integrity_map_user() skips the bounce copy for a multi-vector
metadata buffer, bio_split_io_at() rejects the needed split with -EAGAIN.
Explicit RWF_NOWAIT io_uring PI requests then fail permanently with -EAGAIN
instead of succeeding via bounce copy, and default inline io_uring PI
submissions fail inline, unpin their pages, and punt to io-wq to retry.

> +
> +	for (i =3D 0; i < nr_bvecs - 1; i++) {
> +		offset +=3D bv[i].bv_len;
> +		if (offset % unit)
> +			return false;
> +	}
> +	return true;
> +}

[Severity: Medium]
Can bio_integrity_splittable() miss segment breaks inside multi-page
bio_vec entries?

bvec_from_pages() coalesces contiguous pages of a compound folio into one
multi-page bio_vec without checking seg_boundary_mask or max_segment_size,
while bip_count_segs() iterates page-by-page and splits inside that bio_vec
when bip_new_segment() triggers.  With a non-power-of-two metadata_size such
as 24 bytes crossing a 64 KiB segment boundary, the remainder bio has fewer
than 24 bytes before the break, causing __bio_integrity_max_split_bytes() to
return 0 and bio_split_io_at() to fail the I/O with -EINVAL.

[Severity: Medium]
Can reading q->limits here without q->limits_lock or q->q_usage_counter
trigger a divide-by-zero on offset % unit?

bio_integrity_map_user() runs from __blkdev_direct_IO() before submit_bio()
enters the queue, so blk_mq_freeze_queue() does not exclude it:

CPU0                                  CPU1
__blkdev_direct_IO()
  bio_integrity_map_iter()
    bio_integrity_map_user()
      iov_iter_extract_pages()
        ... (sleeps)
                                      nvme_update_ns_info_block()
                                        blk_mq_freeze_queue()
                                        queue_limits_commit_update()
                                          q->limits =3D *lim;
                                            (metadata_size =3D 0)
      bio_integrity_splittable()
        unit =3D bio_integrity_bytes(...)  (0)
        offset % unit  <-- divide by zero

Computing unit before the blk_op_is_passthrough() check also evaluates
sectors >> (0 - 9) for passthrough commands on queues with interval_exp =3D=
=3D 0.

[ ... ]

> @@ -491,7 +514,8 @@ int bio_integrity_map_user(struct bio *bio, struct io=
v_iter *iter)
>  				   &is_p2p);
>  	if (pages !=3D stack_pages)
>  		kvfree(pages);
> -	if (nr_bvecs > queue_max_integrity_segments(q))
> +	if (nr_bvecs > queue_max_integrity_segments(q) &&
> +	    !bio_integrity_splittable(q, bio, bvec, nr_bvecs))
>  		copy =3D true;

[Severity: Low]
Should this guard the bio_integrity_splittable() call with !copy?

When copy is already true (for example on every REQ_OP_WRITE with
BLK_INTEGRITY_REF_TAG), bio_integrity_splittable() still runs an
O(nr_bvecs) modulo loop whose result is discarded.

[Severity: High]
Can leaving multi-page user integrity unbounced hit BUG_ON() in
blk_rq_map_integrity_sg() via bio_may_need_split()?

In block/blk.h, bio_may_need_split() checks
bv->bv_len + bv->bv_offset > lim->max_fast_segment_size for data vectors,
but omits that check for bip:

block/blk.h:bio_may_need_split() {
    ...
	bip =3D bio_integrity(bio);
	if (!bip)
		return false;
	bv =3D __bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
	return bip->bip_iter.bi_size > bv->bv_len - bip->bip_iter.bi_offset;
}

When a single multi-page integrity bio_vec crosses seg_boundary_mask or
exceeds max_segment_size while data fits within max_fast_segment_size,
__bio_split_to_limits() skips bio_split_rw() and sets bip_nr_segs =3D 1
(introduced by earlier series commits "block: split bios to the integrity
segment limit" and "block: cache the integrity segment count").
blk_map_iter_next() then splits the vector into multiple segments,
overflowing the 1-entry inline scatterlist in scsi_alloc_sgtables() and
panicking at BUG_ON(segments > rq->nr_integrity_segments).

[Severity: High]
Does that missing max_fast_segment_size check in bio_may_need_split() also
break split remainder bios from multi-vector user integrity buffers?

When bvec_from_pages() coalesces a compound folio into a multi-page bio_vec
that becomes the tail remainder after splitting, __bio_split_to_limits() can
hardcode bip_nr_segs =3D 1 even though blk_map_iter_next() clamps at
seg_boundary_mask.  On nvme-pci, nvme_pci_setup_meta_iter() then sees
entries =3D=3D 1, programs only the first clamped segment into
iod->cmd.common.metadata, and leaves the controller to DMA the remaining
integrity bytes out of bounds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214175152.2978=
421-1-kbusch@meta.com?part=3D7

