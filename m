Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A07606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 07:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rn2Gziq9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ffQq0xjrc0/1zOCaTfxCffsP8Q1lYIp96HtOyRtg/sM=; b=rn2Gziq9/ENxLto2DHjvz2OYuQ
	Z4fEXQapZ5qTSgswSbPbRnDYD2uYPY+FcQoQ/ioEdgGup0whuWrR54+Ri9x32VDVxzl+L6Fgi9d9B
	HChk74uV/2oawPj0n66iAlM+RpbNywdUwyrqWeCZUvRhFTvPN0mjxCSyOJuLhaR4BZnJ1C6zZZ7+i
	83gbUB4xNaK/t8SyLLuMvwL1S2hbUygMbQw57NFO4ADWfqbmdnuU1q28ZOw8yMFX6Asm/z3Wgb402
	AaTWGt0/UaNwJ7l3ROALW5DOiRnusY6fuF08ahavPnlXnAl+7k/nUMs//fb+Xv+tDr3+pNt1VrQTx
	3KIhEVtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0EO-00000006P8P-0P9X;
	Mon, 14 Dec 2026 07:12:20 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0EL-00000006P7B-0PGF
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 07:12:18 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id BF89F68BEB; Mon, 14 Dec 2026 08:12:13 +0100 (CET)
Date: Mon, 14 Dec 2026 08:12:13 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Hannes Reinecke <hare@suse.de>, Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>, Christoph Hellwig <hch@lst.de>,
	Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] nvme-tcp: don't splice the header of a PDU with
 data
Message-ID: <20261214071213.GB8202@lst.de>
References: <20261210192717.31744-1-mason@kernel.org> <20261210192717.31744-3-mason@kernel.org> <4025a21a-c22c-4146-9dc8-e8f9e3e4dcf0@suse.de> <1796989184.1.8630.0@kernel.org> <1797007693.1.15706.0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1797007693.1.15706.0@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_231217_280381_6B335E36 
X-CRM114-Status: GOOD (  23.91  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:44:46PM -0500, Chris Mason wrote:
> On Fri, Dec 11, 2026, at 10:06 AM, Chris Mason wrote:
> > Only the header gets copied.  The data goes out from
> > nvme_tcp_try_send_data() with its own msghdr, and that's still spliced.
> >
> > I don't love this part, I can send claude back to Christoph's idea and
> > see if it can come up with a better patch.
> 
> The bots tried two versions that only kick in after a failure, and it
> looks like the copy is still better.
> 
> Leaving the request for error recovery does get the socket uncorked
> first.  But the header still got overwritten when packets were delayed,
> and if the controller is connecting or being deleted, the request sits
> there until it times out.
> 
> Swapping in a spare pdu does keep the header intact, but it's more code
> and a page per queue.  It also only helps when the send itself fails.
> If a reset cancels an inline write, its header can get overwritten the
> same way, and the copy covers that too.
> 
> The copy is at most 76 bytes per pdu, and we already do it for every
> H2CData header except the last one.

Ok, I guess we can / have to live with the copy:

Reviewed-by: Christoph Hellwig <hch@lst.de>


