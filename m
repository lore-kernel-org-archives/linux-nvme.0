Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28417606A699
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 11:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W37iPu1j;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+QoNTaC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gkGxdlU6qZcV1hfgPWGPyWupxcbF/BfxoTxOPYFrM90=; b=W37iPu1jnBzrNJ7+75fOem6B64
	gift2qzOgw7XYT3UmoH/m0Q9+I0u7QTR5OW8QM3uxigaF+EK1ObetfhcJyBALFy9oZeknA/6lspBB
	V29lCHsFyzsyXXdTTIOfaeiEpY+TkWuYo2HNufz+Si3eh6w11GKuuX4Bh8m3GwfwzEw6CgRhk6qD9
	q5cIoeIittDu28Fnz3DEirgtMgv276IY6scyXOU9NgQuV1Y37S5x3ecIPOrRS7GawDIelVfUTms8A
	XlrBeS7K9vvVyWv1R6Ns+8H0+xLKP/Wd4JWvtFhrFZ1EEWUJ5GS5HMSU0WrH8ZWfnHjKMHyQtML+r
	YgxTHpwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyBc-0000000AYlI-2v6f;
	Tue, 22 Dec 2026 11:37:44 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyBN-0000000AYXu-0txA
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 11:37:42 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38aa42d64daso1221476eec.0
        for <linux-nvme@lists.infradead.org>; Tue, 22 Dec 2026 03:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939448; x=1798544248; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkGxdlU6qZcV1hfgPWGPyWupxcbF/BfxoTxOPYFrM90=;
        b=C+QoNTaCjh2vqAJVfIazimrd74vJQbEIP+mIPwUOmWOQKVG/uvdA6IyVVNWg/A91cy
         2GRg+HWdhx70ViPeYSDPUlXLNrW4L9u9TUd8sInU5c/tgbYFE1ycqmQ1xTiCt/IZVN5e
         QB1y8DRJjsWebgF7foB/JR5jKQQ9ax+58kAP2GmnEjO1sXCJ+D7qro77vJ8lLGLlCBVt
         UT++eFl8EpIc+ZSb7/PmGt66AVvIvexayomha59mPbmKjQ/C8X8+0gJ1a6S1KHh1wdR5
         fqL9dC1sn5Np/T/wMJgSMKEjvR2P2vczwu/04nhjnTr0cSU9Ny9m3yGJjYrAq4RJ7+Tn
         7WQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939448; x=1798544248;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkGxdlU6qZcV1hfgPWGPyWupxcbF/BfxoTxOPYFrM90=;
        b=myvtknLjdnMCTb8eQ92bDTxBPCbInpvK8ZT18fQvd0XIPaWOZpNHeoGUSE9tG1L8Pv
         jfrmHPycG8oTilosMyr1LX3rnbnXqBkk+7Kw+2EJcbF2FqnmyzzBcmYYO8jgnJ+AsfSA
         YAgcps1PvlCToG1kYMiWdIX9aLPmW4mihSTHAA/AecUoYcIx7Tm/c+M8SZHkkj3hN6Qh
         VVa1yf2h9bKitmaWFzJe3wpo0Fe++oocFrXbaTBgpAQRVEam2S3Gy8Lwo/mAYn3m9KdQ
         W5MT0j2XOJpQGhOk9v+4tSdSTknDeul6QnXRz2+GA3AlD8ruA89UeaqiADxAtiwnXuWI
         pGhA==
X-Forwarded-Encrypted: i=1; AL+hErEEqeGwZn9ZyRMCpxkAqno2SV6V1tqfpTeOPPN4QN3C+4ULVQg74F3zOoa3HA5xJsX1e8zfJib3wynD@lists.infradead.org
X-Gm-Message-State: AB4q+uEmFLoH27Q+1XC9hkYSxr7yuNcU0zwS4hKeuD5DY+wWANhQZmfX
	fBGTBgdf/ISO0yov9Uwab3/s/2E2e7fJQE9zHtXGpaIE3bOTQ7dAkadv
X-Gm-Gg: AZFdTZet9V3GsU5W5v3WAezqjthmIEKGEuwzit5QJ8cwiYZcQrRQwglckKfZSEskrDF
	HpbIU47fc67zjHK0OhojBFoIYRJ+gsMl6n11BygWZFOh52qvy3IGfXJps0UJu5G1aNtIaUnBuum
	5KfMyacXHAUynbP/5ZCkGkASTZX6le36LWXlc60uUUHwUCYWZW0EEGSRvShTU325ksnUAw6xYF8
	ASlTmGbCuuYdCwhfjbcS9IgyTfc9oVPaohgcRcziaUV7NcrO22mt0GCvnsNXDxAXUtwIGjgdTwP
	6+8POka7DHlobh/egM7ulp42oCJfeGYEefxHfjjZPlBdK07bVA/2XyUj132DUufqJmM6g/pMEFE
	RnKSp6N/hccirMh9EgqK39+DUgxnsAZJ1MM9WVuFgvKI5NwqSlB/9MzHDnR5Vn/aLrlNATZgs8o
	EXoAUKe+mEpBVCOsBvvobtUgVKEd44b/MXE8E6Ds4f4xArT5zRJARiHPrKbztx+bLWWgEF9UcaS
	Zo4agC5TQrAEu4B/3R4fSM43IyrWUiccSIP59EYm5ZADWsC8jSJbRhbwp4gpg8H4FuTV7yNM4Rc
	0LsIdgmKKAEn9IB7khxO1BBa6TCNwLD1Wdd76EAC2v2Zk62e4/F8a0aheSsX3s48F8YvX94oGPx
	PUSicL1Pcre0nkENsMwtjxzG6hYOZhOwku34WvDlcIBFAzAu6aQph
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr2338239eec.6.1797939447994;
        Tue, 22 Dec 2026 03:37:27 -0800 (PST)
