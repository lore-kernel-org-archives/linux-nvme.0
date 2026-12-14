Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71482606A684
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 06:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RDwXTeCz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LyNEshJ3mKtycc+2omBtDbaScgyTO747F+YPrAswZeI=; b=RDwXTeCzwTkNrpeFEJVyZM89Hm
	xc2ImH0SJxmBR5Zrvl0cKLQu1TJwARRFE4ttSbgr1WmkwhLTPzR1VJ0ip5kCbfEk5onaI8JDMSLpM
	DlSuXLAHANzt1NBEp9mk/UPU62GgkMfVhPqUsrO8fc66KOQ7Uu3ZtaRQLCBSnz7JhPU9PbzVHSATb
	kMoJ2t7eTDuYn9pJSiS2jgGM+d7puVHhWOUhdsWMimu6Vk8jVSat0yy2IYThd7+U4PfSZJvZniAkv
	OgWtuWr4kOo161TVd7DcWCnxHwFBR+0qs+DRRgWsHBoZffx1/e7rJyGBIyFaMVsdd2UFDjaQqhFGI
	cF5eT9wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcziv-00000006MRI-0jpx;
	Mon, 14 Dec 2026 06:39:49 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczis-00000006MQ0-24jy
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 06:39:47 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id EA6F768BEB; Mon, 14 Dec 2026 07:39:41 +0100 (CET)
Date: Mon, 14 Dec 2026 07:39:41 +0100
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Yehyeong Lee <yhlee@isslab.korea.ac.kr>, linux-block@vger.kernel.org,
	hch@lst.de, kbusch@kernel.org, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] block: don't hold the RCU read lock across ->poll in
 iocb_bio_iopoll()
Message-ID: <20261214063941.GB7377@lst.de>
References: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr> <b975a6bf-d391-43eb-bef7-c7511e3251d2@kernel.dk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b975a6bf-d391-43eb-bef7-c7511e3251d2@kernel.dk>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_223946_710801_22F3D37A 
X-CRM114-Status: GOOD (  15.21  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 07:13:46AM -0700, Jens Axboe wrote:
> Have to say I hate this patch - it open codes and duplicates a bunch of
> code, but worst of all it's fixing the problem in the wrong way and adds
> overhead to the normal path. Nobody else sleeps in ->poll, so you work
> around the issue in the core rather than fix the one problematic
> nvme-tcp case. Nope.

Agreed.  I think the limitation that ->poll handlers should not sleep
is perfectly valid, although we could probably document it a bit better.


> 
> Let's fix it where the problem is at, something like the below.

No a fan of all the extra code either, but much better than the
blk-mq side.  Either way it needs very careful review from someone
familiar with the TCP code and good testing.


