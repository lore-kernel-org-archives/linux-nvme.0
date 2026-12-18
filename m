Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B103606A331
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 08:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H5ucJJBB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=NZmY9TvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yGAnePiedzfJsj3bIK7Sru8x+yLkqK58SYk9f1q5q+c=; b=H5ucJJBBfiQls93kNHHR8kI7xt
	VNEWS68Q4qdLJBifa1zFRzOGkoP6YksZu3zpIacCsmH6d69k9Rge6CqPa5Sfwoi7GyojZf5GYaIqp
	rjPO57fVc6Jk4qR7HIAM89tTT0QuUARCSCWrBg3wVMej9CkgFuGV/fNR05dHqffVODtKWeBGfTHMc
	Nyl9A2zd3PVAqF6SzARMOxXnkTkND4O8b5JDzvF+HisfNWsFinSNw4iGWoI681Cu2i7JDlxPGk1gC
	KxMcowEfKjW39U3SMb7zlx1rRB0tH3ECeF04LT9NC73DXWSWK19yti1TQd/uXV1IKG7XnldzbOv0l
	jIJiQ1xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTkz-00000001hjZ-2zd1;
	Fri, 18 Dec 2026 08:56:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTks-00000001hhT-1n4F
	for linux-nvme@bombadil.infradead.org;
	Fri, 18 Dec 2026 08:55:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=yGAnePiedzfJsj3bIK7Sru8x+yLkqK58SYk9f1q5q+c=; b=NZmY9TvRa2tsEZTn4mBtEE1WQ0
	pOjgmsDURKqIVk9OP4ajbgyt0FqV4ez4K4y2eWPFmVLIPQNzq38QXczqJSEzB2yZRapaNQc7eH/g9
	RZEyx0V++mvtm+p33i5WA3p6MZTXqM9qAMDVtyRbQ/dcw2s20+6VouJHnnE1wK8/9UOnNClz4pFD/
	y3YEKUJPM3huENkKRMoIB3UXAhdZZhtsEtZUR/f5KAiX7w84L/+B9GzHjpFVXXmYOlZFJqBj3zT97
	2r9ZPayxyfGyOKEXwdBFE1kkqE9rlc/lVvKbMVVVuaFae9iHzhzBQ8LY6zzXprK+dD+1tvgvBvDRV
	J5h5HcAg==;
Received: from verein.lst.de ([213.95.11.211])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTki-00000008MMM-3LVS
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 08:55:56 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id E632768D4F; Fri, 18 Dec 2026 09:55:45 +0100 (CET)
Date: Fri, 18 Dec 2026 09:55:45 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: reject nonzero controller log offsets
Message-ID: <20261218085545.GC13020@lst.de>
References: <20261216154339.96508-1-bugs@stellman-greene.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216154339.96508-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_085548_764300_31A9069D 
X-CRM114-Status: GOOD (  13.49  )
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
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:43:39AM -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> nvmet_execute_get_log_page() accepts nonzero LPO values, but the log
> page handlers read from offset zero. In testing, a Supported Log Pages
> request at LPO 16 returned duplicate data, and a SMART request at LPO
> 4096 succeeded.
> 
> Reject nonzero LPO before calling the log page handlers and stop
> advertising log page offset support.

As Sashiko explains we need to support this for ANA.  So we'll need
to actually implement the non-zero log offset support where it is
currently missing.


