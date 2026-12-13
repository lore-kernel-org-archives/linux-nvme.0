Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39774606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 06:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4iHVu6cH;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=BHnLNZV4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Message-Id:Subject:Cc:From:Content-Type:Mime-Version:Date:To:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ibEGR6NKEZNZQiZBi32oSQUsBXUO2JZa+h8wm72Rj3I=; b=4iHVu6cH5bMEDt8kEayL198s6L
	xw8cJhWLNnwG8DoCaR6UmEjQyr/nv3UlpPDXCVsWN4ev1dadk/bawrj5wrrmTmkOmfae59RP9ePoK
	xLPwBo9xaIkZwqLV1EfI05/DYkrA0WCum4mlJJat0hICmseztPbczzga94wX2PiGdNI8u0P1CWnP9
	KgEb+0EXecuCkB3YKpThB8y9FWLK+8eQjIJefijYpjTvzRtKPKxjH+2KNPE+QJClKuTPkpnapQI6v
	vvyDCgGE/90et6kvsAt5lWvG6uJQDgSR2rBi1P5LtQX8uq48kDq1uNpz803ZyoqxSNOk+OhIKLitq
	LXTZyXSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdTC-000000042NA-0SwD;
	Sun, 13 Dec 2026 06:54:06 +0000
Received: from va-1-115.ptr.blmpb.com ([209.127.230.115])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdT9-000000042Mm-39HZ
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 06:54:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797144836; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ibEGR6NKEZNZQiZBi32oSQUsBXUO2JZa+h8wm72Rj3I=;
 b=BHnLNZV4jCuVkV3468gmQ9c0xBALCjkcGG3LAPsjZsT3ve7eaeeMUvSJpwtJmO+RkcfGpA
 mi8uL20OZCI6bIAD0GjZIo+W5Gph/GeXrIzlQSPxoNaSlyT1GuKruvhRCcm/2E027DkyRD
 QGUMFJ/VPLIw4PNgdX/U7SYNIP8TyJLh8mLg89lnwLSFmSPrmlh/+Z2Mqc4G8Ox1zrx0ms
 +7U1cfv50exuk+ok3sXAJhnJfldZlqCa08oL72yDFXpdRE3l5Xi6XOli0anAGAZwDsnX+k
 7/G53wLxobJwOmNO92AyJcB/UVaM2onJzfm2NMPtL/07PnbJn9fLH/AWXwsktw==
To: <linux-nvme@lists.infradead.org>
Date: Sun, 13 Dec 2026 14:53:43 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
From: "Jiahao Luo" <luojiahao.fs@bytedance.com>
Cc: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>, 
	"Jiahao Luo" <luojiahao.fs@bytedance.com>
Subject: [PATCH v2] nvme-sysfs: avoid overflow in ctrl_loss_tmo_show()
X-Original-From: Jiahao Luo <luojiahao.fs@bytedance.com>
Message-Id: <20261213065343.3890162-1-luojiahao.fs@bytedance.com>
X-Lms-Return-Path: <lba+26b1e4103+58e1e8+lists.infradead.org+luojiahao.fs@bytedance.com>
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_225403_908410_1AFA9F63 
X-CRM114-Status: GOOD (  12.07  )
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

Changes since v1:
  - Remove a Co-authored-by trailer with an undeliverable
    address.

Fixes: 764075fdcb2f ("nvme: expose reconnect_delay and ctrl_loss_tmo via sysfs")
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

