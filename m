Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D06606A6AB
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hcqjg8NP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFHMh5c4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lx2vX6kfGoYCoo4BQT0zBNBTdeGRXUv3BLj7fC+Kpqg=; b=hcqjg8NPUwNY5x
	id62krh7GVrMJxZNmCLHwWWie3z3T52K7xYxyOZsIddW/3esnFo4i/rtUSkhO88LoGOz6A1F1QWS8
	q6IxlWftzu6nTbBquoVkQTuL0hy7jfFWZVojQDn5acdrxBsnu5OapGFm/FVkPX38wdzD8eYKFCR/D
	PzO4OOxhuCwZkb4KY/XxHoDvEZEEvux3Qd3BSuKkRt9g+VKOjXFNaITZPQmPRAC+7CBYrT5fRtZnN
	vapsgcnJMK+xrunBr9+I4Ex/JuIOhPa1UJnfGh9hONFNNlJj6K4SxfCm1VQxeVskRPmGvrUTgh4xH
	GIl15C4IuoNWb9rOKdFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa7F-000000064an-3v6g;
	Mon, 07 Dec 2026 14:54:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa7E-000000064a1-1KHx
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:54:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 173CE41ABB;
	Mon,  7 Dec 2026 14:54:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63B551F00A13;
	Mon,  7 Dec 2026 14:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655296;
	bh=Lx2vX6kfGoYCoo4BQT0zBNBTdeGRXUv3BLj7fC+Kpqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fFHMh5c4QUL+atE+jlvuRRqs4CbIVLPp8BeOZ2bzg/QRt8bSUDZYq6TBPhNeT5SVf
	 WTldlTBHF+X55VsgW4Z1/KdkhXyppvKFvJv8z32jJ4JqzAz8DLNvsRlvzZQr+HCsYs
	 Qu4B/52ku9sNPYH2jjYHs8n5hlctdm/y0OaFM2zWpobqqowzuGTgBJpDrvRQ9+7MBq
	 ePnGVFPo0FCY2ptkg3QQAIGP6KQbVEdzc48JYXRg0sa8GdVd4qVlTjUSGsxTJEZWPj
	 moD06p1TPGsZPnZcK+nWzdaM9b25Ga45iM10fIbivdx0lrXEiKY6KOufrIt2kgvKeS
	 N0rgFM2l/1gHA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/10] nvmet: Free namespace via kfree_rcu_mightsleep()
Date: Mon,  7 Dec 2026 14:53:25 +0000
Message-ID: <20261207145416.3697979-6-lee@kernel.org>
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

nvmet_ns_free() erases ns from subsys->namespaces and frees ns
immediately with kfree() without waiting for an RCU grace period.  A
concurrent nvmet_req_find_ns() under rcu_read_lock() can load ns just
before xa_erase() and dereference ns->flags or ns->ref after kfree(ns).

Free ns with kfree_rcu_mightsleep() so RCU readers complete safely
without stalling per-namespace configfs removal with synchronize_rcu().

Fixes: 408232680707 ("nvmet: Fix crash when a namespace is disabled")
Closes: https://sashiko.dev/#/bug/linux-a674b331-ed9a-4029-b6d0-2a1abec4aaf0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index e31d65228c11..4a8c1b989f5b 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -711,7 +711,7 @@ void nvmet_ns_free(struct nvmet_ns *ns)
 	up_write(&nvmet_ana_sem);
 
 	kfree(ns->device_path);
-	kfree(ns);
+	kfree_rcu_mightsleep(ns);
 }
 
 struct nvmet_ns *nvmet_ns_alloc(struct nvmet_subsys *subsys, u32 nsid)
-- 
2.56.1.915.g69d5ec7298-goog


