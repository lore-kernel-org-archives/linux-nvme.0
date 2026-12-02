Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45FB606A322
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 03:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=raykk0lD;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pO8J+2zA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ffgumw6PAHkYgQRw2mr5kSLiy2AutdOidcfrhTRjcQE=; b=raykk0lDiolK4NhFUUy1YATfJt
	WsOfnctSLgj71q7QjbI997zSSZOTtbm6/8Lzn2AMMsN9q2RG0wog8jihMZVgYKOkn4NQyi+RQSZ8z
	RU6VF9Ws9mOG0kJVN4Zj/YSw5a4ZqjwY6kCg+w6aa2j0eDGAvE7uKGqsix3M4LqnAmv8l6qN1+EoX
	sknu1ZTxTZKwbU1lvKd4XU7nFZz5yTg9IBwwKeO3dY1HKCp1AIBwnjlL0zfVyKQNHrZIp9o9+iO6L
	KIO1ydNSodL+pog7Qz5JYI81EQYEtGZKuo0GmMeRlR/tv/FXskWxY7y333YmMXTjd1GOYvMN9QkSU
	6YSqD06A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbJP-0000000A7l7-44jd;
	Wed, 02 Dec 2026 03:47:19 +0000
Received: from out30-113.freemail.mail.aliyun.com ([115.124.30.113])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbJL-0000000A7iv-2MdK
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 03:47:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796183233; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Ffgumw6PAHkYgQRw2mr5kSLiy2AutdOidcfrhTRjcQE=;
	b=pO8J+2zAQPAGrUI+PI7d/ZqkhUpHb1NK6ssXOYCzDuOKB7+PYTIVmsN7JZ7vTTVzdHSxOf3vCI9P6d45TDd/SofAbbITrp2mjiyUOlrMIq3cqXpkrq5+3cA8pRyNJBZvGmsRYLqOubOBNVtLNGYo1yl9/UbSM2pH/0RK/yjns1s=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XG6LROZ_1796183232;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XG6LROZ_1796183232 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 11:47:12 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 0/4] nvme: target and host fixes from a drivers/nvme audit
Date: Wed,  2 Dec 2026 11:47:03 +0800
Message-ID: <20261202034707.3844378-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_194716_580915_69E04996 
X-CRM114-Status: GOOD (  10.78  )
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

A static audit of drivers/nvme turned up these four independent bugs.
Each patch has its own reproducer and regression run, described below
the --- line.

  nvme: mask the status before checking for Host Identifier Inconsistent
    The EDS->legacy reservation report fallback never triggers when the
    controller sets DNR.

  nvmet: read CRTO from the capability register
    The CRTO property is extracted from CSTS and always reads zero.

  nvmet: snapshot the passthru command before completing the request
    nvme_passthru_end() reads req->cmd after the loop host request has
    been freed.

  nvmet-auth: select the configured DH group from the host's list
    DH group negotiation keeps a group the host did not offer and the
    fallback is dead logic.

Testing: QEMU/KVM guest, 7.3.0 kernel with KASAN, nvmet-tcp, nvme-loop
and nvmet passthru to a QEMU nvme backend. Each fix was reproduced on
the unpatched code, verified with the same recipe after patching, and
regression-tested with the test-only injections removed. The
passthru use-after-free is evidenced by free/read address tracking; the
test kernel's module-side KASAN does not splat on that access, as noted
in patch 3. The test-only injections live in the test environment only,
not in these patches.

Guixin Liu (4):
  nvme: mask the status before checking for Host Identifier Inconsistent
  nvmet: read CRTO from the capability register
  nvmet: snapshot the passthru command before completing the request
  nvmet-auth: select the configured DH group from the host's list

 drivers/nvme/host/pr.c                 |  2 +-
 drivers/nvme/target/fabrics-cmd-auth.c | 21 +++++++++++++--------
 drivers/nvme/target/fabrics-cmd.c      |  2 +-
 drivers/nvme/target/passthru.c         | 10 +++++++++-
 4 files changed, 24 insertions(+), 11 deletions(-)

-- 
2.43.7


