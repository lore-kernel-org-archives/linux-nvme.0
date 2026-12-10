Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FFA606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 05:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qBZ5u4Wd;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=BH/7N8a1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:References:In-Reply-To:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dmRhik/aLyhY3bPC1GudN+FZECa/2KWLpdrdcVor/QE=; b=qBZ5u4Wdtnxw0q+xzEw37XsTAA
	be7CQbaHIiwoh6jFdhtLHnHlZakjllsDagJ+eBD4hYCkXqfIocqqywUgfu+8aDyJ9utQ/LPPzi3Gu
	IoTK6YcSbY+Wlzc/B8UQE+oHgGL3K+I99sAZXWU3UYOIPLIgc0zapvYhzGC40sv0h3HOP6xmEG6VV
	ECzeP9ZuPzL4vSJzF0xBqV6DOuIiAYJRW0H4cCEeo7PGD/8vcvCw+s75LJBM0EcMfxgbu7fYW57ty
	Mq9NcLQKOb7XKnUSZHr0Ejtv/XsM7E7eKxW7/DfWu+8MeixT/T60Dzzo0ei8ThztTTUWiAgIBgRdg
	p4eaW2wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xccGd-00000003z6H-27CC;
	Sun, 13 Dec 2026 05:37:03 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctZ-0000000Euzf-0cZB
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 12:05:12 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jlWbn30H4z4xNvG;
	Thu, 10 Dec 2026 20:04:53 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796904293;
	bh=YrZ5llMFN38u0RaoDdkM2Wtf701/Yas/N/zgNmXuwy8=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=BH/7N8a1hvEuUbhkMv1+5rdQibj0QQ/El27uRVcPlgetvjVx3jnevAAnjqYwN7TyR
	 Z50aJASqSEUFvI56E0BfYLr99XXAi4QAdGpJ6fpnaT0TxquheKETYRAAeYpDyNRYkd
	 OB8U6X/brJ4cS13WlnDqy7vKAzip2M1D54dZ1J6I7RKmFVoiJQxLf3PctjO/Hp+6bG
	 k9DaXjwncKvKgntGOZ8O2Tk2l4z6xw08zfGyDizP7Dut1IiGS9C6QqKM+t/ENGx05/
	 IuiUSf22gsp/P4k+IjCnyeu0+giXm/dgDcbwJesSFSMuVPWCD9qEZ1BAAGOMpeusc5
	 U01kZi7AQkCAQ==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6BAC4nm9069292;
	Thu, 10 Dec 2026 20:04:49 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 20:04:52 +0800 (CST)
X-Zmail-TransId: 2afc6b1a9564725-34511
X-Mailer: Zmail v1.0
Message-ID: <20261210200452368ERDZkjP421eSuk9-XMQ_c@zte.com.cn>
In-Reply-To: <2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn>
References: 2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn
Date: Thu, 10 Dec 2026 20:04:52 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyIDEvMl0gbnZtZXQ6IHJlamVjdCBhIHNob3J0IFBSIGxvZyBwYWdlIHJlYWQgd2l0aG91dCBjb25zdW1pbmcgdGhlIGVudHJ5?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6BAC4nm9069292
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 10 Dec 2026 20:04:53 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A9565.000/4jlWbn30H4z4xNvG
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_040509_528745_97ACF2BC 
X-CRM114-Status: GOOD (  11.59  )
X-Spam-Score: -4.4 (----)
X-Mailman-Approved-At: Sat, 12 Dec 2026 21:37:00 -0800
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

Use nvmet_check_data_len_lte() before nvmet_zero_sgl() so the status
follows NVME_CMD_SGL_ALL and a rejected read does not touch the host
buffer.  The queue and the lost counter stay intact.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---

Tested on 7.4.0-rc5-next-20261204 (QEMU/TCG guest on ubuntu01,
10.57.165.8, gcc 10.5.0) with two nvme-loop controllers sharing a
reservation-enabled namespace.  One host registers and releases a
write-exclusive reservation so the other receives a
RESERVATION_RELEASED entry, which is then read with a 4-byte Get Log
Page followed by a full 64-byte read.  The short read is rejected by
both kernels; the difference is whether it consumes the queued entry:

  unpatched                            patched
  short 0x600f; full count=0           short 0x600f; full count=2, type=2

The unpatched and patched rows above are from the same v2 build on
next-20261204.  Only nvme-loop was exercised; tcp/rdma and the
zero-length NUMD path were not.

 drivers/nvme/target/pr.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index 63ea607d4864..0dd9d7e3ba7c 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -99,6 +99,9 @@ void nvmet_execute_get_log_page_resv(struct nvmet_req *req)
 	u64 cur_count;
 	u64 next_count;
 
+	if (!nvmet_check_data_len_lte(req, sizeof(log)))
+		return;
+
 	status = nvmet_zero_sgl(req, 0, req->transfer_len);
 	if (status) {
 		nvmet_req_complete(req, status);

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.27.0

