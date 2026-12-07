Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB17606A31F
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 00:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gt0eAd9n;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hq5KbFCH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JBa2yTtoN3HgHidTCV1E7J6n9ewLhGXY5huWghSeO9M=; b=Gt0eAd9neBetmleCDPxyrPYB1y
	C7x/541zFIgkFAnJHzGyhwd0YLPNM88XhXqFYLsGv3ZKCv0o4qke/KPOPBi+RaVmN/vX+SluP1igm
	JL8HRoSSjfWzcVz2jm87Qlt4EriXfJ/5Sxx2tbcsXjnX+Tt5owFfTOU1SoAJfIMVybni0eWkVJav5
	jwbw+kHW2cZIG6bUxJqz4mH5NpIfckUnzMy4lvs2Hl231zY4M49hAkNlKHoBWthgNx4qpCwEnNHLr
	Xh8vvudXY7MNGflU6ERAkPmIL6fuGKeBLbLnaSE4zQN7TL/qtlaYNSSLtTN0sda4Bj4v+nTO3ISB4
	gITif9jA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaMy5-00000004HgF-3MVm;
	Mon, 07 Dec 2026 00:52:37 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaMxx-00000004Hfg-0KV8
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 00:52:32 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-386bd881d39so5061080eec.1
        for <linux-nvme@lists.infradead.org>; Sun, 06 Dec 2026 16:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796604745; x=1797209545; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JBa2yTtoN3HgHidTCV1E7J6n9ewLhGXY5huWghSeO9M=;
        b=hq5KbFCH17x/X43/0kS9G3Dh0C4r6sbkmM2IljvwDr5c+a7t5Sm5Z5+pB/2/tsqfY7
         flrTBKcZfmscElHA+KUkmcyM6++jtFtSEPwyLSmbvicpRp/dBlYSUHINuNZQa2EXXihe
         X1vsSyLcdgQdrcePJByFkM28UEfuW+7RlR+qJQUI2JSgfHh4DWoBg9aXLdntfnxUAq48
         su9IxR+QU6OfyftmFbVu/kJBnm4sC5D8rMcNdpA6FPAgUu5qYS/Cj4giLHH8dGSvY8PZ
         aolf/bG8O6y0Q47/wUCM2BfmBDuIuOgdxCwoFdUU2GUhXc8iQbltyGqHSDZRY+UXb6C2
         wDhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796604745; x=1797209545;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBa2yTtoN3HgHidTCV1E7J6n9ewLhGXY5huWghSeO9M=;
        b=OvkqycypYul5l4h3+d2DUdi6ym1CUZ+6GGH/oVmW4q2LJL72vdYQLeY9NuSfBikxzP
         NLeOQ+s7rR1dn4C37DuILoq/JlnmV9vSC2emXBly2unLhYiKxlyjr7Nbi7J0VoquCzaI
         xGQNYPCO5gv0kAu3C2k2MKeJxeoN9aPp3SNzCAnUK5Q8fnEGYZx5N3F8Qso4ggxOKmbn
         lKzG/xy5mqkqdmZQ6WyYBIU3uVcqS9QpxkRmYbwO5bDXtIqA8QLvgR75r8zAkHBHmnTD
         L+grRcfeN/M8dED6HUfQb5HDyUJ7bwjzxH8C90xWLiOyWMt4vsdwifxgFgVxhTSqKee1
         9fDg==
X-Forwarded-Encrypted: i=1; AL+hErEyjYOXWbkdQ8V7hOHLq9L8MxbeDH8cce7NG1plDjuN4pbhIlCH2S5FEP4lHayZTrlLVhYhkPwN0Wn0@lists.infradead.org
X-Gm-Message-State: AB4q+uF9vl+Mq3FZqIZqTXSiz4mNRVtcyf9aPnTNedeoOuQP53f+Fz9N
	Y9uIdc9sWq5hVZi7wt4ZeatbU/IKSqLcF4usND1l7swtO0Q+0GTDqF7D
