Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E33C606A32E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 08:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r2gSQgrR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bmdeBRIZlfP+G0BQkujoMEQudcD3d/u9FuzU0PbYctM=; b=r2gSQgrRdquy9Q19mxxqMKRCR7
	JDdDpRO6n+/yLh03/aWGJNeot2UpU2mihkxKK/c+JAKrhdSCKOfXze3gDV+YpWa7mwag0hFj18hDi
	F039KdUYckTyyK6MhqgM0RSvhdxCJzn+6KHnMTdOZf7TB6/SlEAiiVTdsVOvLHpWuHTazxr40U6YR
	NpRVkmuDFBGetvMJpxsvYZeYTaapdm4KFidQNh+8Zydqp5ppoBG2pbPrRyKr++BNMzUH3tyJ0hPzp
	gJLBG8n2ipPMx24ajzcHf7GCi3JFI05BZY1K9IsprXZRRRSCN4Un2qsffYwMJNNKcud/1DaJhucs9
	+rhTUJJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeThv-00000001gzu-3MMb;
	Fri, 18 Dec 2026 08:52:55 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTht-00000001gzS-1v84
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 08:52:54 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1FD9868D1C; Fri, 18 Dec 2026 09:52:49 +0100 (CET)
Date: Fri, 18 Dec 2026 09:52:48 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Al Viro <viro@zeniv.linux.org.uk>, linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvmet: fix the LBA data size of file namespaces on
 overlayfs
Message-ID: <20261218085248.GA12953@lst.de>
References: <20261216135451.226307-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216135451.226307-1-zwwe1f@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_005253_643807_16B7D07B 
X-CRM114-Status: GOOD (  20.26  )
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

This isn't just overlayfs but proper usage of the file system APIs.  So
please update th commit log to a short and to the point one describing
that and mentioning overlayfs as an example.

i_size has the same issue, so please also refactor the code to do
a single vfs_getattr that is used to query the size, block size, and
later on also the dma alignment from your other patch.

Bonous points for a blktests test case that actually tests all this.

> +/*
> + * The LBA data size of the namespace: the block size of the file system the
> + * file is stored on, from 512 bytes up to 4k.
> + */
> +static unsigned int nvmet_file_blksize_shift(struct file *file)
> +{
> +	unsigned int blkbits = file_inode(file)->i_blkbits;
> +	struct kstat stat;
> +
> +	/*
> +	 * overlayfs does not set i_blkbits, but its ->getattr reports the
> +	 * st_blksize of the underlying file system, usually its block size.
> +	 */
> +	if (blkbits < SECTOR_SHIFT &&
> +	    !vfs_getattr(&file->f_path, &stat, STATX_BASIC_STATS,
> +			 AT_STATX_SYNC_AS_STAT) &&

Just use getattr always, no need to do the wrong way first and if that
fails do it the right way.


