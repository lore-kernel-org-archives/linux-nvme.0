Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67F4606A333
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 06:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DTqbQSvx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0idaqb+l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6dnhYjfx0uAVg2nTtRgqPEZ0iSp6pROSUGdGQmW9DmY=; b=DTqbQSvxlNV551
	flrVRXE4a5aYmrD1+rMHKpM1EB6ULqIR4xyulgGts7m4Ex21MMvVMdiWnFPp2OnvlwUJ4g9I4jocy
	QiezTr2hDIe2VaGo5PHVNAIoI0BG7tchCciFLDu1j43489N3gWcvWWb2ILKCLxSnDDE3PkAauv7iw
	IlMlzXV50aOil2XiF0w2/D0iuKKHQNGv5i6uHF1YVPXK0HRjAAIrgchNHT7DArBfBaPQKZSMQ/iE7
	1wun056gDj6mH+0dwNvzHlGucOu+DUMMSPkGGAq12KBk4aGidekoKV+S0tjgDTc/ihnE5nmsvJfCJ
	KypTOc6NU3dVHU7Wbp5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWmx-00000007GCG-21Ke;
	Mon, 21 Dec 2026 06:22:27 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWmu-00000007GBG-1rWQ
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 06:22:25 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so18087675e9.0
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 22:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834142; x=1798438942; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dnhYjfx0uAVg2nTtRgqPEZ0iSp6pROSUGdGQmW9DmY=;
        b=0idaqb+lt1m8vz2IGCFomZ62k+fL52QfePsXxZmBioJgqXFS4SgVNGpwb/KNGZR0fA
         ZAmA/7sBXupOxsVNq3yzfapuw67CfHhk5GihZPT5qKEg8r+KI5mr3QRGrFKZiyvZ4+mO
         YFw60oS/XZxf+errQ2k/hbUzGkMEbIktEdsQ2unCsfuw88gR2b/9wV/KnvAhUx6f6BMZ
         U5eaayGC5W9COl1T11lj6JPIitNDfXMVNAYyMwTXZfL0s25IcJt12FPuLMiN2Hosv+rt
         otLBaAxDMp7iB1YG/2aprNFwjFjdLe0TP4a+65WnGx/gugRDV7UK2ikFNCW/5ONHtkgn
         K/Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834142; x=1798438942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dnhYjfx0uAVg2nTtRgqPEZ0iSp6pROSUGdGQmW9DmY=;
        b=CA7cKounRbH2TnQ7Oy5zhImNSenyLHbfWmREl1QRWGpWIP3QGl3b+qI0ZHEz6Ma2vj
         T/A2r86jbnjB4iZiTBnGV1lnlbT3vo8zlD+IB22tDpWQTuMNfardP4ZXW7qdHSWt1qft
         FyhM7fML17QrpVASuOWGRN76CHCPFznBnXott7HDeaFsGKZY4m9tm5PujKnYjPUk7ezQ
         3UA1+kseDMga7BS0n5aZNzvSefJgE+roXwIMrigLLHNLKa2Hi5co9mrF3fKUM0UBPAao
         t9S+X0FauNZfG1h036sJBIh225SxnFF6scrbog1K60VSDz7vVIv3nAsoH1oUV/HSDzWO
         +zwg==
X-Forwarded-Encrypted: i=1; AL+hErEnTuhbh9A4FyS+CDsN650oUvnqCrShQyJ0GD+pxAjBHMD3bwR+58hchNsSfgYPwlAGR1ioAUttFQwu@lists.infradead.org
X-Gm-Message-State: AB4q+uFRswEjNhB93f7HWwbLJhn882mliZ92N5qRnpx1klNOYg7iwpsk
	+hV1cRcuef8IgAB3yHrduX+R1b6gxEBfGwAhFzn/ZX6liSJAfDNFosI1
