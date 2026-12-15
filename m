Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23E0606A31D
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 08:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yhgy0qzY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wBpI2IG+rKjvAx2dVKC5NdxcX8ukGehV8FC2Qk+WNiI=; b=Yhgy0qzY/d+TdTD/SFiWKkabWE
	RGQnkquapXSxjBoT45CKNqUL9Woh5Dfnu+rCnmOcX5SVyeTRV+qJHLqrsveaWLp8LIfsGYOUNepIg
	q1GrpQCLgmrq3QttPULYIIvsxvNanXed9yHhMc2B/4tXuZQa8wcOs+cCEfttg4kI7EHQWmjv6hjIs
	d/PzNqzMDYeHE8BJnlZZD++tBDJxnSg9GOeI+QjmV8sOPP+1Cxj3TK2P9Jmhsmg0NAFwgI/OmdL/x
	JDhZEMJxqq1Ho0TBSy8Akfa2fUXYiNVpdRoC0cHjwpuX4ikNjaDsQqNhw2wVi2sNM2y9QKQ2kKupI
	wq6KIu6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNqv-00000009tgt-3zgR;
	Tue, 15 Dec 2026 08:25:41 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNqs-00000009tg2-1EYS
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 08:25:40 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0F51A68D13; Tue, 15 Dec 2026 09:25:28 +0100 (CET)
Date: Tue, 15 Dec 2026 09:25:27 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Josef Bacik <josef@bacik.io>, Hannes Reinecke <hare@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] nvme-tcp: copy data if splicing it fails
Message-ID: <20261215082527.GA28876@lst.de>
References: <20261214113736.31744-1-mason@kernel.org> <20261214113736.31744-2-mason@kernel.org> <20261214150717.GA3494@lst.de> <7968d151-1981-4b2a-8fce-66b0f2260252@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7968d151-1981-4b2a-8fce-66b0f2260252@app.fastmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_002538_488694_4012C164 
X-CRM114-Status: GOOD (  15.48  )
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:37:31AM -0500, Chris Mason wrote:
> On Mon, Dec 14, 2026, at 10:07 AM, Christoph Hellwig wrote:
> > So we're not getting the proper networking fix for this?
> 
> Maybe I misunderstood, I thought you wanted this form first and the networking one as a fixup.  I'm happy to send only the networking bits.

I was hoping to get it fixed in the correct place - networking.
But I guess we can carry this as a bandaid for now. *sad noise*

> 
> -chris
---end quoted text---

