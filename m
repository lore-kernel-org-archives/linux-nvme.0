Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E7C606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 03:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jZs64YP+;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eypkIMda
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qPQtKjwSPQWKeIuB2TcwcNpQgGAVXLH7gtC+FFxXGfE=; b=jZs64YP+KRStVoUSmwDS6F0EzK
	4bnGPOpA6krsu+KKxuaC2W4ZFFTT0Fo0ELnVn2lbtZ0jqTFrrtDfhLzw44U8PN5yfBAK/eAyXzUqD
	mtRacssy7A1BqPa5hP8EZN4qx5UmiG+IvdwnVwjGKttGq16zQVT13cQFXYrTJzZTRzowtXMae5OIZ
	qoAbvQvjsdE02IzOpmpa46EjsUbyvZXMJs8H5k6Z4383Ij+NtoyBhCoYz86iV5sRo8m16Nu9Vulgz
	/jlJxiTDw9puPtUITyE0Qah1a6fUN4yolpQNJ/HAMxVKZKWo4rDADugVkJoR8DE9LVRVV/zm+lBQG
	WnzUiuOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcaa4-00000003w5m-2Yqn;
	Sun, 13 Dec 2026 03:49:00 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcaa1-00000003w5S-1RUf
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 03:48:59 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so70572a12.1
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 19:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1797133735; x=1797738535; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qPQtKjwSPQWKeIuB2TcwcNpQgGAVXLH7gtC+FFxXGfE=;
        b=eypkIMdadkQ9RJDC1IxMOm/kQ6o1KW60GnPr5U6sp5ALpR91r5zqcJku2AWtzaCDqt
         Ey31kheadl/jFCwOLxbMxu10tUn4WDvhAuD2a7ZqiBCapjjncd2u8zJO1Cu5YiGj093A
         By4KK2mdYJZ4jt3+MLAZybGuK0JaHpqA/2Qzw+MENJG5ijHf+MWajK5L0qWNnTNc0iU/
         sO5Uwq6azdJjpUAOWoEHDA12BvaC8xiavEWmQUpB9/TzLBtCIJlZZOrwG8GXtJNG2Z1o
         dpGeExjZpW1GjA6K4Cycfo8C+uqc45eDC2DMwShAS9tlK8njY+U3KIrOCVII9EpGbarD
         JMbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797133735; x=1797738535;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qPQtKjwSPQWKeIuB2TcwcNpQgGAVXLH7gtC+FFxXGfE=;
        b=aJRay6xYVnScxaoHiMSu1zPmXQE2d8C8VDmpwHiS+hzCVks+M2yCk7BTMk/lDs0tYj
         zETFf/vc2uGU9hSfwmgnauBXI/ri2QlF9retX/RgLm0JyI1ksdA7UvKXUQh8Ctypl9Ci
         HEHOWnlSGCy4lbOct44lINxxbwVPjVOt6m9uLE/Jk0+LABKj9af3f8C7Rbx19ME1Xe5X
         PM8EUmYcQdZ9fw2vcmbu1RnSUhyjxKq6GwYfSO/CpTRImcsp9YWIrwgqgJOIHz/KEapO
         hS3RPAwNOQxyBrQLnFanPcJKdbpAlfhXCpZrwO5kZ9b0Ft+Jd5fUcp2FE2DnDdF1G8g5
         HkfA==
X-Forwarded-Encrypted: i=1; AL+hErF5/IrV8/i/2WAN8s7gzFDUeJC3Ru1dvQRMYAQ5+ZLy7jswKAuvR3vlvD2nLCbBPDysd0UE3uIgPi0z@lists.infradead.org
X-Gm-Message-State: AB4q+uHkTpY5EnoUpbzEQR/5cSOoNqBgJ/IZw7RtMyLeIdxm3E8TD4cP
	1w22R/QC5pcMHEdoHaxrgdNKmdH6is2KDEJF04ddWS0jRRMKj6JYRaUE/fnnIT+aeEK6AVapD6a
	aH2xY9wg=
