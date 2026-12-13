Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7612606A32C
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 06:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3cBILAal;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Qx5IDAjP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Subject:Message-Id:From:Cc:Mime-Version:Date:To:Content-Type:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2elK4nh5YZW5iK7wOLoKaxroRry+ALkDLLV8BVCf3ws=; b=3cBILAalQnF9NmSeX9KRgoKRG2
	yoIYhIHsrNLqbShos5s2/ACV+amCIn8uOVsPwGp0uAG1rUwjc7WMjRaWnaHrSJ7fUw29lplt705pD
	PRI54Rtf1VEWgEnTyiaVKpNvrps7kGFCeE4M3dlXcrJlGO0yPgEMSFQ4qnz51jFzXehNq+dJTHobR
	JKwoDf2P1iktiZi2o0rvgmSi46Hrz0OBVlSbZ1fIL9b55PNZngkKtk2YFmKnJfYO63JoBxuYUpT1M
	3YQn6msV1eBiiSUrUMtstoV2FTev+FwGt2aBqywlk1iooXd3PU69SSxre+0hj76h9GQnGsVVPw7lf
	SPJlbzwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdKS-000000041zP-3CIY;
	Sun, 13 Dec 2026 06:45:04 +0000
Received: from va-1-111.ptr.blmpb.com ([209.127.230.111])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdKQ-000000041yj-0dVw
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 06:45:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797144293; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=2elK4nh5YZW5iK7wOLoKaxroRry+ALkDLLV8BVCf3ws=;
 b=Qx5IDAjP+2lp8KJiFHL4+k4mQmsp60gaOr6bq7qldauzGmnuX9n7QJ+R7Ec5D+lI2mUmpy
 uhByd95CxWjwrbdaPXGl3dIiMO1zqxoyN7FGkQv3Ckfabqa0dJRUtWUsox5qfFK92oWM6W
 vBKOggiCCPNpwAC5ZxFIRnIjNac3dhPCwWSzXjjjy88bGXAE6hK3ESeRol+Ya4Unn5bUpj
 UkI931VVU26Lp5u8E4ao64sO6iKBF9a1rYPd3B/p2C0uaiYcsHaa/TZFSH80jX+6pBKDV5
 m9ujGDfwbTo+dOwtpRLcHFjV3QMOPPG1cSY+bBG0jEYR/4StI7em03Ma9+1F2w==
X-Original-From: Jiahao Luo <luojiahao.fs@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: <linux-nvme@lists.infradead.org>
Date: Sun, 13 Dec 2026 14:44:37 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Cc: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>, 
	"Jiahao Luo" <luojiahao.fs@bytedance.com>, 
	"TRAE CLI" <traecli@bytedance.com>
X-Mailer: git-send-email 2.20.1
From: "Jiahao Luo" <luojiahao.fs@bytedance.com>
Message-Id: <20261213064437.3879623-1-luojiahao.fs@bytedance.com>
Subject: [PATCH] nvme-sysfs: avoid overflow in ctrl_loss_tmo_show()
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b1e3ee3+674d6c+lists.infradead.org+luojiahao.fs@bytedance.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_224502_265848_6A2929EF 
X-CRM114-Status: GOOD (  11.45  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ctrl_loss_tmo_store() converts the timeout in seconds into a number of
reconnect attempts by rounding up to a multiple of reconnect_delay, and
ctrl_loss_tmo_show() converts it back by multiplying the two values
again.  Both the number of attempts and the delay are bounded to fit
an int on their own, but their product is not: with reconnect_delay=3
and ctrl_loss_tmo=2147483647 the store side accepts the value and
computes 715827883 attempts, and the show side then prints the
truncated product -2147483647.

A negative ctrl_loss_tmo means "reconnect forever", so userspace
reading the attribute is told the controller is never removed while it
is in fact deleted after the configured number of attempts.

Clamp the product to INT_MAX.  That value round-trips, as storing it
again computes the same number of attempts.

Reproduced in QEMU with an nvme-tcp controller:

  # echo 3 > /sys/class/nvme2/reconnect_delay
  # echo 2147483647 > /sys/class/nvme2/ctrl_loss_tmo
  # cat /sys/class/nvme2/ctrl_loss_tmo
  -2147483647

With this patch the attribute reports 2147483647 instead.

Fixes: 764075fdcb2f ("nvme: expose reconnect_delay and ctrl_loss_tmo via sysfs")
Co-authored-by: TRAE CLI <traecli@bytedance.com>
Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>
---
 drivers/nvme/host/sysfs.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 77469214829d..c6a401393cbd 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -585,11 +585,18 @@ static ssize_t nvme_ctrl_loss_tmo_show(struct device *dev,
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
 	struct nvmf_ctrl_options *opts = ctrl->opts;
+	int ctrl_loss_tmo;
 
 	if (ctrl->opts->max_reconnects == -1)
 		return sysfs_emit(buf, "off\n");
-	return sysfs_emit(buf, "%d\n",
-			  opts->max_reconnects * opts->reconnect_delay);
+	/*
+	 * The reconnect count is rounded up to a multiple of the reconnect
+	 * delay, so their product can exceed the range accepted by the
+	 * store side.
+	 */
+	ctrl_loss_tmo = min_t(s64, (s64)opts->max_reconnects *
+			      opts->reconnect_delay, INT_MAX);
+	return sysfs_emit(buf, "%d\n", ctrl_loss_tmo);
 }
 
 static ssize_t nvme_ctrl_loss_tmo_store(struct device *dev,
-- 
2.20.1

