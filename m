Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0253D606A327
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 07:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bk7EMBTb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uO/7lLJfQA92IeW6A0CmsP2AkiqS+D9abvBrq5TVSuc=; b=Bk7EMBTbNpStiipQ7qHT0uQIKW
	GMEBINlDMv3CwtWJyJ5Cnflf20Oy0aCLMsuffWwflrMtTHdKfFNx0tLxjmGPAyKwTL6kvo23LctwG
	d2alcZvMBEqTbFdWeiWaKFbauRxed8S5zvAO4UxeP17cVJmUIn5c6skTCX1IecVe0G1auoBLIRLkF
	dclBhl0P13pSkDWdmm3DeX5zFHhd5wI7Emb/olHPkgaFbIR8BWt9xPRBzQad+AqRSzOlBfSOwtDHj
	aA5XuBamMLtncluu20wDci9by7Mmfn/9zN5zOydhsduGXRyXcvIB00k4petmft0kZFNe56ezKmqBp
	0h8mHW4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Bh-00000006Ole-0pNF;
	Mon, 14 Dec 2026 07:09:33 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Bf-00000006OlM-0EvW
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 07:09:32 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 372E968BEB; Mon, 14 Dec 2026 08:09:27 +0100 (CET)
Date: Mon, 14 Dec 2026 08:09:27 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Hildenbrand <david@kernel.org>, netdev@vger.kernel.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>, Pedro Falcato <pfalcato@suse.de>,
	Christoph Hellwig <hch@lst.de>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] tcp: fall back to a copy at the folio refcount
 limit
Message-ID: <20261214070927.GB8167@lst.de>
References: <20261211172730.32051-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211172730.32051-1-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_230931_244952_B354843A 
X-CRM114-Status: UNSURE (   8.97  )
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

Yes, I think this is much better than dealing with very unexpected
errors in the callers:

Acked-by: Christoph Hellwig <hch@lst.de>


