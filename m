Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47929606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 07:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p2548D46
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=utsGHk9NiyM+OfKKbXvkvze9aEA/smEI6exURNEqfIk=; b=p2548D463c/JNAOZshzH0k/LVn
	htlbzgtDu7jnHD6NUZ3pZxng8JH1SOE0ussZ/lYbH4vRqjnIlHNuECAzLfK5uSRgqac+Zmm9NycIf
	dwc42/ppZrt609OdO8Zj/wQXICqE92dQvNVZQnZuQPpBQPPgk7YuOE7j3Y6KhnYZPTc4/1AgcsbA9
	z6vTzMJ1Nu122Pxp8+U87MJ96oZ0V/e8kzz0L1ChGQxZ9Lg3xyRRNOQMBxCJjr5vJkw6y7UjPd/qc
	7GCejUk3mCYqGeSLUqHmojjELxeKG6BECe3dMol4fS0L6ZbvnmKgqzuPFL9nIkO6cdqcvI/zlcXvI
	oGH9+StQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfu9f-00000009vhF-45ZW;
	Tue, 22 Dec 2026 07:19:27 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfu9d-00000009vgu-1moY
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 07:19:26 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8B3EE68D1C; Tue, 22 Dec 2026 08:19:22 +0100 (CET)
Date: Tue, 22 Dec 2026 08:19:22 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH v2 07/11] block: don't bounce user integrity that can
 be split
Message-ID: <20261222071922.GF8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-8-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217162413.3308252-8-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_231925_610257_0ED272F4 
X-CRM114-Status: GOOD (  12.31  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:24:09AM -0800, Keith Busch wrote:
> From: Keith Busch <kbusch@kernel.org>
> 
> User integrity spanning more than max_integrity_segments is copied into
> a single bounce buffer. Bio splitting now handles that limit, so map the
> user pages directly, unless the request is passthrough or a metadata
> element straddles a vector boundary.

I really do like proper limits handling.  But I suspect bounce buffering
might actually be useful for a lot of workloads that have a larger number
of super tiny segments.  This might be worth benchmarking and having a
tunable for the override that the user could override from a sensible
default.