X-Gm-Gg: AZFdTZf1M6sKkkikGxYm6H6a8LNYdPqNgxdzWjqw1bk/Qx9fJ1TAJAffE8oAuEg22MZ
	yYSK7c2X7DxWZmoUkDr+0J1+7EnWB1UEDK3v5r8niiAsNdodY6vfC9uJ2YABvRPRdB0VWl6ee0k
	LpvO7ZRrxkTWqStr/UvDzKnc7SemNylTqFwieL93VPdJUc8VSOq5NsPycvsbWPqVokNMYt//h3J
	E18w9gBmpGgGXJxZbxKh+OmIy9SB4D9kH/dY586mawsOVe+KEu79y0UkMAJiQFcIpE7QPxKgZ85
	g61YjwT6U9xXTrxxmPR0BrVPJLszOhK4Wzz72s1ZAIQxrQWMSG9D3cyWJKIESsN8BBPQjUVNMsX
	JQTojI9AJRaRGZIf/6ePFhtmyoD2xWkFsRiFjoKvrcCJTHY/3QZRUf4ls8xzLcvYTIq58CIpWom
	PF5PWmSbPxb7Mubxslpl1CF32EdmesmRN7Wi/oEtEm0xqzNKRHRh7s9wSAmWB2O3SzRVoftVOqa
	tTmWVUQZv4JLaE5mWTu9/8MzlodnsW+tnfoPsNzRTuCV4DFdZ2+bGGIcrTB4Tl+/O+7Cw+yXwmN
	ccj14CpNtpQhVUWXLAeUn7/6u1tGL0OQhsRRXz5w2uwy5mUMCKDhZEHDeuq1IJ+4wArfy2fCmMv
	waM5feGmmf8ERBplhaqiWowORIr1CVbVzJgUSEQ==
X-Received: by 2002:a17:90b:4b:b0:3ac:ffb8:1809 with SMTP id 98e67ed59e1d1-3b8e06d01fbmr2125634a91.39.1797133735498;
        Sat, 12 Dec 2026 19:48:55 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:3615:487a:e6ec:82f2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc431b44sm6163975a91.4.2026.12.12.19.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:48:55 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: axboe@kernel.dk,
	linux-block@vger.kernel.org
