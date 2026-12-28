Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1EB606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 05:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V10/6Cwg;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=w5eFE8Kk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BYz6asYHL6nBaKA3lI7ZPIk8XB8VZFrBBUWIOd3ZhsE=; b=V10/6CwgMfKUcL
	Z+NQmtV4GUkB/VeiDJc0s0UR78rtMY7TGKOId86fZOplQbprx7OfiRQvVJQIqBEkgZTyx6LR5Ahlp
	U+Qa5Cq9jdQP1oiiz5xTjAbecL4UOO9ts7bVduLD14O+Q8xf9Ho2n6CnFYZXeniAmdUGg0KPm2kiF
	w8NR/jkr4cOKKdzvmZ2EqSJcwT5OEZG54aGug5Yh/qVCbU/iy5aREt3QVjTiwx+kaqQShCPntI69T
	uzvFKiz/m8BQF5zzFYtbb/j6mzfD66iEAwlrQE7zg3DMcRCZv3ll+CWtrne3P6Ndf3Ly2ex7JKL1o
	ro6zBnakOJWlYQ2mc55Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3dq-00000001eKv-3cG6;
	Mon, 28 Dec 2026 05:51:30 +0000
Received: from out30-124.freemail.mail.aliyun.com ([115.124.30.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3dl-00000001eJA-45Ph
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 05:51:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798437081; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=BYz6asYHL6nBaKA3lI7ZPIk8XB8VZFrBBUWIOd3ZhsE=;
	b=w5eFE8KkgvFq8dgTvdznT/+Eacu1b2otU6w1vtE/CYrCZRvRyguh1j4uQ8IjD2fnb7MDvlK70FOaDyoC/gmNKAEDHKMXtU1ujyg6cvYf3MbRzzvbNf+MAE8Uocc6ee18vvaIUAeyyZ01UgfttODhPaIzFQEf7ojUR4+nM9HjST4=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R651e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XIp4-7J_1798437080;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIp4-7J_1798437080 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 13:51:20 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 1/2] nvme: define sanitize I/O Command Specific Status event subtypes
Date: Mon, 28 Dec 2026 13:51:13 +0800
Message-ID: <20261228055114.3422885-2-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261228055114.3422885-1-kanie@linux.alibaba.com>
References: <20261228055114.3422885-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_215126_679161_DB1B7FCF 
X-CRM114-Status: UNSURE (   6.75  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-27.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Sanitize Operation Completed, Unexpected Sanitize Deallocation,
and Sanitize Entered Media Verification State I/O Command Specific
Status event subtype values (NVMe 2.4, Figure 156).

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 include/linux/nvme.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/linux/nvme.h b/include/linux/nvme.h
index 5ce0ff0479ae..c66bb6a1bb44 100644
--- a/include/linux/nvme.h
+++ b/include/linux/nvme.h
@@ -868,6 +868,12 @@ enum {
 	NVME_AER_NOTICE_DISC_CHANGED	= 0xf0,
 };
 
+enum {
+	NVME_AER_CSS_NVM_SANITIZE_COMPLETED		= 0x01,
+	NVME_AER_CSS_NVM_UNEXPECTED_SANITIZE_DEALLOC	= 0x02,
+	NVME_AER_CSS_NVM_SANITIZE_MEDIA_VERIFICATION	= 0x03,
+};
+
 enum {
 	NVME_AEN_BIT_NS_ATTR		= 8,
 	NVME_AEN_BIT_FW_ACT		= 9,
-- 
2.43.7


