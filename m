Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C510606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 19:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UrScmcBp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZ021SX1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gUfxnxgBqBmFtRQa5P7RgVBWdyYwqXGY89LQoegpunQ=; b=UrScmcBps1ah/7jz93aE5h0UHq
	g98GgT+o86hzaWJI6V8LyMctrabzDfBeOsKF1XC0X5OHnHCHPcedZLK78wEN0lpO61FIkTT+5uY3z
	N/qhQ/ZGYtIQliLWJMjGNZPgZCpLslqERoRuC8a0GG/7vhrMilGNZALmIO9ZI11+ic1UYxsaR6lrv
	ZXgUrX++uGPWJNdFD+1VQHR2JeK53EEzXN93PBRYIJHHPQ/EUZvl78+0bRERhfoTzx15K4a+Ckzak
	ZDbmm1vKaeNHIr/Ipgp976fDEaFFpM9Qvub8rstAd8RnsAX9O6/Wt/MS5Q8NdR+F5D20cX9AUp+Fs
	Annl0l9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk2y-0000000GQyd-1mIb;
	Thu, 10 Dec 2026 19:43:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk2x-0000000GQyD-35k8
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 19:43:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 23E47605F9;
	Thu, 10 Dec 2026 19:43:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7CF21F00936;
	Thu, 10 Dec 2026 19:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931798;
	bh=gUfxnxgBqBmFtRQa5P7RgVBWdyYwqXGY89LQoegpunQ=;
	h=Date:From:To:Cc:Subject;
	b=GZ021SX1IbKAtDK27dt1KDSou23Sjbp3pJO4QomtscygEknHC97Cy8wLgJTb8rVah
	 z+l+GOKx9Q4M8Z5exiqZubFVphNd22NRC2E8bHCt+sOXA6lLfzUG2EM8esT8OScvb9
	 jRqpcJ+RgMAjKkTs+jzdP7YvHSi0WVU9OaAaqgPM0XNex5hjk/6A4EYzMpf8e2Toub
	 oVwqvhXdRlq77AEZf17BcitQ5aAf+8TrUsTNROZRuyO4NAmZLNAtZ8w5ersU29X2di
	 CfRRZt9hq3tvGqH9ajnQi9i0GZrGPTJjDX+yczaDqfl+1VFCQGSbcg6BN7cI150gjk
	 Ot5WBVtczhmuA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 3B84F780043;
	Thu, 10 Dec 2026 14:43:18 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:43:18 -0500
X-ME-Sender: <xms:1QAbazFfTaUcOT2Z9McClWBhL1HU78q6I79sFClNQPmdUXV70EiSWA>
    <xme:1QAba7JhMgAXWt5JMByYrx2Nq0N-X8SncvFyge0Wtzg32zOmBnG32R_zbgnYV4Cwa
    mfpWfUg-br8Q5nF_EiyRTCVbzFL491WSDr-PmuwJQy4tBiZ70wC0lWa>
X-ME-Proxy-Cause: dmFkZTEerqEgxPEurMsfEchMg6/4b23vc0d/lgoDRMpoGp+Ej7inX5CXuqca5/elpa3/vz
    3qLsU9QLAnVCrNCJpKOiT3jrK3HGJlNGZSmIOcz5Xd1xYCz8acAA5TYXVEypOyA/7RoQSO
    v82YJLekQUlyeRaXpOS6Ruwm58cLJpYY5y/OeimG1Nomda7yTLKvKaFNAfKWHNqOlBV72Z
    BaJHcHypxtrnganOUTvw2SupnjgojwQ+PTmf80jwkjyRJ0arQMimTEsR8jLGuuP10403eI
    m0J5iHcY3T3d44HHdGSanqsnoDRtikAL9VOlRgUwtdEg6gpCCA23tFWW8gtWdDJv5HVLi3
    QIfTnDD0hQFKisV3r8WGnMKB90+yFpN1OrC7gCSuMokUM9ZwXv0Uk/SnX5ppbHHkOgjyQE
    TTlBNJ+Y9lXQMjaFnnECpHy+6YhsYg6IYYNvZB9p8nI9BHl0i09MsdJzgBukkGGXNFRCo5
    FJvEx7C4ek+zOiaeRtpyxAB/rKh2I5diLH/dMkkufh3h9HXFgzphcDUFfboCWRgkTHZ3Li
    SCO2edvNkYJZalwJGQ5+Av1u785m3NujKRhaA27zNj/t+1n2W/TwnQ7xP2QhZXiq8vwNXS
    GR3578FyQelYfeEbTU+6duiWr268COJC40aooDC5iP1Xnmn2/JaDkwaYM2Hg
X-ME-Proxy: <xmx:1gAbazUuOOPhgwu-BMGt7L01L068rtoNr2QrZXNlyuZjH-mOkhEHzA>
    <xmx:1gAba8AA7dhzMnU8MT127D-5EYE10r2UDBmbVblqX_KZtdmq23fjrg>
    <xmx:1gAbawHOnEWMvgMtiLuiYfPK4zkP2TN6OePX2xiIEkI1aH-UqLoeWA>
    <xmx:1gAba16DkMOvNVja9NxFQK03Y1hiqBg3F3OvH93oE5R17WzFYV3Xug>
    <xmx:1gAba-mb3CweQCb675qiEjTtsOpPpNM3h-4KjTlc3evBpI-OdHLWPis5>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id CE032F60088; Thu, 10 Dec 2026 14:43:17 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AjZGq0g2lqTs
Date: Thu, 10 Dec 2026 14:42:57 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261210192717.31744-1-mason@kernel.org>
Subject: [PATCH 0/3] nvme-tcp: fix data corruption after a failed send
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

These are AI generated fixes for data corruption in nvme-tcp.  If a send
fails in the middle of a PDU, we move on to the next request, and the
controller takes it for the rest of that PDU.

Patch 1 is for a regression in v7.4-rc6.  Since commit 7cdb6670b716
("net: skbuff: limit folio refcount when splicing pages into skbs"), an
unprivileged user can make the send fail.  Patch 1 alone is enough to
stop that.  It looks like iscsi_tcp and drbd get the same -EFAULT, but
they drop the connection, so I left them alone.

Patches 2 and 3 fix older bugs.  A send can also fail on a live
connection for other reasons, like kTLS running out of memory.

Patch 3 looks a lot like Josef's "nvme-tcp: start error recovery when a
send fails" [1], but it doesn't replace it.  It leaves closed
connections alone, and blktests md/001 passes.

Two existing hangs aren't fixed here:

- nvmet can hang if a connection ends between a write's data and its
  digest [2].  Patch 3 adds a way to get there, because we now drop the
  connection when the digest can't be sent.

- It looks like a reconnect can hang in blk_mq_update_nr_hw_queues() if
  a queue stops working while a rescan removes several namespaces.  A
  truncated PDU can still trigger that.

The bots tested these with reproducers, injected send failures, and the
blktests nvme group over tcp.

[1] https://lore.kernel.org/all/20261029155252.2332266-9-kbusch@meta.com/
[2] https://lore.kernel.org/all/20260912053921.49151-1-kumar.shivam43666@gmail.com/

Chris Mason (3):
  nvme-tcp: copy data if splicing it fails
  nvme-tcp: don't splice the header of a PDU with data
  nvme-tcp: stop sending after a truncated PDU

 drivers/nvme/host/tcp.c | 47 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 43 insertions(+), 4 deletions(-)


base-commit: 15e8f9651c2027eaee7a0db01a8a219876f47287

