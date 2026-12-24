Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2317D606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 09:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q516KtH1;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=DCFSEG2r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/V42YTQwn9IA/VR3ekfbAsHo7uYRfic9eirxOe/eH6g=; b=Q516KtH1IhWnvW
	CHiRkF2xZWKyLJYwPS0fHu6CKI57djT6/18z99ZZJhEArJ8d9YlTjM0es8Ueg/y7RMicJephGdg31
	KyCPbdqsRboaLzA4TfAaN3QXYLtJSoY+AldBsLSkhDHLH1586ik8I7xWW7KZc5Im4Gh+S7lVe8qy/
	HRf6Ipc61oDgUrit74VPML/Yp1odPY2o6y2zvxi3MOymbeBqx2eijJdrnwZeEF7ouHGX1ldyPaDR9
	BRQcWL7EDawgImnrhRaBtA3rCM/i36vX80coghUy8/372B0498DyrT96XFtPv9b6ql5mn24FdA+Gj
	HUR+Ooiv8+Kh7qrGsLNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfQM-0000000EpNQ-1q6w;
	Thu, 24 Dec 2026 09:47:50 +0000
Received: from out30-98.freemail.mail.aliyun.com ([115.124.30.98])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfQG-0000000EpKw-0hhS
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 09:47:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798105658; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/V42YTQwn9IA/VR3ekfbAsHo7uYRfic9eirxOe/eH6g=;
	b=DCFSEG2rVOMguIM2tGs4JDjezRcrOeoU0z63RAiwp+iwlJS9nE2655VTt+QAWHTKyYneha22tbyKmnJdMb5luXwyLEYaCX+8QNh+sUDCkZGi6VulLfOGwQGoXHx/j7qEy0B+YqgpnvF6hdIwkA2DKdYVjYsOwhN6US6oLuPLglY=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XIQyssi_1798105657;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIQyssi_1798105657 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 17:47:37 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 1/2] nvme: define the sanitize asynchronous event and log page
Date: Thu, 24 Dec 2026 17:47:31 +0800
Message-ID: <20261224094732.2312887-2-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261224094732.2312887-1-kanie@linux.alibaba.com>
References: <20261224094732.2312887-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_014744_610796_C19C12BE 
X-CRM114-Status: UNSURE (   8.74  )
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
X-Spam-Status: No, score=-27.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the I/O Command Specific Status event subtypes for sanitize
completion (NVMe 2.4, Figure 156), the Sanitize Status log page
identifier, the log page layout and the status and state field values
from Figure 312.

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 include/linux/nvme.h | 41 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/include/linux/nvme.h b/include/linux/nvme.h
index 5ce0ff0479ae..0434ab3c5e80 100644
--- a/include/linux/nvme.h
+++ b/include/linux/nvme.h
@@ -770,6 +770,39 @@ struct nvme_fw_slot_info_log {
 	__u8			rsvd64[448];
 };
 
+struct nvme_sanitize_log_page {
+	__le16			sprog;
+	__le16			sstat;
+	__le32			scdw10;
+	__le32			eto;
+	__le32			etbe;
+	__le32			etce;
+	__le32			etodmm;
+	__le32			etbenmm;
+	__le32			etcenmm;
+	__le32			etpvds;
+	__u8			ssi;
+	__u8			rsvd37[3];
+	__le32			mnsoip;
+	__le32			stnsid;
+	__u8			rsvd48[464];
+};
+
+enum {
+	NVME_SANITIZE_SSTAT_SOS_MASK			= 0x7,
+	NVME_SANITIZE_SSTAT_SOS_NEVER_STARTED		= 0,
+	NVME_SANITIZE_SSTAT_SOS_SANITIZED		= 1,
+	NVME_SANITIZE_SSTAT_SOS_SANITIZING		= 2,
+	NVME_SANITIZE_SSTAT_SOS_FAILED			= 3,
+	NVME_SANITIZE_SSTAT_SOS_UNEXPECTED_DEALLOC	= 4,
+};
+
+enum {
+	NVME_SANITIZE_SSI_SANS_MASK			= 0xf,
+	NVME_SANITIZE_SSI_FAILS_SHIFT			= 4,
+	NVME_SANITIZE_SSI_SANS_MEDIA_VERIFICATION	= 5,
+};
+
 enum {
 	NVME_CMD_EFFECTS_CSUPP		= 1 << 0,
 	NVME_CMD_EFFECTS_LBCC		= 1 << 1,
@@ -861,6 +894,13 @@ enum {
 	NVME_AER_SMART_SPARE_THRESH	= 0x02,
 };
 
+enum {
+	NVME_AER_CSS_NVM_RESERVATION			= 0x00,
+	NVME_AER_CSS_NVM_SANITIZE_COMPLETED		= 0x01,
+	NVME_AER_CSS_NVM_UNEXPECTED_SANITIZE_DEALLOC	= 0x02,
+	NVME_AER_CSS_NVM_SANITIZE_MEDIA_VERIFICATION	= 0x03,
+};
+
 enum {
 	NVME_AER_NOTICE_NS_CHANGED	= 0x00,
 	NVME_AER_NOTICE_FW_ACT_STARTING = 0x01,
@@ -1420,6 +1460,7 @@ enum {
 	NVME_LOG_FDP_CONFIGS	= 0x20,
 	NVME_LOG_DISC		= 0x70,
 	NVME_LOG_RESERVATION	= 0x80,
+	NVME_LOG_SANITIZE	= 0x81,
 	NVME_FWACT_REPL		= (0 << 3),
 	NVME_FWACT_REPL_ACTV	= (1 << 3),
 	NVME_FWACT_ACTV		= (2 << 3),
-- 
2.43.7


