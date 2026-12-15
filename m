Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7898660A261E
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wIDqW1mM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6GroxeB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LWHFbyPX8WdhXL5HqFy7LiIxNiBUvHdFIvjD7D08IOk=; b=wIDqW1mM1R+CiLC6JFfYLGts6A
	FyGkB8ZajqsXfww3MJUZmVmuuVZioZ/abXjhYY23PxmzeTBIQIQcvR4Ay++7cq9M5yjOv53CDF5RE
	2Wip7TJ/TnFmqYSsWpznbemXLMYQKdOlOwDEN/Rypp6sT+MgO7RQ9E+vo4c+l9RUUvpJ6dwyw7h4F
	393MgAegzFgUEyxxg+62A0ZbIuBpbTqgvPrjeE9Xabpksrf4AY7VcoDxLMHKSZ/CRVzr5egnB4+Uu
	GTbEds6VMszD7Y0qk3YIFeS8DIkYaobX0IPdOuKDAvyb2SNmIssulbg52hWlNSiz3ZnoJiFb757WV
	4mbgLkNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUwn-0000000B5wa-0nEU;
	Tue, 15 Dec 2026 16:00:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUwj-0000000B5tq-2cEs
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 16:00:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF48C413E6;
	Tue, 15 Dec 2026 16:00:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88F111F01807;
	Tue, 15 Dec 2026 16:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350408;
	bh=LWHFbyPX8WdhXL5HqFy7LiIxNiBUvHdFIvjD7D08IOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l6GroxeB41f5mRrOEG4ESOXdxNZLpCactA1fNcHKM87KDAmFU9zj4uK71R0PwOSYg
	 11sRqzlDv6q3B9N+Hmi1RVc+lWkml5nFJxySMnNRGSY+THJuEeFHdJW6GajqjqDz/0
	 E8aS9XxScFs5na2Ln0gS4M5pYROUoE0+Ya0rSEWvsxbDnhdXGTgouv40MZAlXX+0QY
	 uOSkLd8CzpmvWg/8J3rrOdWVKDADEkX0sToNpmmikGz4ThYIflWy+MQtLKB/scfhwa
	 77OfrmjbIjUoDhnNdkMLjR1C/vJuU1F6jcWOmC1i3db8M0s/m9kSqWqmnjvLU+VEUY
	 se8JtBfL69CVw==
Date: Tue, 15 Dec 2026 08:00:06 -0800
From: Keith Busch <kbusch@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Keith Busch <kbusch@meta.com>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH 01/11] block: stop integrity walks at the end of the
 payload
Message-ID: <ayFkBs9ByWbVkROH@kbusch-mbp>
References: <20261214175152.2978421-1-kbusch@meta.com>
 <20261214175152.2978421-2-kbusch@meta.com>
 <sashiko-outbox-269255@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-269255@kernel.org>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:34:37PM +0000, sashiko-bot@kernel.org wrote:
> > Passthrough attaches the integrity payload to the first bio only, but
> > counting the integrity segments and mapping them for DMA walk the whole
> > bio chain and would dereference a NULL payload on a second bio. Current
> > drivers can't build such a request, since it would exceed the segment
> > limits currently used, but stop the walks at the first bio without a
> > payload anyway.
> 
> [Severity: Low]
> Is it accurate that current drivers cannot build a multi-bio passthrough
> request with integrity metadata?
> 
> In nvme_map_user_request(), blk_rq_map_user_iov() maps the user data before
> blk_rq_integrity_map_user() attaches metadata.  When a user buffer spans a
> normal RAM page and a ZONE_DEVICE page, iov_iter_extract_bvecs() stops at
> !zone_device_pages_have_same_pgmap() after the first page.
> 
> blk_rq_map_user_iov() then allocates a second bio and appends it via
> blk_rq_append_bio() -> ll_back_merge_fn(), well within NVMe segment
> limits.  blk_rq_integrity_map_user() attaches bi_integrity only to rq->bio
> and calls blk_rq_count_integrity_sg(), hitting a NULL pointer dereference.
> 
> Describing a reachable NULL pointer dereference fix as unreachable could
> cause stable backport triage to skip it.

Hey, you're right! I wrote a reproducer, and yes, it's definitely
possible to hit the NULL. User space would have to supply a very unusual
vector, but nothing stops you from doing that. I'll send a blktests
patch for it, and rewrite this commit message for stable.

