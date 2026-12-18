Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F4C606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 07:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wOkcD6gZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0wapQyHWuBh+oauzMZV9YJSdzMqSyFPXX238LJFog24=; b=wOkcD6gZ/kv7c4/vKZFsLiyL1x
	MSzE2L8NmOSVptnvBW2JewCSMUndSXkqqvAJ83gEBKOXLt7UPjg833P/g9RjywRJcFTaxIojtWszR
	Ig01tsZJU1I8vVOntL1meir6z5duqm4MFofXEX/EUriyH3/BfH71kRKCDih7zcEYPjPMpaLGOS8Wj
	PyAXAZgRPAmtlgRWjIStSxdS55xahfh4oF4wzeRQX6UIpEj/qtnFEIKZ8+iSMjoM8WAY295SIzeTV
	3N9uYLqTHPjf+SCcmFwbUBTEZG1AGvBXhh1v2Mcs80Jmqd7yNicdkN0zJ9aTuvSQgjBypGkLTOvN8
	m3I3lulg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSrp-00000001WQ2-1GJQ;
	Fri, 18 Dec 2026 07:59:05 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSrk-00000001WNM-0Fpg
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 07:59:03 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 43CFC68D45; Fri, 18 Dec 2026 08:58:51 +0100 (CET)
Date: Fri, 18 Dec 2026 08:58:51 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] nvme-loop: set dma_alignment from the namespace backend
Message-ID: <20261218075851.GA12127@lst.de>
References: <20261217143505.401025-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217143505.401025-1-zwwe1f@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_235900_255755_287E6871 
X-CRM114-Status: GOOD (  19.61  )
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
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Multiple issues here.  One is that we should not add infrastructure to
the nvme host code that is not backed by the spec just for nvme-loop.
So if the backend has a higher DMA alignmen requirement than the dword
requirement in NVMe, we should just refused direct I/O in nvmet, either
entirely, or on a per-I/O basis if that helps.

> +/*
> + * Direct I/O hands the pages of a command to the file system, so the memory
> + * alignment it needs for direct I/O applies to them.  For a file system that
> + * doesn't report it, use the one of its block device, if it has one.
> + */
> +static unsigned int nvmet_file_dma_alignment(struct nvmet_ns *ns)
> +{
> +	struct block_device *sb_bdev = ns->file->f_mapping->host->i_sb->s_bdev;
> +	struct kstat st;
> +
> +	if (ns->buffered_io)
> +		return 0;
> +	if (!vfs_getattr(&ns->file->f_path, &st, STATX_DIOALIGN, 0) &&
> +	    (st.result_mask & STATX_DIOALIGN) && st.dio_mem_align)
> +		return min(st.dio_mem_align - 1, PAGE_SIZE - 1);
> +	if (sb_bdev)
> +		return bdev_dma_alignment(sb_bdev);
> +	return 0;

Also duplicates of this code need to stop.  Please add a dumb
generic STATX_DIOALIGN and wire it up to all the simple block based
file systems instead of poking into file system internals here.


