Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A45B606A32C
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 06:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NfjQl56q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9IPP3YbOUVfFq9pYdc5QcmxQlDMGzASJTBHfOBcZwS8=; b=NfjQl56q/L/hvjVxD0V7Zy5K6H
	/IuommPD72Fo7WZKeVORpwi/pdyI8/UDTwFIeI9mABJdjSva8EvnDAQgWHlV262mzMcHbzvPMAwk4
	BJwpNdpnus/jtXDaNR871UOicXsQiYTfYbt/IehERIo/e3eQkeXhKBaA5x8p6j1Slhiq+D8EVtQGJ
	1u0NOXMNmatK3waYH1k8fC4PD42rkGT8bYEy6GORFNVxYlT0SSGeMM3BpbXvq6eivUWIOtYVUEpQj
	z0chd/ygVX4zPIXXOFktU1WH+MOAX86hitb4pHkuDmmnfQ8k2xjDvIWVi9gCsabnbR+jHRGWCWyOk
	IphagUXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczb6-00000006KPK-0gpb;
	Mon, 14 Dec 2026 06:31:44 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczb1-00000006KJz-2zYS
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 06:31:42 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 237B768BEB; Mon, 14 Dec 2026 07:31:29 +0100 (CET)
Date: Mon, 14 Dec 2026 07:31:28 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: linux-nvme@lists.infradead.org, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>, John Garry <john.garry@linux.dev>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Gomez <da.gomez@kernel.org>
Subject: Re: [PATCH v2] nvme: log ignored AWUPF once per controller
Message-ID: <20261214063128.GA7223@lst.de>
References: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_223139_917257_D5383AFB 
X-CRM114-Status: GOOD (  10.91  )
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

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

Sashiko reports an issue on hexagon, but that needs to be fixed there.


