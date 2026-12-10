Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BB5606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 16:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oVTspM5r;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxZTb0kc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PQaRLyn0EpSV/MidjwfCpRBWoQys0+QtoxbAbv59TVo=; b=oVTspM5r1FSCutkL25gSAG7zCL
	fTnowiHF8EJwG7DuibPi+AvlSx/gD72Nxctvo1Ke09icWO/cctXdzVz82QIY5qwpaLpImpxUX9DoY
	p+NWvdwkYX+Q8uKNt0HJFEg5IhKYVCwLOZHf2mmDUcxazEVj8CP2V5U8fdZEVbY4qJK2FqIthekkQ
	JQfLeqqu/0ZpnUDjLemIwYSKFAuAvJGf4Ce7Ziyoxm2BiaU5H1GI5uW+EQ5DjwQ9umzsR9At5RQKb
	9Sk8ntynifx/QLBC1tsm3HgMpG4MKkxv+jMEuKZnijXY+6Xn8EkstfK0HAUE5cYCVWeL0JPyP5JWI
	+q14XTpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgp4-0000000FvHP-1BA0;
	Thu, 10 Dec 2026 16:16:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgp3-0000000FvHG-0Kcp
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 16:16:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 341B96258A;
	Thu, 10 Dec 2026 16:16:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C047C1F00936;
	Thu, 10 Dec 2026 16:16:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919403;
	bh=PQaRLyn0EpSV/MidjwfCpRBWoQys0+QtoxbAbv59TVo=;
	h=Date:From:To:Cc:Subject;
	b=JxZTb0kce39PHDQmaS6smcKDZj4ISKNZzxb2G55f2FYjTE6NIwUK7n00XM4PNb6ZF
	 Hnva5ze757uEnieJ4wP0pERtLc4lN3SRIWmMDICvX15yRnWeh7oI+sReldG1j3dcXl
	 g/a48WAwhuwvgCQ6XHG3B/jdKPgat7cCQnpWq6jENzwbKUE0PAm5DzP9S/6lKOK6cp
	 OEgH/1ZPtO7UF6aMV9cV3riSLeWzCxT/myGk5NiQWUmY8uIwMtQl+S56c5G8gYoO9/
	 bNjeMZt0ifH4UdTXH4D2qeW8onqqdelOv3XBAlITy5/wr554HBNLDXBiACPxoIJZnM
	 A8QpH2Lo/tTOw==
Date: Thu, 10 Dec 2026 09:16:42 -0700
From: Keith Busch <kbusch@kernel.org>
To: axboe@kernel.dk
Cc: linux-nvme@lists.infradead.org, hch@lst.de
Subject: [GIT PULL] nvme fixes for Linux 7.4
Message-ID: <axrQajSMMNCcTFl1@kbusch-mbp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 9125f5e11f5f22500bda18311a09df4a6b13665d:

  Merge tag 'nvme-7.4-2026-12-03' of git://git.infradead.org/nvme into block-7.4 (2026-12-03 17:11:19 -0700)

are available in the Git repository at:

  git://git.infradead.org/nvme.git tags/nvme-7.4-2026-12-10

for you to fetch changes up to 8a2245e89bc0a3178e90e7aee8b7b2816bf042b1:

  MAINTAINERS: remove bounced email from nvme-fc (2026-12-09 11:26:31 -0800)

----------------------------------------------------------------
nvme fixes for Linux 7.4

 - Remove inaccessible entry from nvme MAINTAINERS
 - Quirk to address a data corruption

----------------------------------------------------------------
Keith Busch (1):
      MAINTAINERS: remove bounced email from nvme-fc

Omar Alzand (1):
      nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Micron 2200

 MAINTAINERS             | 1 -
 drivers/nvme/host/pci.c | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)


