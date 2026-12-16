Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6511606A322
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 05:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=anu7kn7g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7xg0F2Zdxo/f1qpeJ8WInw8QtOMfoNSfx9dH+nrSm6M=; b=anu7kn7glNOityC6cEW6ZfbwD7
	NPVPo/KcJRxov5tOaKbyHaVFsYCzIvMAV3ytLLnBj2ebcKahsMyiBBEAhJC5zZKfM2eipg/BhhMx8
	bMylUNWY8QsjZ1X+GEiTesT270PLigmhfB1KQ3Xr6jSNE6dY0JjzgHybE2u8UquRAsscI83PH4m4E
	ziglrNgxQVzwnL+3o+Y8b+RcDuVK8wg/n6a6TleMd9cEGcWHjTEOe+H9QveOTbOfA/kbyQ8UqI8Hh
	0nOvRdWhh8sghun7ObqxS53Ovy3019cChLrEvRZTaKFx0j0UkZq/veyBV48t/4ybwp/UJnHxlb7xj
	FrsiQVNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdi0V-0000000CfRc-2dXk;
	Wed, 16 Dec 2026 05:56:55 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdi0R-0000000CfR2-1Vqr
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 05:56:53 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9005268D0D; Wed, 16 Dec 2026 06:56:46 +0100 (CET)
Date: Wed, 16 Dec 2026 06:56:46 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Pedro Falcato <pfalcato@suse.de>, Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Hildenbrand <david@kernel.org>, netdev@vger.kernel.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>, Christoph Hellwig <hch@lst.de>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] tcp: fall back to a copy at the folio refcount
 limit
Message-ID: <20261216055646.GA19945@lst.de>
References: <20261211172730.32051-1-mason@kernel.org> <ayEZoV8E4-V3V_J5@pedro-suse.tail5790ac.ts.net> <1797334866.1.33845.0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1797334866.1.33845.0@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_215651_544552_3B90F480 
X-CRM114-Status: GOOD (  13.87  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:48:34AM -0500, Chris Mason wrote:
> > Perhaps what we want is MSG_ZEROCOPY_MAYFAIL, which users can then use.
> > (or the inverse semantic, but I don't think it's useful to switch semantics
> > for userspace consumers of zerocopy)
> 
> MSG_SPLICE_PAGES is already just a hint, so its callers shouldn't need to
> opt in?  The existing comment says "Splice in data if we can; copy if we can't."

Yes.  There's no point in yet another fragmenting interface..


