Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EA0606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r7aPEAav;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZEW8Hyn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sCeEOitqBZXEnO7U/DcXOhmJK3VS79jCQTfViVjaHVc=; b=r7aPEAavklcdSaZgVFHWCmx/fO
	4nbLtxpaeKa5MdNzIZ38VoZdhX+1ofhgak6hml+44wUKfE8ZHLwUlHPqSFWiTEZakdg0u4DdHm/2i
	gfBL7AA6hEOHs6pSa89EMH2wLccwdQkej2aL8AYAV3iGfWqJl+UjQSiVHWQNeeZD9k2AMLNyPbAT7
	nMwTKAtqVSHy3RagEtxkHjbl5eG37INWu0PG6UL1BKKq1GnS3pw8OZF4o55PxiKJuk4HPDUfPBEUO
	bdHI7zvHU3G9kCBZKvsQiALtluUYt/8L9YZt0tOMhgrAY4zwslXm/wxXJt3zoLAUdScvlVojAZsf2
	1vbhMOoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg38A-0000000B8p1-2HgA;
	Tue, 22 Dec 2026 16:54:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg389-0000000B8ot-0C8g
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 16:54:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7D0AE402D9;
	Tue, 22 Dec 2026 16:54:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064311F000D9;
	Tue, 22 Dec 2026 16:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958468;
	bh=sCeEOitqBZXEnO7U/DcXOhmJK3VS79jCQTfViVjaHVc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VZEW8Hynyd6WRXN2DW3lNw04q+sG6W68uhE6U3dRMQz9IulCHG9L/PV22gSGA2/aM
	 n8c54KkdL8BG04prf8UYaxYtnn1nPQHWPyrytdfJmPVp/gqJYFI8e+hm1xNqALhmM/
	 wsmbGQWEAUfmRc/Gdiy8Cm/kSaKM9G6dm8o2no8+ALC6C3WcygHZJx/jBnrVmmhneh
	 AeoPvxuPU9d+8bXIsoqaVIK0dHvxTfPNCS+tsPBc/J4QHmxgufp7aYfXKF7PFFQ5T8
	 sHJ2YSxXiV+OWJWKqwc+BcN6HKyFSiYn32vDDz3G/2+nzpdOi+Rp+7gaUwKonnXCLW
	 DnrDEO8f38RQQ==
Date: Tue, 22 Dec 2026 09:54:26 -0700
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@meta.com>, linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org, axboe@kernel.dk, mkp@kernel.org,
	anuj20.g@samsung.com, cachen@purestorage.com, joshi.k@samsung.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 01/11] block: stop integrity walks at the end of the
 payload
Message-ID: <ayqrQnce6m6l4jVl@kbusch-mbp>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-2-kbusch@meta.com>
 <20261222071215.GA8115@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222071215.GA8115@lst.de>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:12:15AM +0100, Christoph Hellwig wrote:
> On Thu, Dec 17, 2026 at 08:24:03AM -0800, Keith Busch wrote:
> > From: Keith Busch <kbusch@kernel.org>
> > 
> > Passthrough attaches the integrity payload to the first bio only, but
> > counting the integrity segments and mapping them for DMA walk the whole
> > bio chain and dereference a NULL payload on a second bio. User space can
> > build such a request with a vectored command whose buffers have
> > different page maps, like system memory followed by p2pmem, since bio
> > extraction stops at the pgmap change. Stop the walks at the first bio
> > without a payload.
> 
> This feels like it is going the wrong way.  Either we need to limit
> the passthrough code to a single bio for I/O with metadata, or the
> passthrough code needs to ensure the metadata is properly attached to
> all bios.  Otherwise we'll have to deal with special cases like this
> everywhere.

I'm kind of okay with the first suggestion. Multi-bio passthrough with
metadata clearly never worked before, so making this a limitation now
won't break anyone. I'd still prefer to offer greater flexibility if we
can reasonably accommodate it, though. Oh, and the segment counting
function gets deleted entirely later on in this series (this was just
for stable), so that's one less special case.

I don't think we can reasonably attach passthrough metadata to multiple
bios for a couple reasons: many nvme devices can do SGL data, but
support only single segment metadata. We don't merge segments across
bios, so splitting will make it impossible for them to use. But also,
knowing how to split the metadata into different bios isn't necessarily
straightforward for passthrough commands because the operations can be
opaque to the driver stack, so it's not necessarily following a well
known interval format like a read or write operation.

