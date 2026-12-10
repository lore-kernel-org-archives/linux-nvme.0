Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557F5606A6A5
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 18:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Imq7wOFz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3bEkgGa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=80DzNUTLurvQvVA6r4eRwftBIAkUuS7KaydiDilUamw=; b=Imq7wOFzCaYulYTHWv+bLRsWn/
	mvTyMO6r8Ig/FO+n0OKidH2CrnCLpeBkotNn0bWNEQPl+4FsGmsNSVxUmQ6YIpC0hI3dBl7peglYb
	bnEJclAhHo9VLhnSii5GZ0uVk2ikv80yRGCD9bN4xsMIarUBL+l3xFGfCgp5YFv7xRfG7psu2Qpc+
	whCRgjWZB/Igf2KWD/v6Cyo9ebc/vOR/nQ5A4IKj1/VvMPpHVMlNyEPa2QEI4uF+5bNkjNVyK3J7Y
	ncja06GdZoCVB6ucOYe6LqYZUvD8nMHnq5qsROcU/OP1yUk9VDzW77lx/HoaicjGY58n/RMbQB+eA
	ludKeTtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiZM-0000000GGOE-0Ori;
	Thu, 10 Dec 2026 18:08:40 +0000
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiZI-0000000GGNq-2o1Q
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 18:08:38 +0000
Received: by mail-lf1-x134.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so2134092e87.1
        for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 10:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926114; x=1797530914; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=80DzNUTLurvQvVA6r4eRwftBIAkUuS7KaydiDilUamw=;
        b=r3bEkgGaABbB9tY6PHJlrf+oDMChZ4JzegiZePn2iYXo4yFgC+3t4BD4U81A4jiG7Y
         NNGCc/ArJ/TwDlxEnLMSEyS0A4jBUHtRCPfBK8KR4uUpOW4pZJBJ/2Pit6Dstge9OK2i
         w1AxsSAf39ibFe4Oky1zUY1O+I9x0xmiNmuEkmvsO1PHZcrsMWoPgRgPeLJlVfmSnRd2
         v4ibYBWZjh1eZRn5EGzn2r7T1dv4xXmb0cYtfz7pMrzn82cb+71u10iYt3mklTE2P9u/
         qana+o7JqFUwv8uKwsbV8R9FmFPsON/lFP6TAhmyFBIoXAQr4jv4+9fyFSTkNE+YXGo8
         A7wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926114; x=1797530914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80DzNUTLurvQvVA6r4eRwftBIAkUuS7KaydiDilUamw=;
        b=p3FqpjI8l11uZeoiekv3Bsz6k8QcIzyX9rEEGYSECRywFeXOl8Sblp45qremaENOXk
         Kgl7Q3gKIX5xwq2V6YXlHDJfvQb4vOKPnak0/Z8h7fzxb155WLqgwbquYNjdqh52KLRL
         1itiWkyjL7V/THuJFhB23bESAtA5odgjucipxZGgheBeDV5+tfOcHzBujMA1hDaQ7/rb
         cA6kj02/GAMFoWNGiaHtlFvZQ5P4rjOZhLa66pXonNg/1PfL/UmYR0ToV9Q6ncI7v2P2
         HoXSg45Q5eip8H+TkCRP6+gHgI48Nrz9xaufxsK9Osc21g5TERzCMiF28pP/UuF+TWmy
         +yWg==
X-Forwarded-Encrypted: i=1; AL+hErF8aLk5YnwwB+2US2NkOdoPWiWDbfswM/5lYjvAUKRB2u0tp82QTZ04astTrtZa7VtonwwH+Jpd4saT@lists.infradead.org
X-Gm-Message-State: AB4q+uGnXSzD8eAbwiJa1Fx+2fFRAZm81+yl2LA+kIIqMFQOU9iaTb7P
	MGbGxwj1snqO7xcJkCkKqDJEAh0e5LAKU2rjvZZKPwYTADmKg1ZM0PfhG+HbMNxhpDU=