Cc: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] block: don't hold the RCU read lock across ->poll in iocb_bio_iopoll()
Date: Sun, 13 Dec 2026 12:48:47 +0900
Message-ID: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_194857_518220_6C5B9321 
X-CRM114-Status: GOOD (  20.12  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

iocb_bio_iopoll() calls into ->poll with the RCU read lock held.
nvme-tcp's ->poll handler takes the socket lock, which may sleep:

  BUG: sleeping function called from invalid context at net/core/sock.c:3910
  in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 154, name: x1poll
  RCU nest depth: 1, expected: 0
  locks held by x1poll/154: 4
   #1: (rcu_read_lock){....}-{1:3}, at: iocb_bio_iopoll+0x25/0x130
   #3: (sk_lock-AF_INET-NVME){+.+.}-{0:0}, at: nvme_tcp_try_recv+0xcb/0x520
  Call Trace:
   __might_resched+0x31c/0x520
   lock_sock_nested+0x47/0xd0
   nvme_tcp_try_recv+0xcb/0x520
   nvme_tcp_poll+0x141/0x3f0
   blk_hctx_poll+0xf0/0x1f0
   bio_poll+0x1a4/0x480
   iocb_bio_iopoll+0x78/0x130
   io_do_iopoll+0x4f0/0xd20

The RCU read side is only there to keep @bio from being freed while it is
dereferenced, because the bio cache uses SLAB_TYPESAFE_BY_RCU.  It is not
what keeps the queue, the hardware queues or the requests alive: the
q_usage_counter reference does that.  The hctx array is only reallocated
once a queue freeze has completed, which cannot happen while that
reference is held.

So for the blk-mq case resolve the device, the queue and the cookie under
RCU, grab the queue reference, and drop the RCU read lock before polling.
A stale cookie is only a hint and is already handled by blk_mq_poll(), and
nothing past the rcu_read_unlock() dereferences the bio or the block
device.  The passthrough path dropped its RCU read lock for the same
reason in commit a7a7dabb5dd7 ("nvme: core: don't hold rcu read lock in
nvme_ns_chr_uring_cmd_iopoll").

Bio based drivers are passed the bio itself in ->poll_bio, so that case
keeps the RCU read lock.

Fixes: 3e08773c3841 ("block: switch polling to be bio based")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
nvme-tcp is where I hit this, but the contract looks like the real
problem: ->poll is documented as "called to poll for completion of a
specific tag", and nothing tells a driver that it runs inside an RCU
read-side critical section.

Two things I would like direction on:

 - This does not fix bio based dm stacked on nvme-tcp.  dm_poll_dm_io()
   polls the clone with bio_poll() from inside ->poll_bio, so that poll
   still runs inside the caller's RCU read-side critical section, and I
   measured that the warning remains there with this patch applied.
   Should ->poll_bio get a way to pin the dm_io and drop the RCU read
   lock, or should nvme-tcp's ->poll decline to block instead?

 - With CONFIG_PREEMPT_RCU=n the RCU read lock disables preemption, so
   the same path goes on to "BUG: scheduling while atomic" and to the
   warnings that follow from a clobbered preempt count; in one run out of
   two here it ended in a refcount_t underflow and a panic in an
   unrelated task, which I did not chase any further.

 block/blk-core.c | 36 +++++++++++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 3 deletions(-)

diff --git a/block/blk-core.c b/block/blk-core.c
index 2ee079c1ce150e..222c411d82b6b0 100644
--- a/block/blk-core.c
+++ b/block/blk-core.c
@@ -1030,6 +1030,9 @@ EXPORT_SYMBOL_GPL(bio_poll);
 int iocb_bio_iopoll(struct kiocb *kiocb, struct io_comp_batch *iob,
 		    unsigned int flags)
 {
+	struct block_device *bdev;
+	struct request_queue *q;
+	blk_qc_t cookie;
 	struct bio *bio;
 	int ret = 0;
 
@@ -1050,15 +1053,42 @@ int iocb_bio_iopoll(struct kiocb *kiocb, struct io_comp_batch *iob,
 	 * For cases 2) and 3) above the RCU grace period ensures that bi_bdev
 	 * is still allocated. Because partitions hold a reference to the whole
 	 * device bdev and thus disk, the disk is also still valid.  Grabbing
-	 * a reference to the queue in bio_poll() ensures the hctxs and requests
-	 * are still valid as well.
+	 * a reference to the queue ensures the hctxs and requests are still
+	 * valid as well.
 	 */
 	rcu_read_lock();
 	bio = READ_ONCE(kiocb->private);
-	if (bio)
+	if (!bio)
+		goto out_unlock;
+
+	bdev = READ_ONCE(bio->bi_bdev);
+	cookie = READ_ONCE(bio->bi_cookie);
+	if (!bdev || cookie == BLK_QC_T_NONE)
+		goto out_unlock;
+
+	q = bdev_get_queue(bdev);
+	if (!queue_is_mq(q)) {
+		/* ->poll_bio is passed @bio, which only RCU keeps alive */
 		ret = bio_poll(bio, iob, flags);
+		goto out_unlock;
+	}
+
+	blk_flush_plug(current->plug, false);
+	if (!percpu_ref_tryget(&q->q_usage_counter))
+		goto out_unlock;
+
+	/*
+	 * The queue reference keeps the hctxs and the requests alive, and
+	 * nothing below dereferences @bio or @bdev, so ->poll may sleep.
+	 */
 	rcu_read_unlock();
 
+	ret = blk_mq_poll(q, cookie, iob, flags);
+	blk_queue_exit(q);
+	return ret;
+
+out_unlock:
+	rcu_read_unlock();
 	return ret;
 }
 EXPORT_SYMBOL_GPL(iocb_bio_iopoll);
-- 
2.43.0


