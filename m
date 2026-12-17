Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB2F606A323
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l2jzIhGa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNpqePwh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=krXbcjwLUcsIY1PbjTJgX2KYYvLKBm31rxPQiuBuswE=; b=l2jzIhGaUiHfRD
	5J7GEgAqUrE6r8D00MyIPOKWLaEQuX5qtEA3MIySgjvi6VMNIAqDQZOCmqZnSqfa5xmLc57XarlLE
	qaG7wJjHJI2llvUBfM3TK8f56hu+xCRjSghl/ImSngtsT1NjlqH7LSMjd0MudjzfB9jmu24AuwGTj
	A/vk36AvWfD0Ch7d2DcdeXk/15aMfSWIb1pjCAir144znF4dDgNewajRwyTDP82YzW2TdCsKV0qcj
	Xlt60xQ0SRw864Pq+lVkNiIovUfssxnwoS4V37p5A78w9xs3JQ/lsYsPGgvqRPo1CXS+kfgNntrMj
	5DxXv5TqGqMKnuqvrQBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeElC-0000000HTDm-1fFY;
	Thu, 17 Dec 2026 16:55:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeElA-0000000HTCz-2Bdv
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:55:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECF4E40753;
	Thu, 17 Dec 2026 16:55:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD29A1F000D9;
	Thu, 17 Dec 2026 16:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526515;
	bh=krXbcjwLUcsIY1PbjTJgX2KYYvLKBm31rxPQiuBuswE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YNpqePwh81HcnLPAElqw89uL99Iq0/P2i7wAaB13JzJeoJwMLgXWXuWvogC6AvO2M
	 79cXz97ih2joq31b/8fEtihUoEE5TkoX/wUnXnjBamZnGD1mOrfTfl3ISleWOdCMV3
	 6zkuVybz+ueEZa05MmuIxLlrczlEmpOEweMautLn5JVup74krOrPWkVb8/Z5Drt6Tp
	 Za0WlEz7xl6O89+QXCJVVPu39EJiKkuxeQaTjhNr+pxflQP9DmEbFB7gQMDyCNx08d
	 Zi0F4+FS9g6U5vdx+DvOyEwaE/ypvuITzBTKRhDPWufSiFtVSyycHYj2CRUmttEKwv
	 ciSyOMg5YmINQ==
Message-ID: <sashiko-outbox-275707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/11] block: remove blk_rq_count_integrity_sg
To: "Keith Busch" <kbusch@meta.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261217162413.3308252-7-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-7-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:55:15 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] block: blk_insert_cloned_request() drops cross-bio integrity
  coalescing
--

commit ee75bdf3d8f22b9d59b9fa1266c902f6ba73528d
Author: Keith Busch <kbusch@kernel.org>

block: remove blk_rq_count_integrity_sg

This commit removes blk_rq_count_integrity_sg() and replaces its callers
in blk_rq_integrity_map_user() and blk_insert_cloned_request() with a
per-bio helper, bio_integrity_nr_segs(), backed by bip_count_segs().

> diff --git a/block/blk-mq.c b/block/blk-mq.c
> index 51eb684a1d176..1d31b52c21196 100644
> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -3356,9 +3356,12 @@ blk_status_t blk_insert_cloned_request(struct requ=
est *rq)
>  	 */
>  	if (blk_integrity_rq(rq) && rq->bio) {
>  		unsigned short max_int_segs =3D queue_max_integrity_segments(q);
> +		struct bio *bio;
> =20
> -		rq->nr_integrity_segments =3D
> -			blk_rq_count_integrity_sg(rq->q, rq->bio);
> +		rq->nr_integrity_segments =3D 0;
> +		__rq_for_each_bio(bio, rq)
> +			rq->nr_integrity_segments +=3D
> +				bio_integrity_nr_segs(rq->q, bio);

[Severity: Medium]
Does summing bio_integrity_nr_segs() per bio regress multi-bio cloned
requests by dropping cross-bio integrity coalescing?

blk_rq_count_integrity_sg() coalesced physically contiguous integrity
vectors across adjacent bios, whereas summing per bio guarantees
rq->nr_integrity_segments >=3D 2 on every multi-bio cloned request even
when blk_map_iter_next() still merges them into one segment.

On dm-multipath requests with contiguous integrity buffers across bios
(such as slices of a split user metadata buffer), inflating the count
above 1 forces per-I/O allocations on drivers whose fast path checks for
1 segment, such as nvme_pci_setup_meta_iter() and scsi_alloc_sgtables().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217162413.3308=
252-1-kbusch@meta.com?part=3D6

