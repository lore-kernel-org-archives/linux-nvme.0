Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B064D606A323
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 11:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lrHuEQtk;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VOcJAQCE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8FfIrIdMS7FJkbTCQeM9o+IXE38fmmxbzXTwwkVdJA8=; b=lrHuEQtk6yT+lCX08B1hf+R9cS
	2yeTqlT/bKZUlX7lcrXyVePF9vRPtpasCe7UWMSceAaksn4AocQ4Gk6YlW9baLGQIbgxTkI6BqqsK
	54qymmjW64ffkULDGYA5DMPzfEl3RJAMozYaCoQ7qat2al6bWbdhSTkw+glFkH7/LbNFHYXJP7viZ
	lq48brCQ/wjAQbQaLluQQ46GzUeaIYNkH/etooeKQM+PGph/NoL8E8wji6fxbLMv8YudEWqs4cd32
	LU8ePnKpnRi0oduMHV41qV8QPNV8jSXTLYBCt4cuf7yY4OKBAw4rOZ6ntgTBt5QHA9h7qwyXQ4ull
	mfDegizg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYizM-0000000BOUw-3UBm;
	Wed, 02 Dec 2026 11:59:08 +0000
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYizJ-0000000BOTF-3k4c
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 11:59:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796212742; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=8FfIrIdMS7FJkbTCQeM9o+IXE38fmmxbzXTwwkVdJA8=;
	b=VOcJAQCE+r5gnq4dxOQKWN6wja8yuBSRV+jwD0fT9eIASn834gcHRVIp0sln7fSrV1/t/Rug0ez+J2sn3P1eUXK+QrUM3SYI/MPICiLJ0wGtxA/83CX+b1AJ3khWIQ9NKgv8xOM+D7V4qqaS+H4mM9whFgD5WbljzE4VJ3My/3A=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGAGc5p_1796212741;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGAGc5p_1796212741 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 19:59:02 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v2 0/5] nvme: target and host fixes from a drivers/nvme audit
Date: Wed,  2 Dec 2026 19:58:51 +0800
Message-ID: <20261202115856.2235187-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035906_456722_56632F6D 
X-CRM114-Status: GOOD (  11.16  )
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
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A static audit of drivers/nvme turned up these independent bugs. Each
patch has its own reproducer and regression run, described in the notes
below its diff.

  nvme: mask the status before checking for Host Identifier Inconsistent
    The EDS->legacy reservation report fallback never triggers when the
    controller sets DNR.

  nvmet: read CRTO from the capability register
    The CRTO property is extracted from CSTS and always reads zero.

  nvmet: complete the passthru request after applying command effects
    nvme_passthru_end() reads req->cmd after the loop host request has
    been freed.

  nvmet-auth: reject negotiation when the configured DH group is not
    offered
    DH group negotiation advertises a group the host did not offer.

  nvmet-auth: require a DH value when a DH group was negotiated
    A reply with dhvlen == 0 bypasses the negotiated DH key exchange.

Testing: QEMU/KVM guest, 7.3.0 kernel with KASAN, nvmet-tcp, nvme-loop
and nvmet passthru to a QEMU nvme backend. Each fix was reproduced on
the unpatched code, verified with the same recipe after patching, and
regression-tested with the test-only injections removed. The
passthru use-after-free is evidenced by free/read address tracking; the
test kernel's module-side KASAN does not splat on that access, as noted
in patch 3. The test-only injections live in the test environment only,
not in these patches.

---
Changes since v1:
- passthru: apply the command effects before completing the target
  request instead of snapshotting req->cmd, which also keeps the
  passthru reference alive across nvme_passthru_end() (Sashiko).
- auth negotiation: drop the fallback to another offered group; it
  races on the controller-wide DH context across queues and downgrades
  to NULL DH. Require the configured group to be offered instead
  (Sashiko).
- Add a fix for a pre-existing DH exchange bypass: a reply with
  dhvlen == 0 was accepted even when a non-null DH group was negotiated
  (Sashiko).

v1: https://lore.kernel.org/all/20261202034707.3844378-1-kanie@linux.alibaba.com/

Guixin Liu (5):
  nvme: mask the status before checking for Host Identifier Inconsistent
  nvmet: read CRTO from the capability register
  nvmet: complete the passthru request after applying command effects
  nvmet-auth: reject negotiation when the configured DH group is not
    offered
  nvmet-auth: require a DH value when a DH group was negotiated

 drivers/nvme/host/pr.c                 |  2 +-
 drivers/nvme/target/fabrics-cmd-auth.c | 32 ++++++++------------------
 drivers/nvme/target/fabrics-cmd.c      |  2 +-
 drivers/nvme/target/passthru.c         | 10 +++++++-
 4 files changed, 20 insertions(+), 26 deletions(-)

-- 
2.43.7


