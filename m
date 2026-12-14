Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAB7606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 07:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L99MhZfq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W397GxdTkd5nAxOk9+sVzlBAbz/eQynYeN5typVHFAo=; b=L99MhZfqofuGNa6Ox2aVeJmaT+
	fE3MxzcwMaDvgIeNlJZBlxu3vSkMVLwH1IqaOp6dFjkV7uyenWe5ZRIKzkvn/t8dyKqpi/lx79rTe
	wwRujuDsuAeQ0V4xkW3DbaItPFjxz7pfB8TzQzauulJ8U8oeZxPSdIPvv3h+8tFG5f5wTrVHjrFLB
	aLovIRTp9p2tyW/CW4Ig7Pdgwa6gT8iASCs80Ecg3fnfa2YWv3YvFWaR0yKJ5jsGkySnaJVC6rZ86
	ASNP+hW88CysNolM4H5d4tkxiUYS4NgUdchZoULPRkC57Z0Kdk1+n/OUD8f2IvmAug5LQQAOV7/vH
	6/v+gftA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Zp-00000006VgZ-0g82;
	Mon, 14 Dec 2026 07:34:29 +0000
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Zo-00000006Vfn-02dc;
	Mon, 14 Dec 2026 07:34:28 +0000
Date: Sun, 13 Dec 2026 23:34:27 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-nvme@lists.infradead.org, Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>
Subject: Re: [PATCH v3 3/4] nvmet-rdma: track the ESTABLISHED event with a
 separate flag
Message-ID: <ax-cAx7lLAK88B-I@infradead.org>
References: <20261213105846.1389508-1-shinichiro.kawasaki@wdc.com>
 <20261213105846.1389508-4-shinichiro.kawasaki@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213105846.1389508-4-shinichiro.kawasaki@wdc.com>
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 07:58:45PM +0900, Shin'ichiro Kawasaki wrote:
> Since the commit 000a9f4492ab ("nvmet-rdma: disconnect only established
> queues"), __nvmet_rdma_queue_disconnect() calls rdma_disconnect() only
> for a queue in the LIVE state. The LIVE state tells that the rdma_cm
> ESTABLISHED event was handled, because nvmet_rdma_queue_established()
> moves the queue to LIVE.
> 
> However, the following patch is going to defer the transition to the
> LIVE state to a work item. So the LIVE state will no longer tell whether
> the event was handled. If the queue is disconnected after the
> ESTABLISHED event but before the work moves it to LIVE,
> rdma_disconnect() would be skipped, and the established connection would
> be torn down without being disconnected.
> 
> To prepare for deferring the transition to the LIVE state, add the flag
> 'established'. Set the flag in nvmet_rdma_queue_established(), and check
> it instead of the LIVE state. No functional change yet.

Can we fit this into the state machine using another state instead of
a separate flag, or am I missing something that would make this
hard/impossible?


