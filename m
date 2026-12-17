Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E918606A68B
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 08:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eq19NV8F;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0x2m5fe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U/cWsZ4ip66YVsYN7vjmOYh1NFLu0mCA4A+40D0la+0=; b=Eq19NV8FXgYFbN
	zn7tzt14YtjIxcewfCeyrN15qlMbx7oSjPVV4AGyxuW/HIePrZ6OfULgl9DK4vaEUthvCP+rOfPNJ
	/VjS9+eyatbmUVmcLiWTodqAmjva/aMEDKXIHrzAVlkeek6trRA4WgTIMjYXDyRD7vEmV2s9VtGcV
	axgmX70Mt467DBlMiwlw6UZc+sTYMEfuJ/VbgGUxsGRczwA6JpmEpw+UX4oR7/xjkxJ9SXwbN5yOM
	wslaYVgBWxsOWZ3fXK0xKsjj4EOt6UrIzbAXPxNzhQOBC6aifaE6scTAeKLmKnRJsAVRiXRYNBtIP
	VC/rDVv/1SX6h7T/pyaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe707-0000000G5BH-1vIu;
	Thu, 17 Dec 2026 08:38:11 +0000
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe703-0000000G5AK-0TTX
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 08:38:10 +0000
Received: by mail-lf1-x12f.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso426078e87.3
        for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 00:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496685; x=1798101485; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U/cWsZ4ip66YVsYN7vjmOYh1NFLu0mCA4A+40D0la+0=;
        b=S0x2m5fe8SDv27GGf+hyUDmRGdfWm4P2RP0Y2qYo2kVMnNbCufbT3lcAYHKcFECs5w
         fLTJ+GCqn2g8aOMLSgareoXxDx9bnPVlN9WloprhNu3UK13+UVzEx7RLZ5xWM0531FPU
         bnazB1uhOwXc8y/7GGJXx+I4TMcvRQTKko3fmnQC12HAdLc+tzw5/WILkZhNqV6laHWH
         sgSzwjLjl6ajY32M3Piznl2K6P9r2PCGbahij6Pnb/NOqQSu2V391n0swgddosAdTQm4
         pejtOxXfG/+rf1+DRSI+Cx1yi8QjdZl4GpEO8FdXnIrvzCrqtdAWd8DKx8vQ0MhSY2K2
         e04g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496685; x=1798101485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U/cWsZ4ip66YVsYN7vjmOYh1NFLu0mCA4A+40D0la+0=;
        b=fjDd16y4XoOTqAkCoH2VP1KPJMvNaK1t31scY+vK3Om2wnp4bgdvPW8Yq3QymGMKIi
         w9qM5zDzYcuBm8wzo9hfVpSORhKuTCaSOyvIzb1tF/KshiADmR6bvDgj30qvMPQIGlUk
         zbIpHfnSozOdQTtmul7k29Vqdxby9o41UOmpShvspUutLdxczfZHqMwjamHg7AZqOKoM
         tPMAq7Y5Q93A/DQyLovGBanMtTQqhFS+zeJrOeA7s6b5fO6ucpdbXldDJL2bkre9wXOF
         atcVUDGHeR4Q5UmU/Z5AXBsC6RSDu4ZTo1wJmjB80g3r/Sc5U0m2SZo3mGypVk+Bg5JE
         4GMg==
X-Forwarded-Encrypted: i=1; AL+hErFE2GPsWZkjWTFCj4kphRTucnZGc4fnvbwSmJxfMLzUs/ipnil48BKaC/LlGCUREp+nz1KLVPM0q6+O@lists.infradead.org
X-Gm-Message-State: AB4q+uHpw+/sC7gwJp0FiK+4duO3Fbucatoj/7N5PCdxS2gzMVmFihnG
	yMvO5aCLU5w9uocgE1FPfg5eOH1NgNED6I0/1CSxRmVxv/ITMgogq3J0
