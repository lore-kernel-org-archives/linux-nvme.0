Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F33606A683
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 00:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KZTCWzUA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntC7DjGo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oMubHFrVcSH9G4bWH8qsiRVGqGqQnLSa3bK47M9dSyk=; b=KZTCWzUAx4Osc8Eubi57YSemi7
	G3hRJbpN8fYEnUxM33SShzOmp1tG+FV35FcRVnXEji+DAkO1/gRp7m8CKiweJzgF4HmgOZu8tmM+C
	nfHq6xnH70sW9T5PCNJ4myFZANIC4/M1+F+4lLQ6jjSzbqXdNiaumHDP60JMQwXTFUdxHqV8df3N6
	M3jWc5UOdXitlu5E/vrrbRIypoVB9C7Im27GUw/K9h3a/BhQeGot/0HIoeSPe1zajix8pQzRX7d25
	eH9YOFrlyADcCqp6K3ayNTeGxM1SDfjMiimjcBgDS+bfn3T7dWcHvpWHDe/ZCuZw/1xuEVXqPO4IR
	zwADSLIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihll-00000004px1-2Trn;
	Wed, 30 Dec 2026 00:42:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihlk-00000004pwv-3q9l
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 00:42:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5312B41FC1;
	Wed, 30 Dec 2026 00:42:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9B31F000DA;
	Wed, 30 Dec 2026 00:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591340;
	bh=oMubHFrVcSH9G4bWH8qsiRVGqGqQnLSa3bK47M9dSyk=;
	h=From:To:Cc:Subject:Date;
	b=ntC7DjGoNXVzNOWUaEb5BXsOlx4grXV88JkdDFX0pg2D47smwqTmbSDZdkBho8bVi
	 6urFeS/+Aatt0Wov1M/VElQKX3kKsnWnoyoXX5gTNpfUWhPGcO/3hiIssy6LoiWyXN
	 gdCywcG2RwRBtCVlgw6MbVfh5oQBUTzaoaf1JhAyJ0xwokP8yKbxgitqXcSrUhmS5K
	 noa9I/7x2W8nSCuuZ6HsjoLokXKyeWvGHIIIZfaMUI/nXPeMKSHkOT1q5AOBUzrTZ7
	 VRQ/rlnc24us2Jr5SfdH5XS8lCZV0j3ELJYOgQ9ILY26XjJeFtyssPigA4R/+AnYJH
	 EHFmRfWUWpOkQ==
From: Sasha Levin <sashal@kernel.org>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	James Smart <jsmart833426@gmail.com>,
	Hannes Reinecke <hare@suse.de>,
	Justin Tee <justintee8345@gmail.com>,
	Daniel Wagner <wagi@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 0/4] nvme-fc: fix the work item that answers received LS requests
Date: Tue, 29 Dec 2026 19:42:13 -0500
Message-ID: <20261230004217.1613133-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme-fc answers the LS requests that an LLDD hands to it from a work
item of the remote port, nvme_fc_handle_ls_rqst_work(). Four things
go wrong there when the remote port or the controller goes away while
a Disconnect Association LS of the target is on its way through it:

  1/4 the work item locks a remote port that has been freed
  2/4 a reject is given to the LLDD in a response that was never set up
  3/4 an accept can be sent, and freed, before it has been formatted
  4/4 the reject of an older LS reads a newer one that can be freed

With nvme-fcloop and KASAN the first three show on an unmodified
kernel: 1 when the remote port is deleted just as the host has answered
the LS, 2 when it is deleted just as the target has sent the LS, both
within a few rounds, and 3 with 64 controllers on the port and a
real-time task that keeps the work item off its CPU. 4 was found by
reading; it needs a second LS for one association, which nvmet-fc does
not send. The oops of 2 has been reported from blktests [1][2], and
commit dd677d059838 ("nvmet-fcloop: Check remoteport port_state before
calling done callback") took care of one case of it in nvme-fcloop.
That check is no longer needed after 2/4; it is left alone.

The blktests case of [2] still fails with this series: it also hits a
use after free of the LS request between nvmet-fc and nvme-fcloop, which
needs a separate fix.

Tested in VMs on nvme-7.5-staging and on mainline, and with the first
two reproductions on 6.18.y and 6.12.y. Not tested with lpfc or qla2xxx.

[1] https://lore.kernel.org/all/21255200-a271-4fa0-b099-97755c8acd4c@work/
[2] https://lore.kernel.org/all/atBXOkGBUE5FxZXO@shinmob/

Sasha Levin (4):
  nvme-fc: hold a reference to the remote port for the LS receive work
  nvme-fc: set up the LS response when the LS request is received
  nvme-fc: format the Disconnect LS accept before it can be sent
  nvme-fc: take the LS command for a Disconnect LS reject from that LS

 drivers/nvme/host/fc.c | 47 ++++++++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 18 deletions(-)


base-commit: 51eeae9c13d686c90cde96159302b5c8b959b523
-- 
2.53.0


