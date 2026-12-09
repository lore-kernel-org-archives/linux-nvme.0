Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA37606A31D
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 14:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ahS44iRm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=USPwyPTF;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=Ez1VC9Dq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:References:In-Reply-To:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dDDjxki0JgnNH/0cfvcDHXQwAHT8u7H1G0hTOuTaC/o=; b=ahS44iRmvk3xaiIaQExfP3yHAB
	i3UEbosKiexbIVNn5kITNOYnLvlO8AP9cBANflTeyi0FsW7t9azrNvIpS21XKa7hrDuH4GXkc3AEO
	58CaZIhUl+Rm/+R7C+dQhAH6ibyUksncp+VjQ5l2rzJujOXs5qXCM3C5hXexXnusGyajcwUG5C95E
	6TKc10CI7iNgbYOVUgf/tUvdV4xPvtAZkVvAyOjymYcGYvF8jPM6l6gkE5FgKOZ++H+pVPidRj6UK
	FuwDjZ7FksleZF2Nz9R/xG0m1Stq0vpB5IwfMTm07hJnJvs+DZqP/+RF2BUtwYipI7fBCUbTXm4WR
	r3Z70qYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIXq-0000000CFNW-0m7Z;
	Wed, 09 Dec 2026 14:21:22 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEsp-0000000BYOk-1GKh
	for linux-nvme@bombadil.infradead.org;
	Wed, 09 Dec 2026 10:27:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Subject:Cc:To:From:
	Mime-Version:Date:References:In-Reply-To:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=dDDjxki0JgnNH/0cfvcDHXQwAHT8u7H1G0hTOuTaC/o=; b=USPwyPTF5UUtgczyBlF3+mkXZr
	Q4sDzfQsWiy3gXpFRbjItUuRqyZrbMPnK/o0Qyve6eAJVNUYIcMR46BJpKDV/0sXaNW8oMSmOr2rN
	qreMevIslSYs7Z3By1qZ7fJrUjN7zznKcMwNFTrECHP1P9mN4yLUPREJ+efW4jkAE1G2+EMwCvCFS
	UF35N/ONsqytbuceySCy2X3biY6olbT6mCqL756cJh2vwfC3gf5pZpNWrnM//BZQojy0XDxpiFszp
	fIMUQ5qjkGGpyAWjfdp8KjYZtGT3nizGtULieev5j/+7oUoeaJhw+Ss5QGsfBaN7uFi8ymL2X+Yzo
	6efcLBHQ==;
Received: from mxct.zte.com.cn ([183.62.165.209])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEsm-00000000bDu-0V8g
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 10:26:46 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jksSl2q6pz5B7RY;
	Wed, 09 Dec 2026 18:26:31 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796811991;
	bh=Ve+PjhoM2dR5gEzyDF54B0lU1+zH64tfeJRY2fV829E=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=Ez1VC9DqcacShubOJfyJf/d44CvM+GR+zJht3mwyKMIKjWcYX3gKk0W0OxLZ8P8mf
	 ryX6mqniW9cA6cUjojPz46zW+gSFLHZ0Tsq2vVtBzK7qGyzekXCFGwlUL2ivJ12CgH
	 x0sV5TVo371D4XRtthNczDeCrEE6LgkuDzqWDROlpjBQ61yMJkmn+5IPwicW1Q3de5
	 o9FOn8VRpW2fWpdTP1AUsDuQOp42j8fJ2Oh/DPnYH6oJpk1K5/splorh6v8zQBTPuY
	 5NlKDmEVUbulN7h+RLmRZu/zsPSf6CI/WnQxoBsoDTHlIybeJ/OpHPvBUDv2rRXVgh
	 Sm1LgTdSaQBcQ==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6B9AQLIT039921;
	Wed, 9 Dec 2026 18:26:21 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 9 Dec 2026 18:26:23 +0800 (CST)
X-Zmail-TransId: 2afc6b192ccfb4c-9e1c6
X-Mailer: Zmail v1.0
Message-ID: <20261209182623878bdgDtznfPAdyJ8C2MUHQt@zte.com.cn>
In-Reply-To: <20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn>
References: 20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn
Date: Wed, 9 Dec 2026 18:26:23 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDEvMl0gbnZtZXQ6IHJlamVjdCBhIHNob3J0IFBSIGxvZyBwYWdlIHJlYWQgd2l0aG91dCBjb25zdW1pbmcgdGhlIGVudHJ5?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl2.zte.com.cn 6B9AQLIT039921
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 09 Dec 2026 18:26:31 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B192CD7.000/4jksSl2q6pz5B7RY
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_102644_548068_8C17D9B2 
X-CRM114-Status: GOOD (  12.03  )
X-Spam-Score: -2.5 (--)
X-Mailman-Approved-At: Wed, 09 Dec 2026 06:21:20 -0800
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_execute_get_log_page_resv() pops the oldest persistent reservation
log entry with kfifo_get() before it copies the fixed-size log page into
the host buffer.  A host that asks for fewer bytes still passes
nvmet_check_transfer_len(), which only compares the command's own NUMD
with the transfer length, and the copy then fails in nvmet_copy_to_sgl().
The request returns NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR, but the
entry has already left the queue and log_mgr->lost_count has been
adjusted, so the notification is lost for that controller.

Check the transfer length against sizeof(struct nvme_pr_log) before
taking the entry and return the same status the failing copy would have
returned.  A short read keeps failing, but the queue and the lost
counter stay intact.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with two nvme-loop
controllers sharing a reservation-enabled namespace.  One host registers and
releases a write-exclusive reservation so the other receives a
RESERVATION_RELEASED entry, which is then read with a 4-byte Get Log Page
followed by a full 64-byte read.  The short read is rejected by both kernels;
the difference is whether it consumes the queued entry:

  unpatched                            patched
  short 0x600f; full count=0           short 0x600f; full count=2, type=2

Only nvme-loop was exercised; tcp/rdma and the zero-length NUMD path were not.

 drivers/nvme/target/pr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index 8c818f24815b..4205224ee568 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -105,6 +105,12 @@ void nvmet_execute_get_log_page_resv(struct nvmet_req *req)
 		return;
 	}
 
+	if (req->transfer_len < sizeof(log)) {
+		req->error_loc = offsetof(struct nvme_common_command, dptr);
+		nvmet_req_complete(req, NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR);
+		return;
+	}
+
 	mutex_lock(&log_mgr->lock);
 	if (!kfifo_get(&log_mgr->log_queue, &log))
 		goto out;
-- 
2.43.0

