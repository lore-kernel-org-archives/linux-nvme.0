Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB86606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 09:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x2fGIXKu;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=E1h/t98F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oVO144EnGn1Ch/71zxL1tB94PWOPNkI7ZXdpVDYPtXQ=; b=x2fGIXKunM2x8YaGRKScl+vUea
	yzoe4sOJij4YczU6sKOnOUuiPbgzVMtZLrOHtoEsXgP7x04NDdr+2IHQaG8BtDvvcaZop1NbsPgTO
	fJ5XrICjWBP2oJc+AQWAfnehP1yqMs+Pl4vw/SCoDB2k6ipTdcseftRKO9EOIYWRJVOm4t5LWUQ8H
	KYsVW5YQiYZgYZOFpO8Hng1vza2dG1yxxRX7uld/wrkcfYMgIjP6FYXlOMZf1F8Ve06AK6tczCMZ+
	Nz5GdDenevnFiFxPfd43RSiAa9dXNhuaGY/dBALfAqHHDa+n2kCRlUWFsVsj/mRQBYavpqnR3jN8i
	LOeJcXkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfQL-0000000EpMX-01pV;
	Thu, 24 Dec 2026 09:47:49 +0000
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfQF-0000000EpKo-3hXD
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 09:47:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798105657; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=oVO144EnGn1Ch/71zxL1tB94PWOPNkI7ZXdpVDYPtXQ=;
	b=E1h/t98Fyx2IVtTJsZBOE5GYDn/FC1MDtD2jz9I/72rf4jbPcpWhZJ431ce0vB8yqsYlytXBm05e/GFiWIMO+7G0gA1b3zeRxF5vYRYs0hP+Vzkr2K56ycy56YoWdcTRem0EsV8jxN1SZZ09NOI3AZad5NzuBWEo2aZcq7nsHf8=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XIQyssS_1798105656;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIQyssS_1798105656 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 17:47:36 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 0/2] nvme: handle sanitize asynchronous events
Date: Thu, 24 Dec 2026 17:47:30 +0800
Message-ID: <20261224094732.2312887-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_014744_613260_7479231A 
X-CRM114-Status: UNSURE (   8.12  )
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
X-Spam-Status: No, score=-22.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

More and more NVMe drives and storage devices support the sanitize
operation and need the host to handle the sanitize asynchronous events.
Sanitize completion is reported as an I/O Command Specific Status event
(AET 6), with the sanitization target NSID in CQE Dword 1.  The driver
currently treats CSS events as opaque and never reads the Sanitize
Status log, so the event stays pending and the controller keeps that
event type masked.

Add the event and log page definitions, then read the Sanitize Status
log page with RAE cleared from a dedicated work item and report the
result.  The completion path runs in interrupt context, so it only
stores the NSID and queues the work while the controller is live.  The
work is cancelled in nvme_stop_ctrl() before the transport tears down
the admin queue.

Tested with a QEMU NVMe device stub that injects a completed sanitize
event and answers the Sanitize Status log page.  The driver logs
"Sanitize operation completed successfully (NSID 0x0)" once and the
event is cleared.

Guixin Liu (2):
  nvme: define the sanitize asynchronous event and log page
  nvme: handle sanitize asynchronous events

 drivers/nvme/host/core.c | 95 ++++++++++++++++++++++++++++++++++++++++
 drivers/nvme/host/nvme.h |  3 ++
 include/linux/nvme.h     | 41 +++++++++++++++++
 3 files changed, 139 insertions(+)

-- 
2.43.7


