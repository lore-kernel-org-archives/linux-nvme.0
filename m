Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A6A606A323
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 03:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LVdVDmEs;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=V7uzj5iP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KkA9MErzb3wvxLkLFnjcqb3co1dzXnyLqkgq7A2Lu7s=; b=LVdVDmEss8yMmp
	/NRr4qBQJBxVNcbkIA18KGA8sShXe4C5oGR0M3AcO54XWx3zHqMSppAGZx58RjxPxFkyDeyM0J7Us
	eU9vImgtAIntJhFvJ3zplehTSIYxVpS/fKIuUqm25JzV1kJbo7ZTzTSk+nHd9jHtQ1KzeScx7Pb/d
	AGqT3UAR6TjGKW47aw++nyOfiYwrKCz5B/R73ViXatjHgHU+v6Y8dAg59CmwD+Zub+7aNIvdGmebJ
	NUzcdLXeh953NYN1xkG/COWjeeV3H1Orq7QoalmpklO8zzp+9KpmNDwbL74sY52jNZ8MktpF8ElCD
	0QWca75zR10P1tMAfkJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbJR-0000000A7lh-15R5;
	Wed, 02 Dec 2026 03:47:21 +0000
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbJN-0000000A7j5-05FV
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 03:47:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796183234; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=KkA9MErzb3wvxLkLFnjcqb3co1dzXnyLqkgq7A2Lu7s=;
	b=V7uzj5iPjXbgueY2PUK/vHhHM3UZhaiSt3dy9soExgnj8YQwP69u0LEjgM4DwfUlRrM3f79yfyNCmp68wjSdwKx4MlIQkwQq0Kg5x11M47G+AF3l1pNaIbKAAUb4bnC0A5tpnCIpJxdy+gA3x5jD9yL46oSmY5OB9FTkbtrTObo=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XG6LRPG_1796183233;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XG6LRPG_1796183233 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 11:47:14 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 2/4] nvmet: read CRTO from the capability register
Date: Wed,  2 Dec 2026 11:47:05 +0800
Message-ID: <20261202034707.3844378-3-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261202034707.3844378-1-kanie@linux.alibaba.com>
References: <20261202034707.3844378-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_194717_246385_797C1A02 
X-CRM114-Status: GOOD (  11.64  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CRTO property reports the controller ready timeout, which lives in
the CAP register. nvmet_execute_prop_get() extracts it from CSTS
instead, where only the low bits are defined, so the property always
reads zero. Any host or tool that reads CRTO directly then gets 0
rather than the advertised CAP.TO.

Read NVME_CAP_TIMEOUT() from ctrl->cap.

Fixes: 1e058089d28f5 ("nvmet: implement crto property")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---

Reproduced in a QEMU/KVM guest with nvmet-tcp loopback by issuing a
fabrics Property Get for CRTO (offset 0x68) and CAP via
NVME_IOCTL_ADMIN_CMD. Unpatched: CRTO reads 0 while CAP.TO is 15.
Patched: CRTO reads 15, matching CAP.TO. No injection needed.
 drivers/nvme/target/fabrics-cmd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/fabrics-cmd.c b/drivers/nvme/target/fabrics-cmd.c
index 6f0fc695e649..35d8c2abfcaf 100644
--- a/drivers/nvme/target/fabrics-cmd.c
+++ b/drivers/nvme/target/fabrics-cmd.c
@@ -69,7 +69,7 @@ static void nvmet_execute_prop_get(struct nvmet_req *req)
 			val = ctrl->csts;
 			break;
 		case NVME_REG_CRTO:
-			val = NVME_CAP_TIMEOUT(ctrl->csts);
+			val = NVME_CAP_TIMEOUT(ctrl->cap);
 			break;
 		default:
 			status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
-- 
2.43.7


