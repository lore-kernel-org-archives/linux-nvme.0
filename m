Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B5C606A322
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 08:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GvJ70cNu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b4Wn7HzfCnsxtGHpth3tIA7hBA5bCfOpRbsC/hAsYmk=; b=GvJ70cNu5XAz4SJ4pMYNGX6Y6o
	CM4i3TldNOzRXmozwgkJ66P1KwL+VB9SsE8RyMMhRv77iblFfT1Ct2bOrmIICJbBtn77UYaJZKyUQ
	LAAQhsXq4MHR3ILeF6ATBXj/tadkLKJuJa9aSkFfW19nYZFXpEfeYYWD35x8gNnydl5vT0CieWfJI
	tmiM9u9BUztTycGSlzlJ2CNxWxS5RaK82GTDnMUPmDJGJoh2EbIRXRRcgKB0zhAySvCUlhtI5S2+s
	oLPh9Uhu5RP4cP14IJhx9j4lEDOXI77QW3Hk1JUMPT6QcnpdT2/d1U4bSzZ4U5kYDSEWp6khoynWy
	BhonCZrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOVP-0000000H5YY-3uz5;
	Fri, 04 Dec 2026 08:18:59 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOVM-0000000H5X7-1akx
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 08:18:58 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7E23368C7B; Fri,  4 Dec 2026 09:18:44 +0100 (CET)
Date: Fri, 4 Dec 2026 09:18:44 +0100
From: Christoph Hellwig <hch@lst.de>
To: d.scheller@gmx.net
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvme-pci: add NVME_QUIRK_NO_FUA for Kingston KC3000
 w/Phison E18 controller
Message-ID: <20261204081844.GA17125@lst.de>
References: <20261203-nvme-kc3000-nofua-v1-1-6639a5aadcf1@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-nvme-kc3000-nofua-v1-1-6639a5aadcf1@gmx.net>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001857_196390_5D1BC237 
X-CRM114-Status: GOOD (  16.79  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:49:10PM +0100, Daniel Scheller via B4 Relay wrote:
> From: Daniel Scheller <d.scheller@gmx.net>
> 
> Reports indicate that newer Kingston KC3000 variants using the Phison E18
> controller and firmware EIFK51.2 fail to enter low-power states after FUA
> writes, resulting in increased idle power consumption and temperatures.
> 
> Disabling FUA has been reported to work around this issue.
> 
> Apply the existing NVME_QUIRK_NO_FUA quirk for these devices.
> 
> Also, add a note to the NVME_QUIRK_NO_FUA definition that FUA may also
> cause other issues besides high latency.

This is all a bit silly.  Please report the bug to the vendor and/or
use a different firmware version.


