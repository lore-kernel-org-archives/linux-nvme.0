Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E438606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 21:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3bm8jMc5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7K8p5hL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ThGnskci69MvUoSAUEnbRcDsXkdFU8rItOBtOTBbi8M=; b=3bm8jMc5fxC/3o29iswFGIA2hr
	R6k6BFlEYOuhYgHePyIb9c6hsxSTaT2xqIUs0Lsj1y90X+vWoL/hjoApfQ2R+rmKWdXcHRGaUKfKP
	vXEp2hgla1T+9Eb4FKdO9BmRiS8VduBcyeDAHLabESSKZGfhA+a3wl362VUghzgTb713NlOAWIDxy
	/dBmi6UqrK9uEd2chw8f5GKoW8r/yMq+fIRCmzJCOURGHqve4c4JNtE8QXB+DKT94AZVh6Glf4SGQ
	Kzjlhbr/R2vfLOUEGOVPq0PF72rWeIa/qTUmod2PJFO4rcFRBmKBA52ht6nhN3sNifXz67ZsYD1B0
	LevJyPqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg75s-0000000Babp-2sAd;
	Tue, 22 Dec 2026 21:08:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg75q-0000000BabX-2zUW
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 21:08:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6921641264;
	Tue, 22 Dec 2026 21:08:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB821F000D9;
	Tue, 22 Dec 2026 21:08:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973702;
	bh=ThGnskci69MvUoSAUEnbRcDsXkdFU8rItOBtOTBbi8M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l7K8p5hLnMf/ZDiz/JY178omlf15hORDEoAm04zWZAH2+JlJJ3XKvtGiIvCmBvYJ6
	 /zeyGArqRMevqlhSTdvcVrxwvU1Lurfgg1BkibiLzlRnBPgcXX3Ev4uNQCFr01n1u3
	 0YoyK83k6YDuj+jG639XiYzN/O++tPxHcxPLDqvLw1aYyGst56ew0OFnc3eOr1y/JQ
	 A4KvkU88Re+XZGZnQvGyhSO/UvIJpE6nfhkeJnnuXZRg4Y4tOLSYIXltS5pTHaLoiD
	 apEoxjtS2wMsTnDJzrzV+6z0w3ZiFEP1FDTiiC3Lnr5by4oFhyFvy+mYmEVzU4f8eX
	 0K4mwKT/pnJRQ==
Date: Tue, 22 Dec 2026 14:08:20 -0700
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@meta.com>, linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org, axboe@kernel.dk, mkp@kernel.org,
	anuj20.g@samsung.com, cachen@purestorage.com, joshi.k@samsung.com
Subject: Re: [PATCH v2 07/11] block: don't bounce user integrity that can be
 split
Message-ID: <ayrmxFfgFX7NKyyB@kbusch-mbp>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-8-kbusch@meta.com>
 <20261222071922.GF8115@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222071922.GF8115@lst.de>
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

On Tue, Dec 22, 2026 at 08:19:22AM +0100, Christoph Hellwig wrote:
> On Thu, Dec 17, 2026 at 08:24:09AM -0800, Keith Busch wrote:
> > From: Keith Busch <kbusch@kernel.org>
> > 
> > User integrity spanning more than max_integrity_segments is copied into
> > a single bounce buffer. Bio splitting now handles that limit, so map the
> > user pages directly, unless the request is passthrough or a metadata
> > element straddles a vector boundary.
> 
> I really do like proper limits handling.  But I suspect bounce buffering
> might actually be useful for a lot of workloads that have a larger number
> of super tiny segments.  This might be worth benchmarking and having a
> tunable for the override that the user could override from a sensible
> default.

The only interfaces accepting userspace metadata buffers take a single
address + len, so it's virtually contiguous. It would need a split only
from crossing enough page boundaries to exceed the segment limit. A page
worth of metadata is usually a large IO already for most common formats,
so bouncing to allow an even larger one seems unlikely to be a win.
Bouncing might be better if the meta buffer starts near the end of a
page, but that costs just one extra split that I doubt is worth a
tunable to avoid.

