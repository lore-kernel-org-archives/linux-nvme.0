Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E534606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 00:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HzH6UBVq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXyTFaDk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DYEgeBfRsA/wZfcDi5/nJrtQekvzz65CocfU+ryp/HA=; b=HzH6UBVqEgXPAD
	0isgaOO4+Kt6Kmk8qNhl9bdAXZbQLVJh9wQA1nX4x8lYGxR6F1YghY/d0+TXWqXOv9uNAu0ybXRVa
	VX2bt6X997O6BVb01qYdI71NkN+pS0IAHuhH+9FtWdIr7ob/oZ3yqir5YBgTn0dHlFvwvzdagnUpA
	5xdsKEMfZg1b4Y6T38kPVdta9iogcj2JU3PmZCfQgg2i3OzLphUgCrpWlRoFX34oDHcZm/8V2guWm
	fEuZbRuGvpzyZT+jd0yAk38h3Yx8Gjrxm+JQuIfzF70uXeCVZZVTd9XL69byzogygXT2XOb67vlxP
	hxAuEj13Vyfl2BKri07Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihlo-00000004py3-2psZ;
	Wed, 30 Dec 2026 00:42:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihln-00000004px9-0udy
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 00:42:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 19F56611D3;
	Wed, 30 Dec 2026 00:42:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7752D1F000D9;
	Wed, 30 Dec 2026 00:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591341;
	bh=DYEgeBfRsA/wZfcDi5/nJrtQekvzz65CocfU+ryp/HA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hXyTFaDkQh1sMHLXQxZxfTofBjZNOiFGIHs3MNjP8s8jSstL6PFYqw5zc5eJpmMr3
	 ySCFVGyLj6LF6WHTfn/RiEphBN7oKoF/Ff+E2yXbSK2T2gZEyz4gpPJ/shODLMb1XE
	 kyGWxztrme65b2Sdbaw9OHgs/iihpmfcZZac5pKCjsrf2AaUHkc+EB/SkghsPYmBjq
	 CBzOaLO54pBSAIyP4tpNdepZ+OMKj9hJq9p531T03Gc7ECX7DMh2EDSrIT3JhqrgML
	 ZGN9cIVaMxBvx+WFtcKPimQF+mj1ucYXoCPbNAfs9fKRHA+ld1EM1cfn/DivGJNG6k
	 sWiHJaE6eGBCQ==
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
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/4] nvme-fc: hold a reference to the remote port for the LS receive work
Date: Tue, 29 Dec 2026 19:42:14 -0500
Message-ID: <20261230004217.1613133-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230004217.1613133-1-sashal@kernel.org>
References: <20261230004217.1613133-1-sashal@kernel.org>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme_fc_handle_ls_rqst_work() can lock a remote port that has been
freed:

  BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x43/0x60
  Read of size 1 at addr ff1100010e0ef0b0 by task kworker/7:1/93
  Workqueue: events nvme_fc_handle_ls_rqst_work
  Call Trace:
   _raw_spin_lock_irqsave+0x43/0x60
   nvme_fc_handle_ls_rqst_work+0x4b/0x1860
  [...]
  Freed by task 406:
   kfree+0x195/0x500
   nvme_fc_rport_put+0x239/0x2f0
   nvme_fc_unregister_remoteport+0x408/0x4a0
   fcloop_delete_remote_port+0x202/0x2c0 [nvme_fcloop]

The work item is part of the remote port, but only the LS requests on
the port's list hold the port for it. Answering the last request drops
its reference. If the port has been unregistered, that can free it. As
above, the port can also be unregistered and freed right after that. The
work item still goes back to "restart" and takes rport->lock.

Give the work item a reference of its own. nvme_fc_rcv_ls_req() takes
it before it adds the request to the list, because a work item that is
already running can release the request as soon as the lock is dropped,
and drops it again if the work item was queued already. Cancelling the
work item in nvme_fc_free_rport() instead cannot work, as the last put
can come from the work item itself.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 14fd1e98afaf ("nvme-fc: Add Disconnect Association Rcv support")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/fc.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index f9e25261d408e..c634172d931f5 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1662,6 +1662,9 @@ nvme_fc_handle_ls_rqst_work(struct work_struct *work)
 		goto restart;
 	}
 	spin_unlock_irqrestore(&rport->lock, flags);
+
+	/* pairs with the nvme_fc_rport_get() in nvme_fc_rcv_ls_req() */
+	nvme_fc_rport_put(rport);
 }
 
 static
@@ -1764,10 +1767,17 @@ nvme_fc_rcv_ls_req(struct nvme_fc_remote_port *portptr,
 		ret = -ENOTCONN;
 		goto out_unmap;
 	}
+	/*
+	 * The work item needs a reference of its own: it uses the remote
+	 * port after it has released the last LS request, and it can
+	 * release this one as soon as rport->lock is dropped.
+	 */
+	nvme_fc_rport_get(rport);
 	list_add_tail(&lsop->lsrcv_list, &rport->ls_rcv_list);
 	spin_unlock_irqrestore(&rport->lock, flags);
 
-	schedule_work(&rport->lsrcv_work);
+	if (!schedule_work(&rport->lsrcv_work))
+		nvme_fc_rport_put(rport);
 
 	return 0;
 
-- 
2.53.0


