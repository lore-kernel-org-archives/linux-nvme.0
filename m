Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBCF606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 08:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EBW9tM08
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VqlGDyOXoNKpsnbYpRt932YPx5qDbRJk892qX/H/5RI=; b=EBW9tM08InDSStCLULuAPyTcLH
	kBh08G41ET4MthnUcyz0bB/ySE75uoDChvRmJ1Xh0omU+YjlG2SQtqZ0VusjRF5rqBSMAzDXJfmtF
	TWvGOutiUqW2bEAIRglLOKH/sJcND48TXc+U4NIGxxKhbcNaFGMTVUEkV992oKDUC4TQkdOuu1pqq
	ZNAcN+1xTQBqtoQgT8HnLgWDBCHD43tYd2iHT6uk2Bhppk2SSEc5czVuvFx3wW0NQRb1qcIPjtxVI
	rweDUUhC5OnTevxxG6xw9zJWsJlIVeHxHC+jq1ucyLVjY3i6Eq+DBeN2KJFyPq5WDcZxob+bEt6/V
	qbvAHKUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvHK-0000000A5gH-3K1z;
	Tue, 22 Dec 2026 08:31:26 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvGo-0000000A5KP-0m3C
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 08:30:55 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 052FD68D7F; Tue, 22 Dec 2026 09:30:47 +0100 (CET)
Date: Tue, 22 Dec 2026 09:30:47 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Brandon Busacker <bbusacker@micron.com>,
	Jens Axboe <axboe@kernel.dk>, Sagi Grimberg <sagi@grimberg.me>,
	Weidong Zhu <weizhu@fiu.edu>, Chao Shi <coshi036@gmail.com>,
	Sungwoo Kim <iam@sung-woo.kim>, Dave Tian <daveti@purdue.edu>,
	"linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
Message-ID: <20261222083047.GA12956@lst.de>
References: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com> <20261216055909.GB19945@lst.de> <IA4PR08MB791158B094004D5F8B95357BC7D95E2@IA4PR08MB791158.namprd08.prod.outlook.com> <20261218082900.GA12640@lst.de> <ayVVDFmvzpiNP1pr@kbusch-mbp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayVVDFmvzpiNP1pr@kbusch-mbp>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_003054_395360_4247632D 
X-CRM114-Status: GOOD (  22.26  )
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

On Fri, Dec 18, 2026 at 08:45:16AM -0700, Keith Busch wrote:
> > for a new enough nvme-cli.  I'm not really sure what the right way
> > out is for this, as with containers we could even be mix and matching
> > old and new nvme-cli.
> 
> Why not just always turn ETDAS on in the driver? I understand legacy
> applications won't know to look at the new field to see where the log
> really ends, but is that a problem? I think worst case is the device
> wastes some time generating a log the host doesn't care about.

If that are all the issues always enabling it should be fine, but leaves
me really puzzled why the heck the MI group even came up with this
host behavior supported bit dance.

> > For now the least bad would be to revert support for the new format
> > in nvme-cli and go back to the NVMe-MI working group to come up
> > with a non-broken version of this, which unfortunately will take
> > a lot of time.  Better ideas welcome.
> 
> Oh, so the MI side can toggle this on/off from under us? Sounds racy. If
> kernel owns the feature, we can prevent in-band races from different
> user space programs, but nothing we can do about out-of-band.

That's not what I meant, but now that you mention it, host behavior
support vs out of band MI commands is a minefield.  Urgg.