X-Gm-Gg: AZFdTZdsutMmL1gF7UQe1ALz3zRbnUKNbOkBlApOlqDJhdFtdT/A6RABvUbZo2X0nxt
	mL8EZMZ23kOieqQS51oX8tdrTKmTyYRdX2mCq82ShXOCVDrpzqs+qhrKqBunDGGlRktvZaKOHGz
	zHqBIbHcUgzuTYjg90rtKPv2oxF4FgkbXj4ORv8HnU4/vfrprP8o1pU4qUHjUyIez/pe8cxavYF
	Bc3rQz4fgk62CDg/PYqYwkte8gt9gM+XuUcZkigcQWNgbR14S4uvCl+NXG7cFUy/bx+3rwoPBnP
	+YNFi3vwD6JkgK/C6UU0PTcI9nv/SH1Th/PWB6YOf/fCy4tVZFnmq2GZHDzj9F7iem6UDuCPwL/
	JzWEwBKviIc5oJYW2aW/KjbQBRA3yF6fPLv0w+X/hUGOYUdH5PBUmWt+OVTNl8MrzFgcMo460cd
	st00ybVEEA5tRWkoDdP6jDM3RUN8KWsvjnsEBLZkEdnT4NCwZ/bv4oriS2iF6xAaxeHMNpFsCsj
	K1Xa3YqmunqfOojeSHF82qwWd88pZ79gL+tj0W/IY38d7Vx9DTrp59/dA7mP+zvTUsjENbQ9H89
	hFBzfXRyKp/Ei47wxLadghH6z8D3LbvONZa6xVVSNY8=
X-Received: by 2002:a05:6512:224b:b0:5c3:9b2e:745 with SMTP id 2adb3069b0e04-5c5055a7428mr6319e87.49.1796926113722;
        Thu, 10 Dec 2026 10:08:33 -0800 (PST)
Received: from sc-mac-012 ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504754858sm52766e87.2.2026.12.10.10.08.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 10:08:33 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: Yao Sang <sangyao@kylinos.cn>,
	linux-nvme@lists.infradead.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH 6.1] nvme: fix command effects log lifetime for multipath heads (CVE-2026-98814)
