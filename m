Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E19606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 18:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mbt191+5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qj/AXIrH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TOX1695ityv5QOTZtttrn6jhDUvAqi1LbvEdUURVSEI=; b=mbt191+5D39EiY
	FwddS5vdygj8tZzp2NEvEsVjAae9M12YDma6XHGEgdtlAC+GhetTJXIjOZ2lwc7vZ2STlxKBglmdR
	nDEkr7Ct2WKhMUhmDdowvTmIIXteRrenq7ePOPGsiUCzcQ3PVekiIgjnJ8MoSprDV5TE4I+EnSCNE
	XoVNdJJKm0DGmuw4IlUBY//ep/BfaR85RakMubCQNJJbHzSS/AbBT6Z97D8LOjjKTLcvP1x0KdOPb
	yzglnVNGvEcaJrLX6cwbVwHw55YIvzs5TmM135L6Ng+CS1i1y7T9K9JF4uWcw6dBpXP1nrKzWpLdW
	OjPoHUICgkaDrjYp9FQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAuy-00000008ahq-3VOF;
	Mon, 14 Dec 2026 18:37:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAux-00000008ahd-12Kd
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 18:36:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 07560403E9;
	Mon, 14 Dec 2026 18:36:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBC8C1F01565;
	Mon, 14 Dec 2026 18:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273418;
	bh=TOX1695ityv5QOTZtttrn6jhDUvAqi1LbvEdUURVSEI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qj/AXIrHmDe/JeHiUwReIYANQaxm/++FbDtbesIOoRJN8jPTKq6D4JGQ2jJtAWkWl
	 arMrHb05DQnP+wnWA5E0kmwsQsVwAXSFaSSN5sukIxIaXjaPejlBwWHqgtr+WuErUD
	 Mmyt+8mGuiOoGK6z5E3ZyNrnWX1XsHN7yAliH7l78yF9id0Gp6/7ANbkcaByCXXVgN
	 0ZpVBnFDoLjHnXLe4S0cgTn0KgHRxmucEiSYnHZQsiHzYvPBj+GGqVhqLSiLJ26XB+
	 l8O3BATMHo5EObutAaIniZjqikUVVtmX5Ke5kSxeWqAQMz3uo2JCabP8+vIgtFKtJ7
	 w9yLkV9d3URwQ==
Message-ID: <sashiko-outbox-269260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/11] block: cache the integrity segment count
To: "Keith Busch" <kbusch@meta.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261214175152.2978421-6-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
 <20261214175152.2978421-6-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:36:58 +0000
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
- [High] block: bio_integrity_alloc_buf() hardcodes bip_nr_segs =3D 1
  across seg limits
- [High] block: fast-path bip_nr_segs =3D 1 undercounts boundary-crossing
  integrity bvecs
- [Medium] block: bio_integrity_trim() adds O(K) and quadratic O(M*K)
  stacking scans
- [Low] block: bio_integrity_payload grows on 32-bit, contradicting
  commit message
--

commit 356951596f83e3bdfe742020e79f379d2a8cf002
Author: Keith Busch <kbusch@kernel.org>

block: cache the integrity segment count

This commit caches the integrity segment count in bio_integrity_payload
during splitting, buffer allocation, and trimming, so request creation
and bio merging reuse the cached count instead of recounting.

> The new field is put in a pre-existing hole in bio_integrity_payload, so
> this does not change the size of the struct.

[Severity: Low]
Is this true on 32-bit architectures?

sector_t is always 8 bytes, so struct bvec_iter is 20 bytes and the four
existing 2-byte fields end at offset 28.  On 32-bit builds bip_vec had
no preceding hole, so adding bip_nr_segs grows bio_integrity_payload
from 32 to 36 bytes; the commit message should qualify this as 64-bit.

[ ... ]

> diff --git a/block/bio-integrity.c b/block/bio-integrity.c
> index 7a3d57f67c564..fc6f3671092ba 100644
> --- a/block/bio-integrity.c
> +++ b/block/bio-integrity.c
> @@ -88,6 +88,7 @@ void bio_integrity_alloc_buf(struct bio *bio, gfp_t gfp=
, bool zero_buffer)
>  	}
> =20
>  	bip->bip_vcnt =3D 1;
> +	bip->bip_nr_segs =3D 1;
>  	bip->bip_iter.bi_size =3D len;
>  }

