Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1921D606A680
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HWPlNEAf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtW6WfBm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eJZQOfbz+An3wfMdMn1RzAYT9RmjAd2iC0OMFUZGA9Q=; b=HWPlNEAf44xCNW
	oqkfO2oCQppQs0/IpK77IRpiUr6u2goRXGMa4Bb/IcKP3WFlcjRWBoULzPLAnHElNJSb1yclJY8ts
	jJ0LA40hyLyFVRq1buG2p1kUQGLunHef9oih7NClBhofskQhfEIPqFopC4mmAjRvFlGjBABolXiMB
	/WYrrlHnP6VfqIPQthxCIesVPDt2mn1ERSjSvDM2OA05YS8cG1fE6OPzuVDEd8y9Z6C4yQ47QyGA+
	RqnJyD7T+vDdLekoewkHX52epD+HG6ywuJfHMlBHs09fajC4oti+WujQM1HlsNtHEHUZcRhzMPdtg
	RSAd0pPh1n3fXjnVRuXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEoy-0000000HTdJ-3H2G;
	Thu, 17 Dec 2026 16:59:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEow-0000000HTdB-3tW4
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:59:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 190B861212;
	Thu, 17 Dec 2026 16:59:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4E141F000D9;
	Thu, 17 Dec 2026 16:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526749;
	bh=eJZQOfbz+An3wfMdMn1RzAYT9RmjAd2iC0OMFUZGA9Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CtW6WfBmeY7sUYu9g24yNn7ro56+1AnEGBLhjl/a+IFf2tHklm5g01Dd1TzXjmtNH
	 h7MaCyeutB4F54ITFvXVZeXWzeKSRj288nCgoHXdcKBCzTAJ4auE/wBn0paR2FnCed
	 3FnmMkz1NbbShSLDcqP5kFzRjmhH+43QziaJ/PlFA7/SZ9nvy46dlsZEeaVbt1yoEz
	 /fkt+yQYtG+7kTNhFYLoGip27qcsHpUWiHr/aVkidmXX5cilEOrVJW1vpjrOkZPFJf
	 nZaVPkn8cKSdWEo27yBZTRrT3l/LaQXqb88Chwnz/AJynDYT1Ya3fdnutMXCa2tIOw
	 r1fgTSqyXkNWg==
Message-ID: <sashiko-outbox-275718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/11] block: don't bounce user integrity that can be
 split
To: "Keith Busch" <kbusch@meta.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261217162413.3308252-8-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-8-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:59:09 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] block: bio_integrity_splittable() ignores intra-bvec segment
  breaks
- [Medium] block: integrity bio splitting ignores
  blk_lim_dma_alignment_and_pad()
- [Low] block: bio_integrity_map_user() skips !copy guard before
  splittable check
--

commit a98d5268a02120edad897e44366b3b8c880e1ba1
Author: Keith Busch <kbusch@kernel.org>

block: don't bounce user integrity that can be split

This commit skips bounce-copying user integrity buffers that exceed
max_integrity_segments when bio_integrity_splittable() finds that the
bvec boundaries align with the bio split unit.

> diff --git a/block/bio-integrity.c b/block/bio-integrity.c
> index 58edcbb8dd64c..732368c4fcdac 100644
> --- a/block/bio-integrity.c
> +++ b/block/bio-integrity.c
> @@ -440,6 +440,30 @@ unsigned int __bio_integrity_max_split_bytes(struct =
bio *bio,
>  		     UINT_MAX);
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
> +	/* nowait bios fail with -EAGAIN if they need a split */
> +	if (blk_op_is_passthrough(bio->bi_opf) || (bio->bi_opf & REQ_NOWAIT) ||
> +	    !queue_max_integrity_segments(q) || !unit)
> +		return false;
> +
> +	for (i =3D 0; i < nr_bvecs - 1; i++) {
> +		offset +=3D bv[i].bv_len;
> +		if (offset % unit)
> +			return false;
> +	}
> +	return true;
> +}

[Severity: Medium]
Can bio_integrity_splittable() allow a bio through that later fails with
-EINVAL in bio_split_io_at() because of intra-bvec segment breaks?

bvec_from_pages() merges contiguous pages from the same compound folio
into a single bio_vec without checking seg_boundary_mask or
max_segment_size.  At split time, bip_count_segs() breaks inside that
bio_vec at get_max_segment_size() boundaries.

With metadata_size =3D 24, max_integrity_segments =3D 1, and
seg_boundary_mask =3D 0xffff, a page-aligned 18-page folio (73728 bytes)
passes bio_integrity_splittable().  The first split caps at 65536 bytes
and submits 65520 metadata bytes.

The remainder then starts 16 bytes before the 64 KiB boundary, so
__bio_integrity_max_split_bytes() returns 0 and bio_split_io_at() fails
with -EINVAL mid-I/O, leaving a partial write.  These I/Os previously
succeeded via bounce copying.

[Severity: Medium]
Will splitting a direct-mapped integrity bio violate
blk_lim_dma_alignment_and_pad() at the split point?

bio_integrity_map_user() checks iov_iter_alignment() only on the full
buffer.  Neither bio_integrity_splittable() nor
__bio_integrity_max_split_bytes() ensures that split offsets satisfy
blk_lim_dma_alignment_and_pad(&q->limits).

On SCSI DIX hosts, scsi_init_limits() enforces dma_get_cache_alignment()
- 1 (127 on ARM64) and blk_validate_integrity_limits() raises
dma_alignment to 511 or 4095.  A split at 65520 bytes (metadata_size =3D 24
with max_segment_size =3D 65536) leaves both halves unaligned.

On non-coherent DMA platforms, the concurrent front and remainder DMA
requests then share a CPU cache line, risking silent metadata corruption
on cache invalidation or DMA failures on alignment-constrained
controllers.

[ ... ]

> @@ -499,7 +523,8 @@ int bio_integrity_map_user(struct bio *bio, struct io=
v_iter *iter)
>  				   &is_p2p);
>  	if (pages !=3D stack_pages)
>  		kvfree(pages);
> -	if (nr_bvecs > queue_max_integrity_segments(q))
> +	if (nr_bvecs > queue_max_integrity_segments(q) &&
> +	    !bio_integrity_splittable(q, bio, bvec, nr_bvecs))
>  		copy =3D true;
>  	if (is_p2p)
>  		bio->bi_opf |=3D REQ_NOMERGE;

[Severity: Low]
Should this check !copy before calling bio_integrity_splittable()?  When
copy is already set by the iov_iter_alignment() check above,
bio_integrity_splittable() still loops over up to BIO_MAX_VECS - 1 bvecs
computing offset % unit only to discard the result.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217162413.3308=
252-1-kbusch@meta.com?part=3D7