X-Gm-Gg: AZFdTZc4J/DEbO5ozjqaQOUWhxg5EA/ha+AbTGC+gK9UbhsD5za3IzbJ3oqFtX0J74F
	B7ox3tEZid1sYKdZ3w01Balh7FyWiHIo6UWfaYWP7svb/83CU01+50y3yfadKx25/1oe0Ye8d5X
	lp3xzDFyFsJwXFMK8+zoME0m04ql97JhhGVLXxsayHX9t5WYeZTD3K+0sTpt0HP7ureeHmjfh3E
	8RT1qf6lis1lwM7nT2FP7rCqQHM/yQMdH43M9UGJ+HmCF0zf1EwVeP09hIYkYBRJca7lad2GwUr
	q9UWnio54km7VkaNN2oF5WSsIUfDxEKB5RaV3F8nShbR4xvbKERv4GEghJxOQ/+cBZ3iwMtqjjL
	gmXVs4VT6zfzjuvT4gLfJgRmKEPixGVg2yrL4Xq32MZ/xgg/AUsQ00a+Uq7Pz9MlNgTQF26AnZO
	naFMW3Ay9onXPOodaZRPTlhMMt434EdkuWUR0rcv14HY2zxVWEKgWn7sHC8yGwQPfGyl55pRkKn
	KJjMWShNjo5denw6f7Oyru+6Tgk+jSshaGTp7onGlgJR+P/iMDe78u0x03uljVFCrh/6zjpDGTS
	fRSMUYdo4hIusoNhkzUdnq5TMbTiyS1+n49hZ22hF/OEY6q/oFy1wyelFsT6JDKfbw==
X-Received: by 2002:a05:7300:c011:20b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38752130003mr11312041eec.21.1796604744390;
        Sun, 06 Dec 2026 16:52:24 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm32295227eec.17.2026.12.06.16.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:52:24 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Keith Busch <kbusch@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Pavel Begunkov <asml.silence@gmail.com>,
	Chris Mason <mason@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-pci: charge dma-buf map memory to memcg
Date: Mon,  7 Dec 2026 00:52:19 +0000
Message-ID: <20261207005219.2228793-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_165229_127117_15A81DB2 
X-CRM114-Status: GOOD (  13.89  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme_dma_buf_io_map() allocates the map, an 8 byte entry for every 4K
of the dma-buf, with GFP_KERNEL. Each dma-buf I/O context creates its
own map on its first I/O, and io_uring creates a context for every
registered buffer slot, so a dma-buf registered in many slots gets as
many maps, none of them charged to the memcg. For a 256MiB dma-buf, the
map takes 1MiB with the struct header. Registering one in 2000 slots
and reading once through each took almost 2GiB, while the cgroup, with
a 64MiB memory.max, was charged only 5.7MiB.

Allocate the map with GFP_KERNEL_ACCOUNT, as io_uring does for the
registered buffer nodes since commit 075d5837bafc ("io_uring/rsrc: charge
buffer arrays and nodes to memcg"). The map is charged to the task that
creates it: for io_uring, the io-wq worker doing the first I/O through
the slot.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: ce5e386c1108 ("nvme-pci: implement dma-buf backed requests")
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested in a QEMU VM with an emulated NVMe controller. A task in a
cgroup with a memory.max of 64M registered a 256MiB dma-buf from the
system heap in 2000 io_uring buffer slots, with one 4K READ_FIXED
through each slot. The dma-buf itself isn't charged to the memcg, as
dma_heap.mem_accounting is off by default.

  before: Slab in /proc/meminfo grew from 207MiB to 2.16GiB, the
          cgroup's memory.current was 5.7MiB, no OOM
  after:  the cgroup reached memory.max and the memcg OOM killer killed
          the task

Based on block-7.4.

 drivers/nvme/host/pci-dmabuf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci-dmabuf.c b/drivers/nvme/host/pci-dmabuf.c
index 3bba66d9e0e3..4fea4ad1ea45 100644
--- a/drivers/nvme/host/pci-dmabuf.c
+++ b/drivers/nvme/host/pci-dmabuf.c
@@ -39,7 +39,7 @@ static struct dma_buf_io_map *nvme_dma_buf_io_map(struct dma_buf_io_ctx *ctx)
 
 	nr_entries = ctx->dmabuf->size / NVME_CTRL_PAGE_SIZE;
 
-	map = kvmalloc_flex(*map, dma_list, nr_entries);
+	map = kvmalloc_flex(*map, dma_list, nr_entries, GFP_KERNEL_ACCOUNT);
 	if (!map)
 		return ERR_PTR(-ENOMEM);
 	map->nr_entries = nr_entries;

base-commit: 09dada7837ffd45e1622a56dad1b01c609a91d01
-- 
2.53.0


