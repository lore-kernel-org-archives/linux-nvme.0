Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D836606A330
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 12:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=knmVGiSr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+iAVBTB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=D2jnwwTAf0cZcRIr0GVbCtcoYKqcmxJnxE6QYQGtIWA=; b=knmVGiSrR4dCQiSc514OcHaGsd
	uNX/f/5cKq0Uc31E/ck+okzpzoX+BKWsbBz0HteVaunRjFkkVdZuGZrkQpiGvzPyUjtmLQkYN6g/5
	CfoyrkzDqX29Cg0GhFc/pCIkZebN+/80qeXHCELmBn+tLpA9rUuBIE0CPfUYIUmBvAO3SfOhx9UbC
	ZMcuQIP5oOa3AB973tRZ55tDtTsBE7w2LKfmt5dSeH5vUZ6Mr6Q/RJvh9541UyEDoGJDNMnS5nsdj
	Lq/dkOkVWtJkABn1gO80GojDmrlDxQkP65NFo2LoldcQqA/QeQ+1y0ZDdQuNFAaM1zs38nrm0ZRNw
	+SLSNCgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5HX-00000007V2e-0Wnq;
	Mon, 14 Dec 2026 12:35:55 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5HT-00000007V24-2YEw
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 12:35:53 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1985216b3a.0
        for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 04:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251750; x=1797856550; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2jnwwTAf0cZcRIr0GVbCtcoYKqcmxJnxE6QYQGtIWA=;
        b=k+iAVBTBwaBs1XLBEkUrlk45OL3/7zBto5xfXomgu10cv4Y4dFDFpSiqtPzSUuyEXG
         voPUIUyqlakTTjiKVbn7FqWMmrE5WURwytU2LZlNYGc2FuzCe4bnnasHaM8jtemQzH2G
         Qmpb578kUH8zMBBaADG73YTu8RSMj2oUFZ9oRPMw1aqBHaimiopcQj9kbXkbcjLECNeB
         Y4/9QQtkx3IYJdLt+YpNMlw+3wtdqR7rMWI4ax0G/pPYvZj0kh6LMg4wqIFbYeYc2s24
         0/BHYkEUIDZyF5txfqKSQau2TXIQibA4Ccjw3AQUMHAtjFuy/UF7QOv1suLudxhTz6bZ
         cdFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251750; x=1797856550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2jnwwTAf0cZcRIr0GVbCtcoYKqcmxJnxE6QYQGtIWA=;
        b=MIOKuZz0B6u7p9Jxo0Bq1BMrCK9A9YwdlOuGHWnUvbgxra+1bb9LmuD+1m1t1NU9kt
         JRlM9hMQfbeadpKvac2B6Vw7HncbRCyUibDGSer/BuWdJXFLAvog4ZGcLsa0fHyFx0Qa
         VWsT6Gr2lPSP124eb26Ywpd2JipUJSHwuUj6gwl7+yDONPj0ilKjzHbVwU+sHilH28QI
         Mi2rS/C2lzDW0YbIZNW0xKX8LPAkS44hTKjn+ECuQ2S7ELQys+JhoTSU2cbDPhmF7G7O
         FkCsk6Dt56Iqh9+H2tRPNUds42UlFdHbcXk+YO17hhUI1szpz5HBfCGVBkIGzpQG8VOt
         fDNg==
X-Gm-Message-State: AB4q+uG+YvTOwN8TgmKDD7UjpmoZtn6iimGEs/7hCWfOBoqSxsohokjY
	yMZzbBgDGm+LWRZlVS2Kp1iRApFQPARRHh0zz9dVQENNvmvExqlakEPJ
X-Gm-Gg: AZFdTZeeIVhW33zg1u5eUKwrcG9gPvXa/DQv7TtT5gw9oAFuU20baiwI3np6Fz3Iooq
	vrLXMAjnPDbH22r0l1gSzTNt60INjo2CJA8KJ5cBc6XOIkSFskMBRmFInlUp518mynhbAm7hy6a
	/GXw/1LZwIenugT6ItE5QRNVdLMIW1aS/6eJtIVByu9xA8uOueeK7DscUsD8z2u4sEZ3qftKNFy
	vqhJYvTbKQeIRpJDUmIvT6bUHETfZLWA0C96GQ+nnFjyy6KdIKUCwvHryWbSdIBA9OPkvpL32o/
	whl7AzC0tpZs7v3E83XZ+jVY6tS0uOVhh4WMB/hjMk6e6Vh5YQlPKB9vR0y/ed4yrvl1vVRPxpe
	zCfZ8M2IKEoGwTuSK7mTuuXsMAJdjk7pFy/1TgmtbEMBvmlmgCg1DKCS/tJKbiFy7sdZkzM/LP+
	Mx+q5ynApRl+i/Ta1FWN1mWILvyhCkz3K38R01am03uiZufrAGr6oNYOq7ZjZkgh8Lq5g8rI6eK
	rDm5YI+4Zk9RshPqId1iGP7IyFtdwn3EEFgwXgJOxh6ixzGQpESGfeRTkLEa3Q7ArhdCHdj2DJe
	SdA9wFKlYRQRFxJ3IEf76axVN/10AnkEsQvWFie3B8ug86//nHTRs9oESn8FHsD1iJADZJPUF+9
	XJQ==
X-Received: by 2002:a17:90b:58f0:b0:3b0:9317:5842 with SMTP id 98e67ed59e1d1-3b8ea01d045mr4474732a91.48.1797251750260;
        Mon, 14 Dec 2026 04:35:50 -0800 (PST)
