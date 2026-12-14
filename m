Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEE9606A680
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 15:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qXmnC4Yi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0sJyMsKUfWPiStesG5A9lCmbsIcI33zF+WEUZbLyGJI=; b=qXmnC4YiA7QB9vkdu3TokmgxAm
	dCDTcRH0m92lRZWGconL3bfNhwlDysZRpPGz04jDemIkFlq3adNSt0TxXmbTABqwu/OUIu73afQ2u
	X5DymAR8XY9czOkYwKYODSHo4homhH8Z0qwmLEPgIxquBBreLRd8Of68koA0K512PI+icylbup7ck
	FlOmMWazEQPB4W42xDgeY1BcVViCpBvH/5xicgNeI3rUBKytWfEELTTfUMQSTgG32RDEG6Kj/1afA
	bbKapXwF8wZEYCghQXNRkjnSea70WLYl+BU3OWlG/Tc5b6vDs8OQZd5hB3NZ1jQ9h39NUl1Xjsy74
	qgrJB6/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7e9-00000007yPS-2TGq;
	Mon, 14 Dec 2026 15:07:25 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7e6-00000007yOI-40G4
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 15:07:24 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5CEFC68C7B; Mon, 14 Dec 2026 16:07:17 +0100 (CET)
Date: Mon, 14 Dec 2026 16:07:17 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] nvme-tcp: copy data if splicing it fails
Message-ID: <20261214150717.GA3494@lst.de>
References: <20261214113736.31744-1-mason@kernel.org> <20261214113736.31744-2-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214113736.31744-2-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_070723_212634_D4A4359C 
X-CRM114-Status: UNSURE (   9.44  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So we're not getting the proper networking fix for this?