X-Gm-Gg: AZFdTZe28fT9uQwfGxQ7yg8JyIpf1C0TVzpDU78bQ41P1NwsMQQ7zgzzUl6JgqQl1q4
	NGzQ51zy9M7DmnsdMO8ogMknUJmqtD9rd26pWw2muMHzwALUbaCelKQ+/YH0CsoUNp1Auy5bVxw
	cPFaLdAO4+CmWZMNu5xlC2Cg3ZV/HWgbfd7wQB7GAZCuoXCwy4Wra01lHInUxQxMmE7QG4CBKab
	RXAyMy2qO/r/LlWMBnO4HZGUAANOrK00jSZOn6GVZ54eqbutPKpvV77rpoRXETPiGzsnXua9yZW
	Jrqj+lREQgboBba8xWXqygEGgsD/FJwLyVbSTacElVzGzeD5r4U64tK0eFy5SoJjEQF2BQuNQKT
	ciwZ5e7lLYxp5gkWjmGXH+HF9m4kxbUoa0yIWGD9I9z6TuTkYUWzvsljUYes4asauOlo8Tbqqfe
	t13Z9ZtZcE1ck3GSz1UdgNGgXOTt00bJaNJBPad8DerTfrdRjxSju30o67ZV2ayQ2EbEdC4Zzzk
	awxQE1fTcp+GtlAQbYjmJFr/dgGsFnB53ipqFWhvEvI/GMYppoEhgTAez0B9RbbjXtNG/vnFOXk
	FsEnbtlHA35AYXTqeNetodjpQGRuI0rC/o/tyGGZkv6hj1fD1Yw7fKJ7COFiHr4RSrYnmWLdyfW
	BH7uHHk725KFuc7l6QenNxJz9Q6bjGzeNoBXXox8OHacWFbq4wi1RQn1fFmdD9A==
X-Received: by 2002:a05:600c:3e15:b0:4bd:c0f3:c07d with SMTP id 5b1f17b1804b1-4bdc0f3c2eemr34759115e9.6.1797834142414;
        Sun, 20 Dec 2026 22:22:22 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:22 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2 1/3] nvme-pci: allocate the host memory buffer with NOIO in the reset work
Date: Mon, 21 Dec 2026 06:22:01 +0000
Message-ID: <20261221062203.33513-2-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
References: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_222224_496999_51616CBA 
X-CRM114-Status: GOOD (  16.13  )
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

nvme_reset_work() runs with the namespace queues frozen. If
nvme_setup_host_mem() has to allocate the buffer there, it does so with
GFP_KERNEL, and reclaim may start I/O to the controller being reset,
which then waits for the reset work.

Today the buffer is kept over a reset, so this needs the allocation to
have failed earlier. The next patch frees the buffer on hibernation,
which makes the allocation happen on every thaw and restore.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    New in v2. Found by the Sashiko review of v1 2/2.
    Compile tested on linux-next; the 7.3.9 backport ran with patch 2 for
    29 hibernate + restore cycles, a new 64 MiB buffer each time.

 drivers/nvme/host/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 72c95342afeb..353e1acd95d2 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -22,6 +22,7 @@
 #include <linux/nodemask.h>
 #include <linux/once.h>
 #include <linux/pci.h>
+#include <linux/sched/mm.h>
 #include <linux/suspend.h>
 #include <linux/t10-pi.h>
 #include <linux/types.h>
@@ -3646,6 +3647,7 @@ static void nvme_reset_work(struct work_struct *work)
 	struct nvme_dev *dev =
 		container_of(work, struct nvme_dev, ctrl.reset_work);
 	bool was_suspend = !!(dev->ctrl.ctrl_config & NVME_CC_SHN_NORMAL);
+	unsigned int noio_flag;
 	int result;
 
 	if (nvme_ctrl_state(&dev->ctrl) != NVME_CTRL_RESETTING) {
@@ -3692,7 +3694,13 @@ static void nvme_reset_work(struct work_struct *work)
 
 	nvme_dbbuf_dma_alloc(dev);
 
+	/*
+	 * The namespace queues are still frozen: reclaim must not start I/O
+	 * to this controller if the host memory buffer has to be allocated.
+	 */
+	noio_flag = memalloc_noio_save();
 	result = nvme_setup_host_mem(dev);
+	memalloc_noio_restore(noio_flag);
 	if (result < 0)
 		goto out;
 
-- 
2.43.0