Received: from tmp.g1riGpEaD2 ([183.201.118.44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc41bbcbsm11124950a91.4.2026.12.14.04.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:35:49 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me,
	ming.lei@redhat.com,
	cachen@purestorage.com
Cc: linux-nvme@lists.infradead.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH] nvme-pci: serialize retry queue deletion with shutdown_lock
Date: Mon, 14 Dec 2026 20:33:47 +0800
Message-Id: <20261214123347.1199519-1-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043551_654651_1D28273D 
X-CRM114-Status: GOOD (  15.45  )
X-Spam-Score: -2.1 (--)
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

From: Diangang Li <lidiangang@bytedance.com>

If nvme_create_io_queues() creates fewer I/O queues than requested,
nvme_setup_io_queues() deletes the created ones and retries with the
smaller count. It calls nvme_delete_io_queues() before taking
dev->shutdown_lock, which can race with nvme_dev_disable() from
nvme_timeout(). Both paths call init_completion(&nvmeq->delete_done) on
the same queue and reset delete_done.wait.task_list while the other
caller is sleeping on it.

This crashed a production 5.15 server during controller reset on a bad
drive (nvme_delete_io_queues() was named nvme_disable_io_queues() in
5.15):

  [24809660.293147] nvme nvme1: I/O 0 QID 2 timeout, disable controller
  [24809685.254807] nvme nvme1: Removing after probe failure status: -19
  [24809723.780752] list_del corruption. prev->next should be ffffa687b8d1fbb8, but was ffff911d99e20770
  [24809723.784211] Workqueue: kblockd blk_mq_timeout_work
  [24809723.784691] RIP: 0010:__list_del_entry_valid.cold.1+0x31/0x69
  [24809723.793689]  __finish_swait+0x2f/0x50
  [24809723.793960]  wait_for_completion_io_timeout+0xb2/0x110
  [24809723.794237]  __nvme_disable_io_queues+0x157/0x1a0 [nvme]
  [24809723.794772]  nvme_disable_io_queues+0x10/0x30 [nvme]
  [24809723.795019]  nvme_dev_disable+0x307/0x4a0 [nvme]
  [24809723.795262]  nvme_timeout+0x1ba/0x1d0 [nvme]

Call nvme_setup_io_queues_trylock() before deleting the queues, and fail
the trylock when dev->online_queues is 0 in case nvme_dev_disable()
already ran without changing the controller state. Skip queue deletion
and return -ENODEV if nvme_pci_ctrl_is_dead() is true, avoiding holding
dev->shutdown_lock across an admin timeout. Return false from
nvme_delete_io_queues() on timeout so nvme_setup_io_queues() suspends
the I/O queues and exits with -ETIMEDOUT instead of retrying with delete
requests still in flight.

Fixes: 8fae268b40f5 ("nvme-pci: rerun irq setup on IO queue init errors")
Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 drivers/nvme/host/pci.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index f58fe6e63f7d..30ca47005ae8 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -283,7 +283,8 @@ struct nvme_dev;
 struct nvme_queue;
 
 static void nvme_dev_disable(struct nvme_dev *dev, bool shutdown);
-static void nvme_delete_io_queues(struct nvme_dev *dev);
+static bool nvme_pci_ctrl_is_dead(struct nvme_dev *dev);
+static bool nvme_delete_io_queues(struct nvme_dev *dev);
 static void nvme_update_attrs(struct nvme_dev *dev);
 
 struct nvme_descriptor_pools {
@@ -2447,9 +2448,10 @@ static int nvme_setup_io_queues_trylock(struct nvme_dev *dev)
 		return -ENODEV;
 
 	/*
-	 * Controller is in wrong state, fail early.
+	 * Controller is in wrong state or has been disabled, fail early.
 	 */
-	if (nvme_ctrl_state(&dev->ctrl) != NVME_CTRL_CONNECTING) {
+	if (nvme_ctrl_state(&dev->ctrl) != NVME_CTRL_CONNECTING ||
+	    !dev->online_queues) {
 		mutex_unlock(&dev->shutdown_lock);
 		return -ENODEV;
 	}
@@ -3295,12 +3297,17 @@ static int nvme_setup_io_queues(struct nvme_dev *dev)
 		return result;
 
 	if (dev->online_queues - 1 < dev->max_qid) {
-		nr_io_queues = dev->online_queues - 1;
-		nvme_delete_io_queues(dev);
 		result = nvme_setup_io_queues_trylock(dev);
 		if (result)
 			return result;
+		nr_io_queues = dev->online_queues - 1;
+		if (nvme_pci_ctrl_is_dead(dev))
+			result = -ENODEV;
+		else if (!nvme_delete_io_queues(dev))
+			result = -ETIMEDOUT;
 		nvme_suspend_io_queues(dev);
+		if (result)
+			goto out_unlock;
 		goto retry;
 	}
 	dev_info(dev->ctrl.device, "%d/%d/%d default/read/poll queues\n",
@@ -3374,9 +3381,9 @@ static bool __nvme_delete_io_queues(struct nvme_dev *dev, u8 opcode)
 	return true;
 }
 
-static void nvme_delete_io_queues(struct nvme_dev *dev)
+static bool nvme_delete_io_queues(struct nvme_dev *dev)
 {
-	if (__nvme_delete_io_queues(dev, nvme_admin_delete_sq))
+	return __nvme_delete_io_queues(dev, nvme_admin_delete_sq) &&
 		__nvme_delete_io_queues(dev, nvme_admin_delete_cq);
 }
 
-- 
2.39.5



