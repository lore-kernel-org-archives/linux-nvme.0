Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A9E606A337
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 07:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hsm8hcOz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EhjY/In7Lsj1uuTxQYxKxiIKWs3RuYC7pfXr2c3kGN4=; b=hsm8hcOz1L7cRMd+t4Gwu/EeaD
	7XmtXYr8aZSFKrxQw45l7VPQxpZdSaJApJybhLmiY38+V+4cBLRi77eNflYZh/p6a9gCjseriYzMz
	DikerSdvAbxdwQsFuFUF6/vi+3JnVr0p74WZOeApT8lbi476jAVjFrhA6GG3AK7fRFMrH9wbYlRFY
	2k6MsjXyYMsZD6ZPJFXz1DVEl8qprvxyvfxzIzJci7wLPgsY0Zig6pLI4enf1vdJSSY2wDPYur/4e
	66kumQOQYs/8V3Nl5RLX04QoFlJrMgRgyC8RJTof+WjNc0iEVUfE/bUvn9e16g9gpmuS2YdkPKzFs
	GaslgdyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfu2o-00000009sIW-0KrD;
	Tue, 22 Dec 2026 07:12:22 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfu2l-00000009sHq-3hcX
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 07:12:21 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id E56C968D1C; Tue, 22 Dec 2026 08:12:15 +0100 (CET)
Date: Tue, 22 Dec 2026 08:12:15 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2 01/11] block: stop integrity walks at the end of the
 payload
Message-ID: <20261222071215.GA8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-2-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217162413.3308252-2-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_231220_068904_C3AEF646 
X-CRM114-Status: GOOD (  13.95  )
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:24:03AM -0800, Keith Busch wrote:
> From: Keith Busch <kbusch@kernel.org>
> 
> Passthrough attaches the integrity payload to the first bio only, but
> counting the integrity segments and mapping them for DMA walk the whole
> bio chain and dereference a NULL payload on a second bio. User space can
> build such a request with a vectored command whose buffers have
> different page maps, like system memory followed by p2pmem, since bio
> extraction stops at the pgmap change. Stop the walks at the first bio
> without a payload.

This feels like it is going the wrong way.  Either we need to limit
the passthrough code to a single bio for I/O with metadata, or the
passthrough code needs to ensure the metadata is properly attached to
all bios.  Otherwise we'll have to deal with special cases like this
everywhere.


