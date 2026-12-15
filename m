Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D188F606A680
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 02:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OZZ6Qxwc;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yoHIQiN0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E0mvmawwLmPrSJW1MHWpyI6yzJNNCNb0/hFUSL7M54s=; b=OZZ6Qxwcu3Z2zRv5puUsreLeim
	zpd2JW2HL4gDHHJ/wUgkA0SlkwZUZV1ls7b5laF2I8IDP+dSQqg7asq0tEHRZsMOIlSSKvVlThJ8s
	Tj5OSACRHCFx0kDx2LKfRZ32IkaRCzKH7n3NAxOnqlJR6CTxLFGr1Wv7JdJnRSOEb/lwjWgQnmLEM
	IeWhC8q+JkpvtHEaA4NywyfBBsxUp5Bu4NJ0f+9hZTWSKh/2N23H3VBL5cRqt3od+RU9GyWpOfaXZ
	YWn3p0cEiTibbEYKsfXmN8MylAFRP4GfrtZ8W/j94khzUgXkTl0yKxK3kGcE0om1QFTiykj1B2VXi
	g9+ulMdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIES-00000009QvI-0PUA;
	Tue, 15 Dec 2026 02:25:36 +0000
Received: from out30-130.freemail.mail.aliyun.com ([115.124.30.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIEL-00000009Qt6-1hFo
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 02:25:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797301522; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=E0mvmawwLmPrSJW1MHWpyI6yzJNNCNb0/hFUSL7M54s=;
	b=yoHIQiN0LNGAOcsnmHoNEpj/n1xWn8Wf9ImAd7f9SBJpYLyJXf8cLrqUUHc2KtsEdJd3w+Sc7PXIA5qzI9kGpbmBqGkTj8ACA5KECmPsBlb6pyD8m+aTIWlg3r/TV4qF8mn/xYZCgqomBOIwt9+CdFSOc2gHAhg7qPbec8+9owI=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHMAccC_1797301521;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHMAccC_1797301521 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 10:25:22 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v2 0/3] nvme: trace controller state changes and multipath events
Date: Tue, 15 Dec 2026 10:25:14 +0800
Message-ID: <20261215022517.1518639-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_182530_694108_8FDC4B57 
X-CRM114-Status: GOOD (  15.72  )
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
X-Spam-Status: No, score=-23.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Changes since v1:

- Export the controller and ANA states with TRACE_DEFINE_ENUM(), so that
  tools which read the event format get the values instead of unresolved
  enum names (Sashiko).
- Record nvme_ctrl_state while ctrl->lock is held, so that the events of
  concurrent transitions keep their order (Sashiko).
- Build nvme_failover and nvme_ana_state only with CONFIG_NVME_MULTIPATH
  set.  Without it, v1 did not compile (Sashiko).
- Print the old and the new state of nvme_ctrl_state from one symbolic
  table instead of two (Sashiko).
- Record nvme_ana_state from the states that nvme_update_ns_ana_state()
  stores, instead of reading them back from the namespace while another
  updater may have changed them (Sashiko).

Link: https://lore.kernel.org/all/20261208125053.1211945-1-kanie@linux.alibaba.com/

The review noted that a failover event can carry stale command
fields (Sashiko).  nvme_failover is still recorded for every failover.
A request can fail over before its command is set up, and then the
event holds the command fields of an earlier submission.  Skipping
those requests by status would also drop the failovers of commands
that were set up and then failed to send.  The nvme_setup_cmd event
is recorded for every command that is set up, so it tells the two
apart.

Tested in a QEMU guest against an nvmet-tcp target.  The series was built
with CONFIG_NVME_MULTIPATH=y and =n.  For the runtime part one subsystem
was exported on two TCP ports and connected twice, and fio wrote to the
multipath head device while a controller was reset and deleted and the
ANA state of the ports was switched between optimized and the other
states.  Connecting, resetting and deleting a controller produced the
expected nvme_ctrl_state events.  The failovers caused by an ANA change
were logged with status 0x2303, those caused by a reset with status
0x371, and the one caused by a failed send on the TCP transport with
the host path error status 0x370.  Every nvme_failover event had a
matching nvme_setup_cmd event for its queue and command id, and every
ANA state change showed up as an nvme_ana_state event.  fio finished
without errors in every run.

Guixin Liu (3):
  nvme: add a tracepoint for controller state changes
  nvme: add a tracepoint for path failover
  nvme: add a tracepoint for ANA state changes

 drivers/nvme/host/core.c      |   1 +
 drivers/nvme/host/multipath.c |  13 +++-
 drivers/nvme/host/trace.h     | 117 ++++++++++++++++++++++++++++++++++
 3 files changed, 129 insertions(+), 2 deletions(-)

-- 
2.43.7