[Severity: High]
Can hardcoding bip_nr_segs to 1 here undercount the integrity segments
when the buffer crosses lim->seg_boundary_mask?

max_integrity_io_size() caps the buffer length by max_segment_size and
BLK_INTEGRITY_MAX_SIZE, not lim->seg_boundary_mask + 1.  On a queue with
a small segment boundary (like scsi_debug with dif=3D1, dix=3D1, clustering=
=3D0),
an 8KB buffer in bip_vec[0] splits into multiple segments.

REQ_OP_ZONE_APPEND can also exceed lim->max_segment_size because
blk_validate_zoned_limits() does not cap max_zone_append_sectors by
max_integrity_io_size().

Because blk_mq_bio_to_request() now copies bip_nr_segs directly,
scsi_alloc_sgtables() uses only its 1-entry inline protection
scatterlist, causing blk_rq_map_integrity_sg() to write past the
scatterlist and hit BUG_ON(segments > rq->nr_integrity_segments).

[ ... ]

> @@ -587,6 +589,8 @@ void bio_integrity_trim(struct bio *bio)
>  	struct blk_integrity *bi =3D blk_get_integrity(bio->bi_bdev->bd_disk);
> =20
>  	bip->bip_iter.bi_size =3D bio_integrity_bytes(bi, bio_sectors(bio));
> +	bip->bip_nr_segs =3D bip_count_segs(bdev_get_queue(bio->bi_bdev), bip,
> +					  UINT_MAX, NULL);
>  }
>  EXPORT_SYMBOL(bio_integrity_trim);

[Severity: Medium]
Does calling bip_count_segs() unconditionally in bio_integrity_trim()
introduce wasted O(K) and quadratic O(M * K) scans on stacked devices?

In Device Mapper, alloc_tio() calls bio_integrity_trim() on every normal
integrity bio, and dm_split_and_process_bio() calls bio_trim() on the
shrinking remainder bio on each split, walking all remaining integrity
pages every time.

When those bios reach the underlying blk-mq queue,
__bio_split_to_limits() overwrites bip_nr_segs anyway, so the
stacking-layer walks are discarded.

[ ... ]

> diff --git a/block/blk.h b/block/blk.h
> index da95ab3acf3c4..db935689614e5 100644
> --- a/block/blk.h
> +++ b/block/blk.h
> @@ -470,6 +470,8 @@ static inline struct bio *__bio_split_to_limits(struc=
t bio *bio,
>  		if (bio_may_need_split(bio, lim))
>  			return bio_split_rw(bio, lim, nr_segs);
>  		*nr_segs =3D 1;
> +		if (bio_integrity(bio))
> +			bio_integrity(bio)->bip_nr_segs =3D 1;
>  		return bio;
>  	case REQ_OP_ZONE_APPEND:
>  		return bio_split_zone_append(bio, lim, nr_segs);

[Severity: High]
Can setting bip_nr_segs to 1 on this fast path undercount a single
multi-page integrity bio_vec that crosses lim->seg_boundary_mask or
exceeds lim->max_segment_size?

For the data bio_vec, bio_may_need_split() checks max_fast_segment_size,
but for the integrity payload it only checks if bip_iter.bi_size fits in
one bio_vec.  bvec_from_pages() coalesces contiguous folio pages (such
as a 2MB hugepage) into one bio_vec without checking segment limits.

A 4KB direct I/O whose user metadata crosses a segment boundary inside a
hugepage caches bip_nr_segs =3D 1 while blk_map_iter_next() emits 2
segments.  In scsi_alloc_sgtables(), that writes past the 1-entry inline
protection scatterlist and hits BUG_ON(segments > rq->nr_integrity_segments=
).

Checking bv->bv_len + bv->bv_offset > lim->max_fast_segment_size for the
integrity bio_vec in bio_may_need_split() would close this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214175152.2978=
421-1-kbusch@meta.com?part=3D5

