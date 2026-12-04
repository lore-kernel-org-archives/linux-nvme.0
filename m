Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA85606A330
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 08:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bYa/YL9L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QvD8Jmu/7dLMoygeRKws2oALq0UvGQA7ditlQLsdyJM=; b=bYa/YL9LsLf8W849i+1t7S4bVx
	KlDkGOFEiIoYL/+z68+2ebgYhD/CJ1dCuOzxBmzP76/J0LWMmtF0+IVD+lCp4fGE2fbfn/MaQDRli
	KWuL9Aau7AIdiH1Cy2GrwNHDcrGgXveNetzKZmDjf29N9Yhv+jt2rzSmJ4SnAxgXOTQ5khn9FNlkP
	sxY4buvUDbdK26Wrn8hfDdiJazXBjOGjPkgipqX+mtkTacn9VMhapINmsxGbGPqQt78naUXl3DlOg
	qkMd5EA3+l2nZMPp9w6ja4luZTr5ORVk/WEfJQP4PScc712pvkvVxTiPVQ5ueoRyX94ruc08RAc5D
	V4RzziQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZObJ-0000000H76m-3Cgp;
	Fri, 04 Dec 2026 08:25:05 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZObE-0000000H74k-0fGF
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 08:25:04 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id BDA6C68B05; Fri,  4 Dec 2026 09:24:56 +0100 (CET)
Date: Fri, 4 Dec 2026 09:24:56 +0100
From: Christoph Hellwig <hch@lst.de>
To: Josh Hilke <jrhilke@google.com>
Cc: David Matlack <dmatlack@google.com>, Alex Williamson <alex@shazbot.org>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org, kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
Message-ID: <20261204082456.GA17602@lst.de>
References: <20261204015203.318020-1-jrhilke@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204015203.318020-1-jrhilke@google.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_002502_002928_48D9FF9E 
X-CRM114-Status: GOOD (  15.01  )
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

On Fri, Dec 04, 2026 at 01:52:03AM +0000, Josh Hilke wrote:
> Add a VFIO selftest driver for NVMe controllers. It binds to any PCI
> function with the NVMe PCI class code 01:08:02, so vfio_pci_driver_test
> can run on the NVMe SSDs that are common in servers, and on the nvme
> device that QEMU emulates.

Err, what?  I really don't think the kernel tree is the place for
userland nvme drivers.  Use one of the existing well-tested ones like
SPDK to write your tests, please.


