Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95100606A32F
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 11:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SVabhE8W;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vkwedX29
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nWd8XBHZ0+xNhngBVQK1o1FF0axatWbWiLVcl77Tw24=; b=SVabhE8W+9eCGi
	o9Lg3bzSpqLDOBQ6jJQbCVs94kieSwL9y8S4UWmZT2e47bpd+pXTMVxFj0vAliULlVQiU9gNZfOAp
	y0w7r0nnQ/Oxy9/6JzfHLPxK9J6i9G+oc8lXhDPXYsMchYhAvkvP4p6Vvnp1eWIHmLMgiTrNimZJo
	5chVyAWakBzAEvK+ZcnQUioJ5DzICtlv6n4c9+nKhTXdcnYnDAgyWSHskJXiGzBuvwWhocpMuo42j
	3uvIKEyJx5gOVINlePFtd3FsvZoh7alR4M6KY8RgoeX5aemlDrx7gWqoN5HCvu5WqOyAe/Bi9/3+f
	FhnXhrqolGmKZmyIqYtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYizP-0000000BOWv-10KR;
	Wed, 02 Dec 2026 11:59:11 +0000
Received: from out30-119.freemail.mail.aliyun.com ([115.124.30.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYizM-0000000BOTG-0Gnp
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 11:59:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796212743; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=nWd8XBHZ0+xNhngBVQK1o1FF0axatWbWiLVcl77Tw24=;
	b=vkwedX29Y1/0m1wctk3WrGDcCVwIbg1Os3W3tBlowAKB9oc9zw3fRhGsSxv91axuSvYsm504wro6GfySX5wVe1qy2NNBv5uGr47LY6NBOm06n/V6Va82TSeqemZp0bVXGI+nqvpkF9YRyAGfETdLXdu2CvlrJrSJYXj1GZZFdrY=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGAGc6S_1796212742;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGAGc6S_1796212742 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 19:59:03 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v2 1/5] nvme: mask the status before checking for Host Identifier Inconsistent
Date: Wed,  2 Dec 2026 19:58:52 +0800
Message-ID: <20261202115856.2235187-2-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261202115856.2235187-1-kanie@linux.alibaba.com>
References: <20261202115856.2235187-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035908_302836_8DF46838 
X-CRM114-Status: GOOD (  13.65  )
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

nvme_pr_resv_report() retries with the legacy data structure when the
controller returns Host Identifier Inconsistent, but compares the raw
status returned by nvme_execute_rq(). A controller that sets the DNR
bit on that status never matches, so the fallback never happens and
the reservation report fails against such controllers.

Mask the status with NVME_SCT_SC_MASK, like nvme_status_to_pr_err()
already does.

Fixes: 5fd96a4e15de8 ("nvme: Add pr_ops read_keys support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---

Reproduced in a QEMU/KVM guest with nvmet-tcp loopback. A TEST-ONLY
injection in the test target (not part of this patch) makes it reject
Extended Data Structure reservation reports with Host Identifier
Inconsistent | DNR, emulating a third-party controller, while accepting
the legacy structure.

Unpatched: nvme_pr_resv_report() compares the raw status, the DNR bit
prevents the match, and no legacy retry is sent (one resv_report, eds=1;
read-keys fails). Patched: the masked comparison matches, a second
resv_report with eds=0 is sent and read-keys succeeds.

Regression without the injection: EDS reservation report and read-keys
succeed directly.
 drivers/nvme/host/pr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pr.c b/drivers/nvme/host/pr.c
index f5711702b16a..f0aebf890e07 100644
--- a/drivers/nvme/host/pr.c
+++ b/drivers/nvme/host/pr.c
@@ -219,7 +219,7 @@ static int nvme_pr_resv_report(struct block_device *bdev, void *data,
 retry:
 	ret = __nvme_send_pr_command(bdev, cdw10, cdw11, nvme_cmd_resv_report,
 			data, data_len);
-	if (ret == NVME_SC_HOST_ID_INCONSIST &&
+	if ((ret & NVME_SCT_SC_MASK) == NVME_SC_HOST_ID_INCONSIST &&
 	    cdw11 == NVME_EXTENDED_DATA_STRUCT) {
 		cdw11 = 0;
 		*eds = false;
-- 
2.43.7


