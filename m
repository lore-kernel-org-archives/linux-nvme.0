Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC69606A683
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 08:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ey3iu0/p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jB86znh0ucxiom9Wh/LcJCdTFpAlj8fSTGOWgicP9r4=; b=Ey3iu0/pACcnuGk5SqQHdxncgu
	B/qus+VVstt4SdT/rXEuKJnWRRQzwo7CQVOEJzmDdEkaC9HCM7YUmE7A/3Mc2TId+TSTY/k5+Di/r
	hAAe1iuFx0PxzG3s7kTcL9MbxTkcNnJMLCU3KLEmaHp7XBVD3V8DPdh0JiYflcd9wvSY6t7wuYiGf
	scKW8GeDLdSgbylnW2PTGwRtxep4WQ0ibz1VzGmUFKVGOIQD6A8YeT7+/4LRfl17QRNVzV1b5J3N9
	roMrUzm78oiqWHcjsAcRJHalZZEL06JM3cRReMEpUrevsRk2KJOGzNj0Zj1RUSBDVQaEXOrE+thVz
	1Xey3Y4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTKt-00000001bmQ-3JuM;
	Fri, 18 Dec 2026 08:29:07 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTKr-00000001blV-15N9
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 08:29:06 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5590768D1C; Fri, 18 Dec 2026 09:29:00 +0100 (CET)
Date: Fri, 18 Dec 2026 09:29:00 +0100
From: Christoph Hellwig <hch@lst.de>
To: Brandon Busacker <bbusacker@micron.com>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Sagi Grimberg <sagi@grimberg.me>,
	Weidong Zhu <weizhu@fiu.edu>, Chao Shi <coshi036@gmail.com>,
	Sungwoo Kim <iam@sung-woo.kim>, Dave Tian <daveti@purdue.edu>,
	"linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
Message-ID: <20261218082900.GA12640@lst.de>
References: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com> <20261216055909.GB19945@lst.de> <IA4PR08MB791158B094004D5F8B95357BC7D95E2@IA4PR08MB791158.namprd08.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <IA4PR08MB791158B094004D5F8B95357BC7D95E2@IA4PR08MB791158.namprd08.prod.outlook.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_002905_447920_0B1B83B8 
X-CRM114-Status: GOOD (  23.28  )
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
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 07:01:46PM +0000, Brandon Busacker wrote:
> I went back through NVMe Base 2.1. I don't have the TP history, so this
> is from the spec text. ETDAS (Host Behavior Support byte 1, Figure 407)
> says the host supports Telemetry Data Area 4. Only then may a controller
> that sets DA4S (LPA bit 6) populate DA4. The reason it's a host behavior
> bit looks like log sizing. DA4's last block is a 32-bit field (bytes
> 19:16 of the telemetry header), while DA1-3 are 16-bit. The spec has the
> host size the log from DA3's last block when ETDAS is 0 and from DA4's
> when it's 1 (5.1.12.1.8 and .9). So a host that doesn't know about DA4
> never gets an extra-large log or a different size calculation. That's
> the same kind of host-side handshake as ACRE and LBAFEE next to it. The
> telemetry theory of operation (8.1.27) also lists setting ETDAS as the
> host's step 2.

Ok, this is another of these issues where the spec people have the
misguided idea that "the host" is a monolithic entity.  I've been
banging the drum in the main technical working group about this a
lot, but my time / reach doesn't extend to the MI working group,
where I think this was specified.

This is a bit annoying as the entity that needs to understand the
new format is nvme-cli in our case, and we'd need to set the bit
for a new enough nvme-cli.  I'm not really sure what the right way
out is for this, as with containers we could even be mix and matching
old and new nvme-cli.

For now the least bad would be to revert support for the new format
in nvme-cli and go back to the NVMe-MI working group to come up
with a non-broken version of this, which unfortunately will take
a lot of time.  Better ideas welcome.


