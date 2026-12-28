Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5A0606A683
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 07:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=up8mytxj;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jXZW8CdR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WW5iohOHv2BpanKF0Q1gUeND3YWmjNE0RzmtPIVL6tA=; b=up8mytxj0jAlXFJ1poi+krlifQ
	W6Kj1BRnttwFvxpZVrHUBmbxslzAIYO54vEp12A/cJJB8t1VjqePFv2u6EVpc3UA8VoB0hjT6vtqq
	Yl9dgZaN+pyH7E2uvGAs5u8H4W2p7IDh6g79WcqaAL4dLPAXzqkO8ik/oGMrmCG081fqga37A8rUz
	tw8bCT6w/bLRDFPRu+YD7UsbfGooSHRSk93I4hfXNuHSYtuKq6OaVCYDZZr4K6fQFeWlouaDY/URk
	wO9WBMJie4F3IQ2JDdfJHlDhpUbo591fPBM7DmguztIK5DEgHlrZeXWQLl89quuzfaW5JDu/dgFC8
	+e2T/w4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Q6-00000001mmD-3Qii;
	Mon, 28 Dec 2026 07:45:26 +0000
Received: from out30-133.freemail.mail.aliyun.com ([115.124.30.133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Q0-00000001mjc-1U2F
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 07:45:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798443913; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WW5iohOHv2BpanKF0Q1gUeND3YWmjNE0RzmtPIVL6tA=;
	b=jXZW8CdRUBn0ZIMdsTKbyroixsg5kQPU8ItMWG4d1iD3+gm+flEZZ61SL2wkxTAenTDSy95nQoAa81pMLdNYaZEYYZKAOnr3mpyaptllhkwlKpmYCGkOnLBqbRIKv40IPZcvEzoV/m0WlKKX78P7l7CAIhHBB1GlpxdbKoNaJJA=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R661e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XIrK7lg_1798443911;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIrK7lg_1798443911 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 15:45:12 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v2 0/2] nvme: include CQE Dword 1 in the NVME_AEN uevent
Date: Mon, 28 Dec 2026 15:45:05 +0800
Message-ID: <20261228074507.3793807-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_234520_566989_804CC15D 
X-CRM114-Status: UNSURE (   8.26  )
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a follow-up to the earlier "nvme: handle sanitize asynchronous
events" series.  Reading the Sanitize Status log and clearing the event
is left to userspace; this series only forwards CQE Dword 1 in
NVME_AEN_DW1 so a udev rule or libnvme handler can identify the
sanitization target NSID.

The NVME_AEN uevent currently only reports CQE Dword 0.  Events that
carry information in Dword 1 lose it, including sanitize events where
Dword 1 holds the sanitization target NSID and userspace needs it to
read the right namespace's Sanitize Status log page.

Add the sanitize I/O Command Specific Status event subtype values and
export Dword 1 as NVME_AEN_DW1.  Dword 1 is only filled in for events
that define it (sanitize CSS events and vendor specific events); other
events report 0.

Tested with nvmet loop sanitize events and udevadm monitor: a namespace
target sanitize event reports NVME_AEN_DW1=0x00000001.

Changes since v1:
- Use a fixed-width format for NVME_AEN_DW1 (Sashiko).
- Format both uevent variables on the stack to avoid allocation failures
  dropping the event or DW1 (Sashiko).
- Protect the aen_result/aen_dw1 pair with ctrl->lock (Sashiko).

Link: https://lore.kernel.org/all/20261228055114.3422885-1-kanie@linux.alibaba.com/

Guixin Liu (2):
  nvme: define sanitize I/O Command Specific Status event subtypes
  nvme: include CQE Dword 1 in the NVME_AEN uevent

 drivers/nvme/host/core.c | 48 +++++++++++++++++++++++++++++++---------
 drivers/nvme/host/nvme.h |  1 +
 include/linux/nvme.h     |  6 +++++
 3 files changed, 44 insertions(+), 11 deletions(-)

-- 
2.43.7