X-Gm-Gg: AZFdTZdhn5cS6say0EP2Zx8v2pKkr10qIFKvEIjXCUBXip41GZZHtmDPF60KRNOYNEU
	uprmwGEX2EUq/S63mSgD/GIWGzhg4Y34ZbLu39osEYd7IWoRqh4eY5WK90fRb3co61vg0Yu0t/X
	wMaWUIcNGt3mItDp9bdH8ozF8GOKnO8h+rPvIHDCQWxuiLEk3PpD6OtYLXeqOu8ZWE9UY4Xsmm5
	SCKJyRYHcchKS4y512RFCH0Xkbzf0NiqdyZsz4qwdORJgKKndHxnYj0Fv768TXsND0go7zU2bho
	u4I24jPIZv5Kwow7vgbh2bl3kSqMZxUQ5+LA7oFM59gSS9Xx15W20qWRZscRFygqiHFJs2jpnge
	b0Dy0ogYWCTjMBKg5M2H9hBpDvGJ5DdgJ/D43BXRzmRPwnPZVJa4fWb14aC/U621CwBBSfZ+rna
	6q5t/IB50yvqeuTUYBMd9jzluW+kbZ2ikJiv+AMp4GMXI7oMzJxkjpA79fqPdJcgs45iy5uzp5C
	mkXcRNn4kPbXYlWxt9phRmc2NodaUnUWEPYo9uq7tLWRpZzMQZt1J184LjY9kFibCiDF5T6xWP1
	YR5oJ4DbrtUbntbyqgARBhXVDZ5adfLE6k5xQhqhf23KwpIokf0Vjuguz+Sbioj1Tospi+pM5ll
	qBcMVbGw5gBMW
X-Received: by 2002:a05:6512:3c9c:b0:5c1:6065:40d with SMTP id 2adb3069b0e04-5c55af09834mr276323e87.38.1797496684264;
        Thu, 17 Dec 2026 00:38:04 -0800 (PST)
Received: from sc-mac-012.corp.sbercloud.ru ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5404001e0sm1645387e87.36.2026.12.17.00.38.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 00:38:03 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: Yao Sang <sangyao@kylinos.cn>,
	linux-nvme@lists.infradead.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH v2 6.1] nvme: fix command effects log lifetime for multipath heads
Date: Thu, 17 Dec 2026 11:38:00 +0300
Message-ID: <20261217083801.23066-1-d.kandybka@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210180830.55685-1-d.kandybka@gmail.com>
References: <20261210180830.55685-1-d.kandybka@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_003807_200126_60746929 
X-CRM114-Status: GOOD (  20.61  )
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
[Dmitry: dropped __guarded_by() usage (not available in this branch).
Removed changes to nvme_init_effects(), nvme_init_effects_log() and
nvme_check_ctrl_fabric_info() - these are not present in this version.
v2: moved fetch the effects log after nvme_init_subsystem()
and keeps subsys->lock.]
Suggested-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Dmitry Kandybka <d.kandybka@gmail.com>
---
Changes in v2:
- Moved nvme_get_effects_log() call after nvme_init_subsystem() in
  nvme_init_identify(). (suggested by Sasha Levin)
- Added subsys->lock protection around nvme_get_effects_log() to avoid
  avoid the leak. (suggested by Sasha Levin)
- Deleted (CVE-2026-98814) label in subject.
- Added linux-nvme@lists.infradead.org list to CC.

v1: https://lore.kernel.org/all/20261210180830.55685-1-d.kandybka@gmail.com

 drivers/nvme/host/core.c | 43 ++++++++++++++++++----------------------
 drivers/nvme/host/nvme.h |  2 +-
 2 files changed, 20 insertions(+), 25 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f35165aa0bb7..9815a1ebeb45 100644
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
@@ -3222,12 +3230,6 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
 		return -EIO;
 	}
 
-	if (id->lpa & NVME_CTRL_LPA_CMD_EFFECTS_LOG) {
-		ret = nvme_get_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
-		if (ret < 0)
-			goto out_free;
-	}
-
 	if (!(ctrl->ops->flags & NVME_F_FABRICS))
 		ctrl->cntlid = le16_to_cpu(id->cntlid);
 
@@ -3251,6 +3253,15 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
 		if (ret)
 			goto out_free;
 	}
+	
+	if (id->lpa & NVME_CTRL_LPA_CMD_EFFECTS_LOG) {
+		mutex_lock(&ctrl->subsys->lock);
+		ret = nvme_get_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
+		mutex_unlock(&ctrl->subsys->lock);
+		if (ret < 0)
+			goto out_free;
+	}
+
 	memcpy(ctrl->subsys->firmware_rev, id->fr,
 	       sizeof(ctrl->subsys->firmware_rev));
 
@@ -5193,19 +5204,6 @@ void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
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
@@ -5218,8 +5216,6 @@ static void nvme_free_ctrl(struct device *dev)
 		blk_put_queue(ctrl->fabrics_q);
 	if (!subsys || ctrl->instance != subsys->instance)
 		ida_free(&nvme_instance_ida, ctrl->instance);
-
-	nvme_free_cels(ctrl);
 	nvme_mpath_uninit(ctrl);
 	nvme_auth_stop(ctrl);
 	nvme_auth_free(ctrl);
@@ -5253,7 +5249,6 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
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


