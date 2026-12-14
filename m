Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E04606A32D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 06:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CMUq/m5q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=CMUq/m5q/tRH+Bodn8FLIJ1KCr
	TwOM7sIkxt+oPi+GsdkFK6BZsDgEr/gdpByQ7ybGiPw+eD8BUOue+C+wq5pbQE1bLxDbTbhF0nq1A
	HR6+sN6t6PkY4VBnPhkAt9RobXJOvL7uajl53UUqiglN40SdKEJmZGIwq1yDxnKUKWQoH7tRP8zuu
	1w7oI9gmiL3yb+D7biUlt2kStvHEfLDtqYuLnE637ZLRdQkwTsJTZp13iVC1kk6ZGB0/zh9hkvUwp
	Ta23C87OQTBQ7Ht5xUinJuTLpOFFwtx/qpZ9NrufbrYTgyQk+Y77epgw9YyvhKSk/C0pCKAoSsoJC
	VfhkjEug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczgw-00000006M0J-1pBh;
	Mon, 14 Dec 2026 06:37:46 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczgr-00000006LyU-1A6O
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 06:37:44 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7899468BEB; Mon, 14 Dec 2026 07:37:37 +0100 (CET)
Date: Mon, 14 Dec 2026 07:37:37 +0100
From: Christoph Hellwig <hch@lst.de>
To: Jiahao Luo <luojiahao.fs@bytedance.com>
Cc: linux-nvme@lists.infradead.org, kbusch@kernel.org, axboe@kernel.dk,
	sagi@grimberg.me
Subject: Re: [PATCH v2] nvme-sysfs: avoid overflow in ctrl_loss_tmo_show()
Message-ID: <20261214063737.GA7377@lst.de>
References: <20261213065343.3890162-1-luojiahao.fs@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213065343.3890162-1-luojiahao.fs@bytedance.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_223742_995102_872002B5 
X-CRM114-Status: UNSURE (   8.49  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

