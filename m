Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB5C606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mbIKupHM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nhMAQAQMFVeWtcUyUXubbBC072lnGpLGdxiBg2j+AR0=; b=mbIKupHM2oYhBBFz/WrLbgERRY
	2nA/GPZ/VSt4MeUpY+tZHlt49wdev2amhrYo5meVZhUfM3jxFhP+DpoJf1HAC1qC4pO/WI9DAUGIC
	jvjDZWDq5ZRAzuGQMQcStl30deI6ZpxyqGd3iUOep60pl8xmtUmPyS25KzhoYXAwXP0fl/Oq/xuBM
	vV8VFN6ujjZwfrXHVU5Q5YmbNoqM5jL0jJACK8NAjC+/PIk1Qh9JlCkIlbF2FxVitTe4JdvjURXfD
	9f4fnineq6VejewMNW3AJyMtT/kLIlYPv7TIaHpuJhE6c3kmJeMu58Ji2n8J14vekzBh55+hHuHsa
	7NEHjYjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarFk-00000008aOz-35Xt;
	Tue, 08 Dec 2026 09:12:52 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarFh-00000008aOQ-327U
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:12:50 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id B11B068CFE; Tue,  8 Dec 2026 10:12:45 +0100 (CET)
Date: Tue, 8 Dec 2026 10:12:45 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@meta.com>,
	linux-nvme@lists.infradead.org, erwanaliasr1@gmail.com
Subject: Re: [PATCH] nvme-multipath: flush every path that completed writes
Message-ID: <20261208091245.GB567@lst.de>
References: <20261130211438.556153-1-kbusch@meta.com> <20261201080535.GA26695@lst.de> <axbdsy2eQiTou_RQ@kbusch-mbp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axbdsy2eQiTou_RQ@kbusch-mbp>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_011249_967201_9B881DAF 
X-CRM114-Status: GOOD (  22.70  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 09:24:19AM -0700, Keith Busch wrote:
> > I think the spec is wrong here, and we need to escalate this to the
> > technical working group.
> 
> The result of the spec committee discussion is that we can at best
> change the wording to "should" with respect to the Flush command's scope
> to cover all uncommitted namespace data. I think this probably matches
> real implementations already, so happy to drop this patch.

Yeah.

> I threw out a follow on proposal to have a controller actually report
> its Flush scope so we can get better than a "should" guarantee, but
> that's a bit of a longer term project. In the meantime, I think we can
> just carry on as we've been doing.

I absolutely agree.  The potential nvme change to indicate the scope
would be useful as an indicator for totally messed up hardware we
should not support at best.

> With respect to reacting to the VWC WCE feature, I think this still gets
> a bit tricky. Since the feature is still controller scoped, a shared
> namespace can have volatile data in paths the host doesn't know about,
> so I think we may need to keep the BLK_FEAT_WRITE_CACHE for shared
> namespaces regardloess of the WCE value so we don't short-cut the
> REQ_PREFLUSH completion.

I guess what we could do is:

 - always report BLK_FEAT_WRITE_CACHE on the multipath node
 - if the underlying namespace does not have BLK_FEAT_WRITE_CACHE,
   clear REQ_PREFLUSH and REQ_FUA before submitting to the lower
   gendisk, or return directly for empy flushes.

This still creates some overhead in file systems, but avoids the
blk-mq state machine at least.

