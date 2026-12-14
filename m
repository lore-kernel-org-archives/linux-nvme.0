Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C229606A32C
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 06:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pijpE6Q1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=HxpYJDMA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=pijpE6Q1Iyb4lTHCJh0zXMiAgs
	z9Cx7OzJVg3APfnBPDO/wcuUcDKXrPZ5U5r08Mij46Z1JRmuh7nf46rmpPrQzpona/MocEoVzONr4
	I+ipkT/8HIW/SMcL0gRageZxyvYl7E0c/NHMpynGNEKHVYmFytImyvZIrfsxxYiopcN4ZCxlATEXz
	k0vTaDvj4diqeWGgc7Oo8cx8i9BkDAQmIllfmMuYoMNPGfU5Nmtu9rivT3mJk5BYPdm+9+4WXUXha
	l12/LXP392aXhKR7OSnbUAeit6e2vBId33d5IATnL9BAzrcZVkVZrlB6yzbreXwOgHUKr9RQxFW5f
	kytGzFmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcztA-00000006Nc1-0Q0F;
	Mon, 14 Dec 2026 06:50:24 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczt8-00000006Nbi-13Ni
	for linux-nvme@bombadil.infradead.org;
	Mon, 14 Dec 2026 06:50:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=HxpYJDMAzu8prNENrBIg8mtZeQ
	7SvxkzePRJD7Nhm4m4yPZkvPi4+DgTUd+doxUHPdPCODqkChlrhbSAgVOs04Gb021pAMEk2mzUZem
	+R1qiyrjlSEexzIvLDC4owEm56VFpbxcUOdymTGZhCe4e3nJKq4kO8bUA7/GBMuBYoAnKDLrMmEUz
	OutwoLhXiSCJ4oJfNobZksq5nEYq6orJfw5Y3BBSyxjssCp3oQgiAM2DqZ57stzyMFr/TUkieggN+
	v2jfIv6U1wQFch6c1RzJzOyVR0oO1kpjUpjGegJHuRNrkuKG9c7p2Zy1iIFBR2qIQfYyEQ35l04q7
	PmFg8iXA==;
Received: from verein.lst.de ([213.95.11.211])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczt5-00000004LXW-1Esk
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 06:50:21 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id B03D468BEB; Mon, 14 Dec 2026 07:50:16 +0100 (CET)
Date: Mon, 14 Dec 2026 07:50:16 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet-rdma: reject inline data on admin queues
Message-ID: <20261214065016.GE7653@lst.de>
References: <20261212032435.8982-1-bugs@stellman-greene.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212032435.8982-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065019_556948_A2805239 
X-CRM114-Status: UNSURE (   9.71  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.0 (/)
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

