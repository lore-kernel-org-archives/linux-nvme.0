Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC060606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 11:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IzcHF7gG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQYItxqB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=02lsGl1WQGxpGv2KsjylM6rrUPEdHOnYersStYoriAs=; b=IzcHF7gGtVBRrD
	ebMJ/a5zgszk3uuTuf484izrFD7vIZqp1IfZGNp2bk+2L6RAffUpsYwdc64mvNIRHNr5hkyr2c2UE
	1lpzmk/79N4/G2jvr1qBcLdbjp44Qlgs8sFVMqxX1hbSkR82LbhKWas+uWCGp4jYiScg4MYFSJ+rb
	VtHCeluIhiJTfUfL5K5h48M/Th8MleSSKTKlsq6mCOFiLBlBMVPho6ze6A4TD2Mg4mvU7e3mjJAni
	/D/Fm1kfuWczdCS7N110ciwszP8DkD/aHH0fQLRUsYT2QsFWajlCyGfbOAKFXZj8SN1KtBE4CJDD6
	z59KIo6QHJ8P0lr9NbVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9ok-0000000GbNs-45x5;
	Thu, 17 Dec 2026 11:38:38 +0000
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9od-0000000GbKO-0E3D
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 11:38:37 +0000
Received: by mail-lj1-x22a.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso6511541fa.2
        for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 03:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507509; x=1798112309; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02lsGl1WQGxpGv2KsjylM6rrUPEdHOnYersStYoriAs=;
        b=yQYItxqBx9E8zeyCpNUUZVVsXnpYP9Capxc8Dcyp5r6cVFcEJrceMpQldMPz3RBS/N
         KrVWOFEOp3YhOBcwMzeoJbQMAiMaI3jmgDd/zys7khKjsaiQyKb62lYeQZHaSCe8iosg
         BBqxLpLFIxhEKIbz6FY8Zwnx4VJ5AsGHdB//AQrxjIYIrceNAgBP70sA67yt9ANT/AW6
         9K0mm9aQ1mi/qk5JtRoDpgUXhjM/m+9fdyj7PnwD/XvzZ1H9B2NIoVfh0aOiOCCDxIbW
         gRQ2lEJQMGytqJawMfxrJdbkeo04euxcwNJEH75oU+7G/cXgN3fYnqdOGaBqxlK1AOfQ
         warQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507509; x=1798112309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=02lsGl1WQGxpGv2KsjylM6rrUPEdHOnYersStYoriAs=;
        b=QD0Y+ZPVW8ksNv5qrfpBZbKAltbMZc2DIn7M0VwSaPwdxKE0rz7Lz5O3LiLrDzg2IE
         uoZjAhIBf0/yLsP0rtluYTP8YK4gyvZVNPoqaa/A14xMEUWu8sdT50jhYl3lyW9nlJfs
         Q9vI0GFE+vCdJDiwLYY6T+S5JJJ4vmOKlHxg5VspAEBRLGQLeK2GKlrzUz8Jty73GsJz
         /hNYMjO5vRs1bR1YVchBzf9ryubzmf9R4Z1X1ILuw2d0ICa9RM9HOVXYt65bA5tDJzHM
         E5xqpt7uaxiY7NjVI5juw89JuV+KpH9NI5z63abO0PWM7Nh8MgcioB5oZXcRkQ/eLgYy
         GXRg==
X-Forwarded-Encrypted: i=1; AL+hErGBMf02JPeQk0lYgyzAMaDm67daiZTmEQE5/Csp2h+FN8JC3n7Mvw/PQ3X4z9qPww2vQF4mVqi+bMoD@lists.infradead.org
X-Gm-Message-State: AB4q+uGFKe5L2A/aCVkzIzTLRJam+PlGhwXfkVS7xZnZhHqtP78pw1QA
	EnJRS67whYE6zyapX4QPxsPVrG3pVRK8mMaR5Of5EsrzDbcET4f1yQO0
X-Gm-Gg: AZFdTZelRfE0n4lp0eCG+Yz/Xw2AmRUBpugKnYLuLOFXGQRn/I2MPLpiTImEwgPXELU
	VtbHieNogOoCi2IMpo9PyLihAy4cRoiJE5f5ych/3TxGNb14oscuMvHiz4rRkUq1eF8Ns8JmgnN
	VKKCKDbBhSM+8QkHjSoXzLhm5T+0DSeIxLGZ6p8Mo8XAYVi4mkLuNmOkphflvx6Fq6X0lNtHxQR
	2YdQjm+dTFsMaMeeSP2alvvEbtbESIfs2pzR7IUe1UO+UIQ2mdlGJdKElzXWvWviyicqoaafpV3
	FV7lz3jKiEled+xz6UfR414jSPTRRxS2ohG+LoxYUNVC63byIW+8rlSBvPgcGPEDWTzTKhZoPN7
	hI1WRgtomm+n+CSnNnHpIG3o/vMHTyau10HFAh6mYWurkL60jNQxzJe0RDjwozVq3gwzrYIK7GS
	UF/C/2yNTONkvMPKvfAq+O5HW30lRAeO9P+r4BHidVYZzv2K83+02EsyVHPlmTaMzMMzY63J8rq
	MC24XHESDeFAfawoYrWjO4rnqR6z/biQpFPHfRSpCreQ9ufAqI47PY6oe5smyB4qMcFzdDbED4O
	Knl5FHxfbmgBSvX2XK5d6KVcFKXsZrNdrIYDB2PvgKXmIt9e+TQHKSpEBDKVn1jNG5KJhTeLSCB
	T8HigMguC3nat3PTfEDlpcSDKhXjww0wnOQ==
X-Received: by 2002:a05:651c:996:b0:3ac:e902:f22d with SMTP id 38308e7fff4ca-3bba67a78ecmr3782241fa.27.1797507508560;
        Thu, 17 Dec 2026 03:38:28 -0800 (PST)
Received: from sc-mac-012.corp.sbercloud.ru ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddb700csm12279301fa.11.2026.12.17.03.38.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 03:38:28 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: Yao Sang <sangyao@kylinos.cn>,
	linux-nvme@lists.infradead.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH v3 6.1] nvme: fix command effects log lifetime for multipath heads
Date: Thu, 17 Dec 2026 14:38:24 +0300
Message-ID: <20261217113825.48362-1-d.kandybka@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210180830.55685-1-d.kandybka@gmail.com>
References: <20261210180830.55685-1-d.kandybka@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_033831_185438_300E8DF3 
X-CRM114-Status: GOOD (  21.47  )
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
and keeps subsys->lock;
v3: moved fetch the effects log under !ctrl->identified condition.]
Suggested-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Dmitry Kandybka <d.kandybka@gmail.com>
---
Changes in v3:
- Moved the call to nvme_get_effects_log() into the first 
  nvme_init_identify() call, as effects log configuration remains 
  unchanged while the controller is connected.
  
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
index f35165aa0bb7..c1e0b74e47b0 100644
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
 
@@ -3250,7 +3252,16 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
 		ret = nvme_init_subsystem(ctrl, id);
 		if (ret)
 			goto out_free;
+		
+		if (id->lpa & NVME_CTRL_LPA_CMD_EFFECTS_LOG) {
+			mutex_lock(&ctrl->subsys->lock);
+			ret = nvme_get_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
+			mutex_unlock(&ctrl->subsys->lock);
+			if (ret < 0)
+				goto out_free;
+		}
 	}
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


