Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBD5606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 15:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bHwu3s79;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzghZwSJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D0wyN5Pm8HuxAGzm/GGaHcBTNDOB2wg8lyjqZoW0kDY=; b=bHwu3s79ZYKzALNHgaXBMKSVfg
	Mxia0MhX2J5ouOdiICCOZLRKG7T2jz4Wtsc5XdVUQApstyt1flli16wbxDXp7ADFD/2xSrBlQrfy9
	GImVaht36IxpaLVGN/R5809+7QYkW2imarS25r9b76g2iab3gNsadelCGG1sE5dU7fNexiZNW0INL
	9tfV5xzROors/CEj8QeisLVUTDpHPZ/xEJk8EQTt2r0LhmULjiWwP4Z8x14U5Dcuy5X1waRKs+hCO
	y/JRdJ4wPR+VMvPLw2ZAWnsf472qdhl+hiPPPSmYzf7Ad/6moBAUisZZuyaotz2PyINv8kGOgjFG4
	eH2G7bHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea97-00000002y2q-1Fzc;
	Fri, 18 Dec 2026 15:45:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea91-00000002y2h-2tkb
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 15:45:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BEBAC62725;
	Fri, 18 Dec 2026 15:45:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17A201F000DD;
	Fri, 18 Dec 2026 15:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608718;
	bh=D0wyN5Pm8HuxAGzm/GGaHcBTNDOB2wg8lyjqZoW0kDY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PzghZwSJ9xiq/TtuIqWQuuqtRg3tQN/VXelC6esPt5BdFIUIhpaQMYY1RxFHo/A9Z
	 0tZ8F28htiUeWYLsIaGRtyFcPGL0kYqht9uwfx044up83PddculLtFhtNVS+3FzPKz
	 igrz+aLJDtUlW3EugDaCwOGyjouk8ATBzgOj+XxaPmvP6MiRTQ81HVQMFNYNRja8QJ
	 kGwUSsvvD4eJw/HP3i7mDP2GNbx9tkW5K05ImUFh+MKGBMfTzo3B/VJb96HNjOBZrO
	 f9faRrlvcgCf2RIIwIFX9r6EXdrTcSqCJSSXVhTiJMtiddYHyRaHWZ5eZ/Q3bf0GQ0
	 xW8SB/+mVMPIA==
Date: Fri, 18 Dec 2026 08:45:16 -0700
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Brandon Busacker <bbusacker@micron.com>, Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>, Weidong Zhu <weizhu@fiu.edu>,
	Chao Shi <coshi036@gmail.com>, Sungwoo Kim <iam@sung-woo.kim>,
	Dave Tian <daveti@purdue.edu>,
	"linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
Message-ID: <ayVVDFmvzpiNP1pr@kbusch-mbp>
References: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com>
 <20261216055909.GB19945@lst.de>
 <IA4PR08MB791158B094004D5F8B95357BC7D95E2@IA4PR08MB791158.namprd08.prod.outlook.com>
 <20261218082900.GA12640@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218082900.GA12640@lst.de>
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 09:29:00AM +0100, Christoph Hellwig wrote:
> On Wed, Dec 16, 2026 at 07:01:46PM +0000, Brandon Busacker wrote:
> > I went back through NVMe Base 2.1. I don't have the TP history, so this
> > is from the spec text. ETDAS (Host Behavior Support byte 1, Figure 407)
> > says the host supports Telemetry Data Area 4. Only then may a controller
> > that sets DA4S (LPA bit 6) populate DA4. The reason it's a host behavior
> > bit looks like log sizing. DA4's last block is a 32-bit field (bytes
> > 19:16 of the telemetry header), while DA1-3 are 16-bit. The spec has the
> > host size the log from DA3's last block when ETDAS is 0 and from DA4's
> > when it's 1 (5.1.12.1.8 and .9). So a host that doesn't know about DA4
> > never gets an extra-large log or a different size calculation. That's
> > the same kind of host-side handshake as ACRE and LBAFEE next to it. The
> > telemetry theory of operation (8.1.27) also lists setting ETDAS as the
> > host's step 2.
> 
> Ok, this is another of these issues where the spec people have the
> misguided idea that "the host" is a monolithic entity.  I've been
> banging the drum in the main technical working group about this a
> lot, but my time / reach doesn't extend to the MI working group,
> where I think this was specified.
> 
> This is a bit annoying as the entity that needs to understand the
> new format is nvme-cli in our case, and we'd need to set the bit
> for a new enough nvme-cli.  I'm not really sure what the right way
> out is for this, as with containers we could even be mix and matching
> old and new nvme-cli.

Why not just always turn ETDAS on in the driver? I understand legacy
applications won't know to look at the new field to see where the log
really ends, but is that a problem? I think worst case is the device
wastes some time generating a log the host doesn't care about.
 
> For now the least bad would be to revert support for the new format
> in nvme-cli and go back to the NVMe-MI working group to come up
> with a non-broken version of this, which unfortunately will take
> a lot of time.  Better ideas welcome.

Oh, so the MI side can toggle this on/off from under us? Sounds racy. If
kernel owns the feature, we can prevent in-band races from different
user space programs, but nothing we can do about out-of-band.

