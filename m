Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DA6606A334
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H3yU6WpM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYzVFuzg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=58mbsX/1o+We9osfXpG6ft5WI8piUL75eY/eUZszXSk=; b=H3yU6WpM1rtiG1
	1RNfMyKQTeyXp0QvB5O7r1W/yT5wyE2ltdYQhRhh6DoMnKQUYE+ma5MCcSuA5aN9FFC71b363gCkn
	m03Y3f77zyzcg4xa2BBx4NTZRmhkYgmfE+K4EtyCtYSn/1wkvgUTU/OsW1OgqXDQDx7NMZKjH42Tf
	8hMcFNvU62B5wdUZSyjk3+GjUYI9eylqmrlBJPSt7ZWxauQYLT0jd2u4sAruLpLJc1JuiM8bONqrV
	WZLtL3My9ZGGnnGVvT3iEqxYIabcd/Kmw6AGobICaqbNcSIt2Oo1qmdwpXiOQIUq7E1nQU43BSyTf
	pTkAKCrT852mMMlr6SMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa7f-000000064t9-3EJY;
	Mon, 07 Dec 2026 14:55:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa7d-000000064rK-3Pad
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:55:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8E119414D3;
	Mon,  7 Dec 2026 14:55:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A111F00A11;
	Mon,  7 Dec 2026 14:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655321;
	bh=58mbsX/1o+We9osfXpG6ft5WI8piUL75eY/eUZszXSk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mYzVFuzgmsQ0xCId7Zae7zi4BUe8xxpxrMeuRY2VWHAvT1jwUfjHHBGZ+wF4YikWD
	 1ZM2vSYl6iEIiCgOuAys+QI2rWAvafRYQEcvKuKw1nkp33xWCxLR8u5bJnCG7rPZ6f
	 Pu4JXSRZpgCbp3blIvOISA4c3oYyLmEK9VGMZU9XKW9aFXfp23rbad6cUCm1mGrygX
	 71yKarwpNyD8FCh44dURwzjqrptUTAb9vevoQr5hDT3QyyfAsdxO/nIaKBFQWdFNdw
	 flxmF8UnJhjHX0dys+uKjiEj8Pdhu5GjWGwWyhks2QpfPT652QWsb0l0pDkjE7hPE7
	 r8gyJ3is5yiDA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Matthew Wilcox <willy@infradead.org>,
	Maurizio Lombardi <mlombard@redhat.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/10] nvme-pci: Free quirk list after unregistering PCI driver
Date: Mon,  7 Dec 2026 14:53:29 +0000
Message-ID: <20261207145416.3697979-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme_exit() frees nvme_pci_quirk_list before calling
pci_unregister_driver(&nvme_driver).  An asynchronous or concurrent
probe running detect_dynamic_quirks() can dereference the freed quirk
list before driver unregistration completes.

Free nvme_pci_quirk_list after pci_unregister_driver() and
flush_workqueue().

Fixes: 7bb8c40f5ad8 ("nvme: add support for dynamic quirk configuration via module parameter")
Closes: https://sashiko.dev/#/bug/linux-749ff373-c7da-45c6-a84e-2ec5b7866ff5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/host/pci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index f8088d5aa724..06ee951777e1 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4573,9 +4573,9 @@ static int __init nvme_init(void)
 
 static void __exit nvme_exit(void)
 {
-	kfree(nvme_pci_quirk_list);
 	pci_unregister_driver(&nvme_driver);
 	flush_workqueue(nvme_wq);
+	kfree(nvme_pci_quirk_list);
 }
 
 MODULE_AUTHOR("Matthew Wilcox <willy@linux.intel.com>");
-- 
2.56.1.915.g69d5ec7298-goog