Received: from greatness.localdomain ([117.205.38.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300b51sm32772549eec.8.2026.12.22.03.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:37:27 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com
Cc: kbusch@kernel.org,
	nilay@linux.ibm.com,
	rahul.priolkar@asu.edu,
	linux-nvme@lists.infradead.org,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: [PATCH] nvmet: fix use-after-free in configfs string show callbacks
Date: Tue, 22 Dec 2026 11:37:09 +0000
Message-ID: <20261222113709.243813-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_033729_270059_04027AB1 
X-CRM114-Status: GOOD (  13.87  )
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

The show callbacks for attr_model, attr_firmware and discovery_nqn
print the string without holding a lock. The matching store callbacks
replace the string and free the old one, so a concurrent read can
access freed memory:

  BUG: KASAN: slab-use-after-free in string+0x476/0x570
  Read of size 1 at addr ffff8880088a2e40 by task bash/226

Take the lock that protects the pointer update in each show callback:
subsys->lock for the model number and firmware revision, and
nvmet_config_sem for the discovery NQN. The model number callback did
take subsys->lock until commit 0d148efdf0f0 ("nvmet: allow mn change if
subsys not discovered").

Reading each attribute from three tasks while a fourth rewrote it for
20 seconds gave 3212, 3152 and 2650 KASAN reports. With this change
there are none.

Fixes: becc4cac309d ("nvmet: fix memory leak in nvmet_subsys_attr_model_store_locked")
Fixes: 68c5444c3172 ("nvmet: expose firmware revision to configfs")
Fixes: 95409e277d83 ("nvmet: implement unique discovery NQN")
Reported-by: Rahul Priolkar <rahul.priolkar@asu.edu>
Link: https://lore.kernel.org/linux-nvme/6b1199f2.775eecd7.38754.d3de@mx.google.com/
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
---
This covers only the show callbacks from the report. device_path is
handled by Nilay's series [1]. The use-after-free reports in the
discovery Identify and nvmet_root_discovery_nqn_store() are not fixed
by this patch.

The fix was written with the help of an AI assistant (Claude). I
reproduced the bug and tested the fix in a virtme-ng guest with KASAN.

[1] https://lore.kernel.org/linux-nvme/20261118073505.288910-1-nilay@linux.ibm.com/

 drivers/nvme/target/configfs.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index c60d6c8949d..e26727f19bd 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -1630,8 +1630,13 @@ static ssize_t nvmet_subsys_attr_model_show(struct config_item *item,
 					    char *page)
 {
 	struct nvmet_subsys *subsys = to_subsys(item);
+	ssize_t ret;
+
+	mutex_lock(&subsys->lock);
+	ret = snprintf(page, PAGE_SIZE, "%s\n", subsys->model_number);
+	mutex_unlock(&subsys->lock);
 
-	return snprintf(page, PAGE_SIZE, "%s\n", subsys->model_number);
+	return ret;
 }
 
 static ssize_t nvmet_subsys_attr_model_store_locked(struct nvmet_subsys *subsys,
@@ -1737,8 +1742,13 @@ static ssize_t nvmet_subsys_attr_firmware_show(struct config_item *item,
 					    char *page)
 {
 	struct nvmet_subsys *subsys = to_subsys(item);
+	ssize_t ret;
+
+	mutex_lock(&subsys->lock);
+	ret = sysfs_emit(page, "%s\n", subsys->firmware_rev);
+	mutex_unlock(&subsys->lock);
 
-	return sysfs_emit(page, "%s\n", subsys->firmware_rev);
+	return ret;
 }
 
 static ssize_t nvmet_subsys_attr_firmware_store_locked(struct nvmet_subsys *subsys,
@@ -2464,7 +2474,13 @@ static struct config_group nvmet_hosts_group;
 static ssize_t nvmet_root_discovery_nqn_show(struct config_item *item,
 					     char *page)
 {
-	return snprintf(page, PAGE_SIZE, "%s\n", nvmet_disc_subsys->subsysnqn);
+	ssize_t ret;
+
+	down_read(&nvmet_config_sem);
+	ret = snprintf(page, PAGE_SIZE, "%s\n", nvmet_disc_subsys->subsysnqn);
+	up_read(&nvmet_config_sem);
+
+	return ret;
 }
 
 static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,

base-commit: aa83af9da4f65d3b75e0c7c1012d1423918c45ce
-- 
2.53.0


