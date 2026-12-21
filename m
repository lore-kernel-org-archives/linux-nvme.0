Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27068606A31A
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 13:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m/Jlew/c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZyaIKADu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2nKWfHnLAi91oNMujycrX2lwPwPvApi1bAN5ccnFNQg=; b=m/Jlew/cNRYQ9i
	3yaTtua48wGy4u8Pje96p7eFmbnm2ZvKIUpjt7gVru6mZCQAwqcU9pPbeRXrZacoiZUr2YCJx2Xcf
	jj296iWYXatTdUoKtGOt+FOODTUOi19L6+uRjguv1Nf2MZqO7ZKBXZqgikSvY68Lps30C/bT4icZJ
	hvgF3YDh5tCh+woDqPvmju1E3c+0SrSup1XAcLBM+bfg/Urm0A+5od7kBgHUDFfahjK1c64ClKPRu
	EHJ9KgtoKDjQP124dgB5ZFWzLmavfeXm1WYArC+ZI9LcCRPtGVjJc/FLg/7QufFgHMCEFLFCZEluW
	WDyeokfAsEwzdEkjMtUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdKH-0000000862q-25UM;
	Mon, 21 Dec 2026 13:21:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdKG-00000008626-3riL
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 13:21:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AACB241094;
	Mon, 21 Dec 2026 13:21:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AE861F000D9;
	Mon, 21 Dec 2026 13:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859276;
	bh=2nKWfHnLAi91oNMujycrX2lwPwPvApi1bAN5ccnFNQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZyaIKADuQMVKkKKiM6/phrvtRPHV9QVq0VAwqaZ9ONxzw07P8Io7jPaEYnKVlOTRr
	 OmwXBJAGPP82G4r3U+x9ElS4SyAbZsCngv3zFxEbvyfaezrAod6V3nAUxlQnEO8St4
	 CZS59vXdlDvnK2F5v+jAaoNaHuWhvac8o9AytgPeKLogIZHyXpWzADI+emovCfjZqI
	 fWB7yWcA0jGfHHtWwr/Gu6PqP+qY/DaNqsUXhjbXHq3Fikieg/e32ElOQ8OGbGaxmz
	 YOS6BHLSI7RiuExOFyx+FA2s0+uR1PIiNaYc7JjNKKgLzRT4khs8CJRgulazpbh/pU
	 MAeGK9YMpUWqg==
From: Sasha Levin <sashal@kernel.org>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Cc: Daniel Wagner <wagi@kernel.org>,
	James Smart <jsmart2021@gmail.com>,
	linux-nvme@lists.infradead.org
Subject: [PATCH 2/5] nvmet-fcloop: unlink a local port before unregistering it
Date: Mon, 21 Dec 2026 08:21:10 -0500
Message-ID: <20261221132113.1887818-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221132113.1887818-1-sashal@kernel.org>
References: <20261221132113.1887818-1-sashal@kernel.org>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Root can make nvme-fcloop read freed memory through its control files.
These writes, one after another, are enough: add_local_port L,
add_remote_port R on L, add_target_port R, del_local_port L,
del_remote_port R. The next add_target_port, add_remote_port or
del_local_port write then reads freed memory:

  BUG: KASAN: slab-use-after-free in fcloop_alloc_nport+0x37b/0x830 [nvme_fcloop]
  Read of size 8 at addr ff1100010207ef08 by task fcctl/379
  Call Trace:
   fcloop_alloc_nport+0x37b/0x830 [nvme_fcloop]
   fcloop_create_target_port+0x2c/0x3c0 [nvme_fcloop]
   kernfs_fop_write_iter+0x2e3/0x480
  Freed by task 378:
   nvme_fc_unregister_remoteport+0x403/0x4a0

A lookup that races another del_local_port can read freed memory too.

A local port leaves fcloop_lports only on its last fcloop reference,
but nvme-fc frees the nvme_fc_local_port on its own count, in
nvme_fc_unregister_localport() or when its last remote port goes away.
For each entry it visits, __fcloop_lport_lookup() reads the names
through lport->localport. An nport that also has a target port keeps
its local port referenced after del_local_port and del_remote_port,
and del_local_port drops its own reference only after the unregister.

Take the local port off the list in the fcloop_lock section where
del_local_port and module exit pick it, before unregistering it.

Found while reviewing a fix for a report from slockdep.

Fixes: 72511b1dc414 ("nvmet-fcloop: add ref counting to lport")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fcloop.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index 8cb26c436e1a7..eb80738298072 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -1316,6 +1316,8 @@ fcloop_lport_lookup(u64 node_name, u64 port_name)
 
 	spin_lock_irqsave(&fcloop_lock, flags);
 	lport = __fcloop_lport_lookup(node_name, port_name);
+	if (lport)
+		list_del_init(&lport->lport_list);
 	spin_unlock_irqrestore(&fcloop_lock, flags);
 
 	return lport;
@@ -1789,6 +1791,7 @@ static void __exit fcloop_exit(void)
 		if (!lport || !fcloop_lport_get(lport))
 			break;
 
+		list_del_init(&lport->lport_list);
 		spin_unlock_irqrestore(&fcloop_lock, flags);
 
 		ret = __localport_unreg(lport);
-- 
2.53.0


