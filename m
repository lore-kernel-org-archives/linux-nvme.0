Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C274606A333
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N1fHgFOY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ub9Psgx0jGlgK2Cy6/k1JW2dfcR23DHCc/JAhKii030=; b=N1fHgFOYgpOU2mgI1q1c+gbm9M
	mZ9qkmfIXs3TlVw4NeD/3wh73+6Fj9Fq3ktNS2X4aryQnLbq1ahRd666Ar1+NhjrlrzdjtYTPBFHB
	zYfiZ5S0jRVHnsKntut6K9AvMfJ2reg6vewuODUvOnwT1EhTZ8ylkctf6yHELSbqqLuc4+MCC/hdi
	mDu5YOPIUZLhvrzSSlKK7uzuOV2CjOHG5ZSe5vEHqRFfF/dWEYIblSmlDPeTNlzIcWN7zwq8M4bOB
	2Rx/Y38nl/pRCGt3Msaw9vOVmNWed4iOx+Ehg6uv8x+FJgPg8ZCsW2fYSWotiQshnL5CDWiXbGFLo
	vU6F4B2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarqs-00000008fhb-0gs6;
	Tue, 08 Dec 2026 09:51:14 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarqg-00000008ff9-14cP
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:51:06 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1ED1768D07; Tue,  8 Dec 2026 10:50:57 +0100 (CET)
Date: Tue, 8 Dec 2026 10:50:56 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>, Christoph Hellwig <hch@lst.de>,
	Daniel Wagner <dwagner@suse.de>, Hannes Reinecke <hare@suse.de>,
	James Smart <jsmart2021@gmail.com>,
	Jay Freyensee <james_p_freyensee@linux.intel.com>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Thumshirn <jthumshirn@suse.de>,
	Justin Tee <justin.tee@broadcom.com>,
	Keith Busch <kbusch@kernel.org>, Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org,
	Logan Gunthorpe <logang@deltatee.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Matthew Wilcox <willy@infradead.org>,
	Maurizio Lombardi <mlombard@redhat.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Rick Wertenbroek <rick.wertenbroek@gmail.com>,
	Sagi Grimberg <sagi@grimberg.me>, Shai Malin <smalin@marvell.com>
Subject: Re: [PATCH 00/10] nvme: Fix 10 critical bugs across NVMe target
 and host drivers
Message-ID: <20261208095056.GA2933@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_015102_472023_4F7B7D3C 
X-CRM114-Status: GOOD (  11.72  )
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

On Mon, Dec 07, 2026 at 02:53:20PM +0000, Lee Jones wrote:
> These issues were reported by Sashiko.

Thanks for the fixes!

> 
> This series addresses ten critical issues across NVMe target (PCI EPF,

But honestly, compared to various actually critical bugs this is just
run of the mill bugs.  I wish we could stop the alarmism a bit.