Date: Thu, 10 Dec 2026 21:08:29 +0300
Message-ID: <20261210180830.55685-1-d.kandybka@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100836_765658_29F7CFF3 
X-CRM114-Status: GOOD (  16.08  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yao Sang <sangyao@kylinos.cn>

[ Upstream commit 72ece656abd4de8645a421fb482d7a11e6533a45 ]

KASAN reported a use-after-free when an I/O passthrough command was sent
through a multipath namespace head after the controller path that first
created the head had been removed:

  BUG: KASAN: slab-use-after-free in nvme_command_effects+0x192/0x200 [nvme_core]
  Read of size 4 at addr ffff888141b14400 by task nvme/19811
  nvme_command_effects+0x192/0x200 [nvme_core]
  nvme_cmd_allowed+0x7e/0x1b0 [nvme_core]
  nvme_user_cmd.constprop.0+0x1b5/0x450 [nvme_core]
  nvme_ns_head_chr_ioctl+0xf4/0x2a0 [nvme_core]

Move the log cache to the subsystem, with one entry per command set. Both
controllers and namespace heads hold subsystem references, keeping their
log pointers valid until subsystem release.

Fixes: be93e87e7802 ("nvme: support for multiple Command Sets Supported and Effects log pages")
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Yao Sang <sangyao@kylinos.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
[Dmitry: dropped __guarded_by() usage (not available in this branch),
removed changes to nvme_init_effects(), nvme_init_effects_log() and
nvme_check_ctrl_fabric_info() - these are not present in this version.]
Signed-off-by: Dmitry Kandybka <d.kandybka@gmail.com>
---
 drivers/nvme/host/core.c | 28 ++++++++++------------------
 drivers/nvme/host/nvme.h |  2 +-
 2 files changed, 11 insertions(+), 19 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f35165aa0bb7..dbcfd3c13625 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2849,9 +2849,16 @@ static void nvme_release_subsystem(struct device *dev)
 {
 	struct nvme_subsystem *subsys =
 		container_of(dev, struct nvme_subsystem, dev);
+	struct nvme_effects_log *cel;
+	unsigned long i;
 
 	if (subsys->instance >= 0)
 		ida_free(&nvme_instance_ida, subsys->instance);
+	xa_for_each(&subsys->cels, i, cel) {
+		xa_erase(&subsys->cels, i);
+		kfree(cel);
+	}
+	xa_destroy(&subsys->cels);
 	kfree(subsys);
 }
 
@@ -3021,6 +3028,7 @@ static int nvme_init_subsystem(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 	kref_init(&subsys->ref);
 	INIT_LIST_HEAD(&subsys->ctrls);
 	INIT_LIST_HEAD(&subsys->nsheads);
+	xa_init(&subsys->cels);
 	nvme_init_subnqn(subsys, ctrl, id);
 	memcpy(subsys->serial, id->sn, sizeof(subsys->serial));
 	memcpy(subsys->model, id->mn, sizeof(subsys->model));
@@ -3120,7 +3128,7 @@ int nvme_get_log(struct nvme_ctrl *ctrl, u32 nsid, u8 log_page, u8 lsp, u8 csi,
 static int nvme_get_effects_log(struct nvme_ctrl *ctrl, u8 csi,
 				struct nvme_effects_log **log)
 {
-	struct nvme_effects_log *old, *cel = xa_load(&ctrl->cels, csi);
+	struct nvme_effects_log *old, *cel = xa_load(&ctrl->subsys->cels, csi);
 	int ret;
 
 	if (cel)
@@ -3137,7 +3145,7 @@ static int nvme_get_effects_log(struct nvme_ctrl *ctrl, u8 csi,
 		return ret;
 	}
 
-	old = xa_store(&ctrl->cels, csi, cel, GFP_KERNEL);
+	old = xa_store(&ctrl->subsys->cels, csi, cel, GFP_KERNEL);
 	if (xa_is_err(old)) {
 		kfree(cel);
 		return xa_err(old);
@@ -5193,19 +5201,6 @@ void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
 }
 EXPORT_SYMBOL_GPL(nvme_uninit_ctrl);
 
-static void nvme_free_cels(struct nvme_ctrl *ctrl)
-{
-	struct nvme_effects_log	*cel;
-	unsigned long i;
-
-	xa_for_each(&ctrl->cels, i, cel) {
-		xa_erase(&ctrl->cels, i);
-		kfree(cel);
-	}
-
-	xa_destroy(&ctrl->cels);
-}
-
 static void nvme_free_ctrl(struct device *dev)
 {
 	struct nvme_ctrl *ctrl =
@@ -5218,8 +5213,6 @@ static void nvme_free_ctrl(struct device *dev)
 		blk_put_queue(ctrl->fabrics_q);
 	if (!subsys || ctrl->instance != subsys->instance)
 		ida_free(&nvme_instance_ida, ctrl->instance);
-
-	nvme_free_cels(ctrl);
 	nvme_mpath_uninit(ctrl);
 	nvme_auth_stop(ctrl);
 	nvme_auth_free(ctrl);
@@ -5253,7 +5246,6 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
 	spin_lock_init(&ctrl->lock);
 	mutex_init(&ctrl->scan_lock);
 	INIT_LIST_HEAD(&ctrl->namespaces);
-	xa_init(&ctrl->cels);
 	init_rwsem(&ctrl->namespaces_rwsem);
 	ctrl->dev = dev;
 	ctrl->ops = ops;
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 338f98b45c89..5592f17a1411 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -327,7 +327,6 @@ struct nvme_ctrl {
 	unsigned long quirks;
 	struct nvme_id_power_state psd[32];
 	struct nvme_effects_log *effects;
-	struct xarray cels;
 	struct work_struct scan_work;
 	struct work_struct async_event_work;
 	struct delayed_work ka_work;
@@ -409,6 +408,7 @@ struct nvme_subsystem {
 	struct mutex		lock;
 	struct list_head	ctrls;
 	struct list_head	nsheads;
+	struct xarray		cels;
 	char			subnqn[NVMF_NQN_SIZE];
 	char			serial[20];
 	char			model[40];
-- 
2.54.0


