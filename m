Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36ABD606A321
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 03:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yuNwrjxu;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=fdN7Mo5p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9K2LE17X3Pk0nyjhUHxvIajEuvgXkK4n9bumKiAL82c=; b=yuNwrjxuO9U6pEYTpuAWw4s9XB
	cqTZXJtdSv8aOQnWjGjUyCB8GiMFysy2donxrE/s7T4oT5DcRdhdOtoNmDBrDRLLY6T/2Ccaln8mj
	2kmSawGHskNHnnWelVLUsXjfBimQQZP0l6qRgQXSIihCAtoFfVc4CseKxmrc5fGMiIeyTApVnbcvS
	Wj1+WeZTAmB6REkdSTFeyp7gsS2B30wgzF5faFOwU7Zr4E7sAUYWQAnnKGSzkb8sRIc2mumaKpyC4
	8y17v538USLnj0UJiGcGDMkh8Az8MzYAU/7A2Wig+cZchmeWI4yBdXRcE82PF65+W1j4so1pp2lZ3
	sWol03xQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgB6-0000000CKs6-2odn;
	Wed, 16 Dec 2026 03:59:44 +0000
Received: from out30-132.freemail.mail.aliyun.com ([115.124.30.132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgB0-0000000CKnL-3Ur8
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 03:59:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797393571; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=9K2LE17X3Pk0nyjhUHxvIajEuvgXkK4n9bumKiAL82c=;
	b=fdN7Mo5poSX9ijD3YKzfm5U/U/X7skl4Tm7Oxm7u30YWbqdeZtvTyQyR5V2NavSw0ZUhAEkwblMjAhxlSkOj8S+yZDSwo+bo72+fJPBTworWDOEFRLpaSWYKcnKEQD62AlmUbrI3+yeg5SXjieXF1xUVWsjg6sWirMGbzO2OWL0=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHWNNtu_1797393570;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHWNNtu_1797393570 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 11:59:30 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v3 0/5] nvme: trace controller state changes and multipath events
Date: Wed, 16 Dec 2026 11:59:20 +0800
Message-ID: <20261216035925.3972285-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_195939_267198_052C52F0 
X-CRM114-Status: GOOD (  16.20  )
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
X-Spam-Status: No, score=-23.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
path changes.  Patch 4 makes nvme_mpath_add_disk() update the ANA
state under ana_lock, so that the event reports the state that the
update replaces.  Patch 5 adds a nvme_no_path event, emitted when I/O
is requeued or failed because no path of the namespace can take it.

nvme_failover is also recorded for a request that fails over before its
command is set up, for example while its controller is being deleted.
Such an event carries the namespace id of the path and U8_MAX as the
opcode, which tells it apart from the failover of a set up command.

Changes since v2:
- Move the TRACE_DEFINE_ENUM() lines of the ANA states into the patch
  that uses them (Sashiko)
- Take the namespace id of nvme_failover from the namespace head, and
  record the command id and the opcode only for a command that was set
  up (Sashiko)
- Update the ANA state of a namespace path under ana_lock in
  nvme_mpath_add_disk() as well (Sashiko)
- Document why the fabrics command type is not recorded in
  nvme_failover (Nilay Shroff)
- Add a nvme_no_path event for I/O that is requeued or failed because
  no path is usable (suggested by Nilay Shroff)

Link: https://lore.kernel.org/all/20261215022517.1518639-1-kanie@linux.alibaba.com/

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

Tested in a QEMU guest against an nvmet-tcp target.  The series was
built with CONFIG_NVME_MULTIPATH=y and =n.  For the runtime part one
subsystem was exported on two TCP ports and connected twice, and fio
wrote to the multipath head device while a controller was reset and
deleted and the ANA state of the ports was switched between optimized
and the other states.  Connecting, resetting and deleting a controller
produced the expected nvme_ctrl_state events.  The failovers caused by
an ANA change were logged with status 0x2303 and those caused by a
reset with status 0x371.  Every nvme_failover event of a set up command
had a matching nvme_setup_cmd event for its queue and command id, and
every ANA state change showed up as a nvme_ana_state event.  A
namespace added to the subsystem while one of the ports switched
between optimized and change came up through the path on the other
port and passed reads and writes.  With all paths set inaccessible,
every failed bio was recorded as a nvme_no_path event with the fail
action, and with one path inaccessible and the other controller
resetting, every requeued bio was recorded with the requeue action.
fio finished without errors in every run except the one that is meant
to fail I/O.

Guixin Liu (5):
  nvme: add a tracepoint for controller state changes
  nvme: add a tracepoint for path failover
  nvme: add a tracepoint for ANA state changes
  nvme: multipath: update the ANA state of a namespace path under
    ana_lock
  nvme: add a tracepoint for I/O without a usable path

 drivers/nvme/host/core.c      |   3 +
 drivers/nvme/host/multipath.c |  37 ++++++--
 drivers/nvme/host/nvme.h      |   6 ++
 drivers/nvme/host/trace.h     | 154 ++++++++++++++++++++++++++++++++++
 4 files changed, 193 insertions(+), 7 deletions(-)

-- 
2.43.7


