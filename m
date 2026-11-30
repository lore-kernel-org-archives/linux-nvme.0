Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74090606A32F
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 21:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nNOJJWQD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2jIgBg/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6/EGCoef1svZZ3njPLFKo+XxiOgFursTP7RhLiP7ZVo=; b=nNOJJWQDdDPcRX7yceM4HV6jUh
	qQeS5Uaq4TFLVzCPhmX+ErfzK7apqe+SQ0OfYrU+GBisSi8SP8oHO2Mt8eqv3/GSSmmkvemoa3b/T
	Se440YH6EkqtOVgmkPq/Xdc8msGaoWuU6B8AQ5sfNjFLUYMKJBrWPMeSfD5ZhHWSRW4Sl+qt5EGhr
	qV9M8N+BQEPJF4Z+3FGlqHR9R4jJyD+fIOmo3hSrRMUaDTZZUvKD7guzqIz275alrJTKz1Zn1K+u4
	eIH0FH7Wb0qfYzIzbc3uSyBT79Fk+FoS5fFq46TPTLY5zx5jqiemhxhBNqvB7se+nnIeGSObeNZ4D
	MPAcWOOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY95m-00000005ttC-0fcR;
	Mon, 30 Nov 2026 21:39:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY95j-00000005tsa-38W6
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 21:39:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 812F943D82;
	Mon, 30 Nov 2026 21:39:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9254D1F00896;
	Mon, 30 Nov 2026 21:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074759;
	bh=6/EGCoef1svZZ3njPLFKo+XxiOgFursTP7RhLiP7ZVo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B2jIgBg/GhIDJxVGMLustWD1UGlL+T9pP+wr26QlAZ5ipYD34xx430UT+STUbgcAX
	 tpXRFoibl2E36/4uAc+PM8w84T0cs3Kryx2mWKpaq8yneEJcRUNUqv0j0JshpL88Xd
	 ZRlk2Zz+vifPfsd4ftBRX/9wsTi500howXeS6ZFhWLwjstugDApk/sMiB7bDsnH8wO
	 JNVdLkj6NpPiLUAhrIx1xaAudbv2n4Mz+mbcHw0sTzxt+HbklVkzY8ilrV6Kn20dy4
	 Z5auW5UJqu4Fn4zRpM5vZj6ZWFyDNh4HaXBM2C7kqQhZS1IJCxuw5b6uKk5/9zlGPV
	 GBNl6jn7V2AOQ==
Date: Mon, 30 Nov 2026 14:39:17 -0700
From: Keith Busch <kbusch@kernel.org>
To: Maurizio Lombardi <mlombard@arkamax.eu>
Cc: Daniel Wagner <dwagner@suse.de>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Ming Lei <ming.lei@redhat.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Hannes Reinecke <hare@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Maurizio Lombardi <mlombard@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] blk-mq: use a housekeeping CPU for passthrough
 requests on isolated hctxs
Message-ID: <aw3tBbU0s7e65Jpr@kbusch-mbp>
References: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
 <a979c78b-40f9-4777-b76f-fb257120a93c@flourine.local>
 <DMZZ2434KSYI.25CV1W4LPLQ6@arkamax.eu>
 <DN8TOFOLBW82.259HLJERIO93K@arkamax.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DN8TOFOLBW82.259HLJERIO93K@arkamax.eu>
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:20:00PM +0100, Maurizio Lombardi wrote:
> On Fri Nov 20, 2026 at 11:38 AM CET, Maurizio Lombardi wrote:
> > On Thu Nov 12, 2026 at 10:09 AM CET, Daniel Wagner wrote:
> >>
> >> Keith, Jens: any chance to get this one picked up?
> >
> > Hello, gentle ping: any reason why this has not been picked up yet?
> 
> Keith? Could you pick up this patch please?

This is a block patch, so that's Jens' territory.

