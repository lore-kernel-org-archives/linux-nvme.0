Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C120D606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VmyhXY4J;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bONBnbW5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3iLz57NZVLl9JJrEUdYF9Zz8SLAoJ7osPPWQjTLMY1E=; b=VmyhXY4J+Tkk7zImKhMUQelmyh
	MT2Pho8CDxdYwc5OqFfxzjZleclBofuJvUa1uke3r37Dactu6TCFuK3hTUwVaQxl3bAxzWPauu+wK
	sUsAg82CYX4rM6tQuZLgx63rejnet2KHTRI3/FrS8Lnjo86AKrfWpVeXUYtfKQqnTChKHTKYozK5H
	AwNOcZM7Ow1y3aSKrHPW4iC2nE9uvQLZ2JxMgAYAlQtg1t+yK3edttwoVA3BLJS/nx1ozdb3jbis3
	2tYBIwRLiXdubqum2UHNZD/zTS4nWVJh1Jq/RHCX3NLSpp7B1aASYd+BvmuLuVDZ8fmTbCTqYDp/r
	5QP/0Ptg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaufH-000000090W9-3gXt;
	Tue, 08 Dec 2026 12:51:27 +0000
Received: from out30-99.freemail.mail.aliyun.com ([115.124.30.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauf7-000000090T2-2cjd
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:51:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796734260; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=3iLz57NZVLl9JJrEUdYF9Zz8SLAoJ7osPPWQjTLMY1E=;
	b=bONBnbW5eTfG+bR+m25tTEAealDWAmKTtyXP2fqYAEh99s7uQoq27Voo+LhsKeGyerwQrey63Z/JnAS2R4WVjrvgGmX7y8iUoYFbUuUeD5KTEne1C+rfUpQSp8t4ClOtTyTF4eci3tGGXd70Q+v1+y32ulTE+o7fbWmqq1pduNI=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGjrvLn_1796734257;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGjrvLn_1796734257 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 20:50:58 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 0/3] nvme: trace controller state changes and multipath events
Date: Tue,  8 Dec 2026 20:50:50 +0800
Message-ID: <20261208125053.1211945-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_045124_695619_38131FED 
X-CRM114-Status: UNSURE (   9.55  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The existing nvme tracepoints follow a command from submission to
completion.  They do not record controller state changes, and neither
the ANA state of a path nor a failover to another path is visible in
the trace.  When I/O stalls or is requeued, a reset, a reconnect, a
path going inaccessible or a failover has to be found in the kernel
log and matched up with the completion events by hand.

Patch 1 adds a nvme_ctrl_state event, emitted by nvme_change_ctrl_state()
for every successful transition.  Patch 2 adds a nvme_failover event,
emitted by nvme_failover_req() with the status that triggered the
failover, the failing path and the command.  Patch 3 adds an
nvme_ana_state event, emitted whenever the ANA state of a namespace
path changes.

Tested in a QEMU guest against an nvmet-tcp target.  Connecting,
resetting and deleting a controller produced the expected
nvme_ctrl_state events.  For the multipath events, one subsystem was
exported on two TCP ports and connected twice, fio wrote to the
multipath head device, and the ANA state of the ports was switched
between optimized and the other states.  Every failover was logged
with status 0x2303, every ANA state change showed up as an
nvme_ana_state event, and fio finished without errors.

Guixin Liu (3):
  nvme: add a tracepoint for controller state changes
  nvme: add a tracepoint for path failover
  nvme: add a tracepoint for ANA state changes

 drivers/nvme/host/core.c      |   2 +
 drivers/nvme/host/multipath.c |   7 +++
 drivers/nvme/host/trace.h     | 114 ++++++++++++++++++++++++++++++++++
 3 files changed, 123 insertions(+)

-- 
2.43.7


