Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F459606A33B
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wbc2RtB2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhXb9eY2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eIXbFa/8clIse8Qg2KaBaEWYTTZob4+ODpIw7Qa0wxI=; b=Wbc2RtB2aRhh6bj4pa2jj6sL7b
	Iyqe4tWGeCUnmoEcB94Ddke7C40ncaTiOWFU5TlfYFT1VH8ND3aPlBajf1qiMU8wwf8RD67Hwqyo9
	hji2f+CNL4FzzxTl6npw7KJFApp9/UhumIAyMJ/IjyGtiitt1lfnDl3qstB3uhHpIEc6Nur2Dwvl2
	bG6YvUYySipfOOxetm7YnVEqbEaWdAjglP/c+UUvVD+jWT2AGlcYGFFl9mTfG2r/Wwls+phcn1FVI
	qlxjTD1A3C9wsn4jWTl4mA4ACE7+PhChZIYq9ttZAVDuAn9Q7KaUOHNdxJPvhHboXjyELypd5KyMI
	Z+EihljQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarwo-00000008gnT-3Xd5;
	Tue, 08 Dec 2026 09:57:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarwn-00000008gmm-26Y9
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:57:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A43EF624A1;
	Tue,  8 Dec 2026 09:57:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DFE81F0092B;
	Tue,  8 Dec 2026 09:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723840;
	bh=eIXbFa/8clIse8Qg2KaBaEWYTTZob4+ODpIw7Qa0wxI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YhXb9eY2K4LeQcRtAsyYcygpcy4WHXlgqORklxl07G3HKcaF6dRBkuBP+yD+QvdjM
	 FUggK1lf1J/w57gr5LjT0JX4ejYOO6bvYGohPSImE3bhDMMmX76mQzj/syQNkMoKuu
	 oOC8PVdZ4ruXcGvugRmKZBbBXWfSusy8qKlGVlwo3oonNOllaXEImQvwtFnr0FoEiv
	 8dxaTlaXc2Qhc9v+wVvW50UdsFYPRpdUupoy2qQFsoQgFw4vSLOy8kP5UhQN5TUAJm
	 U70Gvtj2GKoF4IssXj8GH1oCib0W5CgDGpN/RTkqT2sTSesxhl7k30zL8EDcjBTqmh
	 E2yZBCBxo7bMw==
Date: Tue, 8 Dec 2026 09:57:12 +0000
From: Lee Jones <lee@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: linux-kernel@vger.kernel.org,
	Krzysztof =?iso-8859-1?Q?Wilczy=B4nski?= <kwilczynski@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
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
Subject: Re: [PATCH 00/10] nvme: Fix 10 critical bugs across NVMe target and
 host drivers
Message-ID: <20261208095712.GP12361@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
 <20261208095056.GA2933@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208095056.GA2933@lst.de>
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026, Christoph Hellwig wrote:

> On Mon, Dec 07, 2026 at 02:53:20PM +0000, Lee Jones wrote:
> > These issues were reported by Sashiko.
> 
> Thanks for the fixes!
> 
> > 
> > This series addresses ten critical issues across NVMe target (PCI EPF,
> 
> But honestly, compared to various actually critical bugs this is just
> run of the mill bugs.  I wish we could stop the alarmism a bit.

Sorry, didn't mean to sound alarmist, just descriptive.

These are reports that Sashiko reports as "Critical".

Suggest this just go in as for-next as usual.

-- 
Lee Jones

