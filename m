Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648AB606A327
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 07:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3tO6Akqc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eoX66QRtwr5glPTb3ACJL5PvW8Pdlyan9fAtZmTvxW4=; b=3tO6AkqcGsS1LBjMzVkZW9aDxh
	Zt+F3884w26vCGiU2gO/hxJh+UoFFBC39UjYYyQwt+nI9198LQT3+q29t5LLZREffADyA/nJqFClr
	4ODNR4ojzQJbGT52UyI7X5Snikvcgzoy92VLhXrRlOkVzTI6zn7szJHYf2KDrfXcXVMcRPJGk3Iu/
	+xUGSSxZYB0ChJ6NbHyKzxuus4Nzplzq5CU+j7RZuGi1gGdXF2gWmqX6nX4D2Ek94P9pFfcv+bcCH
	ztvdmaiWO5Q6HQ1waoTel1Hj4YGrAkBWuH+DXd98WOdODWuknEiiyFT/SM1KZ+bjnhoTRM1B+f4+F
	j2CMI9Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Dj-00000006P2F-3CiL;
	Mon, 14 Dec 2026 07:11:39 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Dg-00000006P1P-3fWx
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 07:11:38 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id E6D6D68BEB; Mon, 14 Dec 2026 08:11:31 +0100 (CET)
Date: Mon, 14 Dec 2026 08:11:31 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Josef Bacik <josef@bacik.io>, Hannes Reinecke <hare@kernel.org>,
	linux-kernel@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
Message-ID: <20261214071131.GA8202@lst.de>
References: <20261210192717.31744-1-mason@kernel.org> <20261210192717.31744-2-mason@kernel.org> <20261211064715.GC26950@lst.de> <bb67cee6-3294-4556-82c1-fbba56794847@app.fastmail.com> <1797010051.2.17810.0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1797010051.2.17810.0@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_231137_175140_E10CCAE4 
X-CRM114-Status: GOOD (  24.95  )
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

On Fri, Dec 11, 2026 at 12:43:54PM -0500, Chris Mason wrote:
> On Fri, Dec 11, 2026, at 10:00 AM, Chris Mason wrote:
> > On Fri, Dec 11, 2026, at 1:47 AM, Christoph Hellwig wrote:
> >> I guess until we get this sorted we'll have to live with a fix like
> >> yours, but this really sucks and probably shows up in tons of other
> >> callers as well.
> >
> > I'll do a search for similar problems and see if I can mock up a networking
> > side fix.
> 
> The bots went through the MSG_SPLICE_PAGES callers, and it looks like
> nvme-tcp is the only one that corrupts data.  iscsi_tcp, drbd, siw and
> nfsd drop the connection.  ceph and rds also resend the same page after
> they reconnect, so they hang as long as the folio stays at the limit.
> 
> TCP only needs a few lines to fall back to a copy, and that covers all
> of them:
> 
> https://lore.kernel.org/all/20261211172730.32051-1-mason@kernel.org/
> 
> If netdev takes that, we can drop patch 1/3.
> 
> The mock up below goes on top of the TCP patch.  It does the same for
> UDP, KCM and AF_UNIX.  It also copies pages that fail sendpage_ok(), so
> ceph, drbd and siw can drop their checks.  kTLS still rejects those
> pages, so nvme-tcp has to keep its check.  The downside is that we lose
> the warning when someone sends a freed page.

This would be so nice for all network storage/fs drivers...


