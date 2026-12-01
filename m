Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1615606A320
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 08:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qVcs75fg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P27yVr1PNnHEZkZBSzxarPJApUXY4EVFXHPrtfo48EA=; b=qVcs75fgN7xH3E8mXhf+8It0EF
	eXLvESirqNy1y7LjVbfPFRAShX3PhOWif2WI2Ck99EDAbW+t+jV1xrQiYE6ffA0a6DlxQXYAf9pGs
	DgSeJCdmFH+IHxZR6lk5lt9Mr4dp7hesoUDBF+deyT6Uwc5MKNHe+GHkABlFz4t+ac6L8svHoJG2t
	6uVSLeFhC+/1UmkZiOOkFy9eKSXdI8PtgkkQuiQfJ/+cUvvGY1ygl8UZdKiz0QyGoCUmZLH6fJzh9
	Ghkwoz3l0p68ZGIja8JiNZDv0LZSCD7VrkRfok7gYAb6hATi2agUUXGub8zQqjVaLQuD+VD/i7gEV
	isxiB5kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIoL-00000006xcY-1klv;
	Tue, 01 Dec 2026 08:02:01 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIoJ-00000006xc3-24wx
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 08:02:00 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id F3B9468AFE; Tue,  1 Dec 2026 09:01:54 +0100 (CET)
Date: Tue, 1 Dec 2026 09:01:54 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, Hannes Reinecke <hare@suse.de>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: fix one-byte overflow in configfs string show
 callbacks
Message-ID: <20261201080154.GD26508@lst.de>
References: <20261130114711.842577-1-rongh7426@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130114711.842577-1-rongh7426@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_000159_711906_6D2E5497 
X-CRM114-Status: UNSURE (   9.59  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

Sashiko reports some additional attributes that might need a similar
treatment, can you look into those as well?

