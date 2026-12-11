Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD17606A31D
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 16:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MuMuI9/N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=upbPmT1LMxjPNnrM9qy/voBBoxaX0DURLN6xmYuJ9VE=; b=MuMuI9/NQACrBpE+vZvNF94sf6
	6icbn3FzpxSkFz/5K8xH/JRf9XgUloLGoJ8hzqJx2oy4VxFEJrzH3kPpHbzBMXuUdZrx9/46hWK4r
	exFWND9B8in9QVNkdypE1ekHr+dbNvpVSWXscGMNRdNp3u3gjD+QRzJVAqC04oXZZmSbvVo4Jx2fO
	WGp+I37BHxHZw4sWH6S39L/pYyVJnnEMNlBrSHDA9R0ihhgEDk+7aM+72gLteIKMOi6FW4OY3Bmv0
	7Woc+T1bWDaP+sdtHMeypcPhOb877OYRcdd2B7Kswu7Ud8jHo3YNYY3z9zC7EDJVVC3X1iN6dxetZ
	yX8vUS6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Dr-00000001Gt9-2KDx;
	Fri, 11 Dec 2026 16:11:51 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Do-00000001Gsd-2ypP
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 16:11:49 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 48F8468D0E; Fri, 11 Dec 2026 17:11:43 +0100 (CET)
Date: Fri, 11 Dec 2026 17:11:42 +0100
From: Christoph Hellwig <hch@lst.de>
To: Alex Williamson <alex@shazbot.org>
Cc: Christoph Hellwig <hch@lst.de>, Josh Hilke <jrhilke@google.com>,
	David Matlack <dmatlack@google.com>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
Message-ID: <20261211161142.GA26447@lst.de>
References: <20261204015203.318020-1-jrhilke@google.com> <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204091115.6a24dd76@shazbot.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_081148_896010_DA96D9E6 
X-CRM114-Status: GOOD (  17.74  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 09:11:15AM -0700, Alex Williamson wrote:
> > 
> > Err, what?  I really don't think the kernel tree is the place for
> > userland nvme drivers.  Use one of the existing well-tested ones like
> > SPDK to write your tests, please.
> 
> This is a device specific selftest driver, not a general purpose
> userspace NVMe driver.  We're implementing low-level tests around
> DMA memory copies and interrupt generation.  NVMe is an interesting
> device for this as it has the potential to support p2p DMA and
> migration.  It's also ubiquitous.

As have others using spdk.  I'm not going to force you to use
any particular infrastructure, but please do not add a user level
nvme driver to the kernel tree.


