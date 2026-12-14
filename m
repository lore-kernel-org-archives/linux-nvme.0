Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719D9606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 06:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hoaehdBR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+q4u9Ix2SZxLdqV/xGvzTVlwsvJjY4R0GvwYyvFU+7M=; b=hoaehdBRCmZpe6d0NnKnBKWlzS
	S7hvdCDM6hMXQudqnjRVpuyCtvY7G8w5WdJagfz0IvvpZ/Doidav3sNeydIqQRYQxk8ly5ZA/27si
	sS5aCFsTJS9kRMejCrWQEqLD7F/Ozhd6QkWV0/DYGRHAUj8GS9H+1tc1cq2eLiDqmy2D/cZmhypGs
	+33XY0sHRtbw5A+Vn8HM55t/8weMTyxiUC0we/nZhzbb3nRR6QhAvw3lg5HDl/z1gTho1y51vjMSS
	52HsfSdkoyS6H2nBRqBd6G+fpBJiG+YgZpQ+7uwJ67SmPmTlui1A9YzZTKFwXV60mZT9ED/exgnuw
	taWMgdRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczqV-00000006NBa-0foH;
	Mon, 14 Dec 2026 06:47:39 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczqS-00000006NBB-0HKI
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 06:47:37 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8C0F668BEB; Mon, 14 Dec 2026 07:47:32 +0100 (CET)
Date: Mon, 14 Dec 2026 07:47:32 +0100
From: Christoph Hellwig <hch@lst.de>
To: shao.mingyin@zte.com.cn
Cc: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: Re: [PATCH v2] nvmet: reject an overflowing SLBA in the bdev I/O
 commands
Message-ID: <20261214064732.GA7604@lst.de>
References: <20261212160321829IiLzJZHW7tIxAKQaoFeF_@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212160321829IiLzJZHW7tIxAKQaoFeF_@zte.com.cn>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_224736_254763_9F0BFEA7 
X-CRM114-Status: UNSURE (   9.14  )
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

and thanks for sharind the code instead of duplicating it.


