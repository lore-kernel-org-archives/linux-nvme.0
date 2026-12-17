Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28429606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 23:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NY3mxiMU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8Nlt0sM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0EMR+ZQhvOCwShdT8fPGWhSbrz05e0qKv1HMhozNZgo=; b=NY3mxiMUsQTlST
	0FNMUvM8CkEHYYk9HfNc254M6bJ9s2aEnrS1DO+PGECroDPSrNFKXNBhuOdZ5Nt06GlWjGdhLMZ8o
	SSn48hKskApOzsqzXaUeFIJvMSEHkUEAf4SYLyAZES7b5N7KcDUswxLsJxC7fgWM471k9KwJx3DQN
	RYpFx2vHF6+jPZ00kTw/4t4o0PN5wmsEy3QsYYUlSAQzw7CLiu7iXXZOJjCaiMGh+0JfG/ZgidyEw
	ldO9KlExC7AkXR3a+SJLwxJ8PrFYMu0xcAAtHZqzlj/nskySUHcb5jT40i5yV2j6s9EMvFdrigV90
	HinN/Q5E/DLNf11dfjcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKWl-00000000h8c-3tWe;
	Thu, 17 Dec 2026 23:04:47 +0000
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKWi-00000000h7O-26Re
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 23:04:47 +0000
Received: by mail-lj1-x230.google.com with SMTP id 38308e7fff4ca-3b03b687d6fso13009851fa.1
        for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 15:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797548682; x=1798153482; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0EMR+ZQhvOCwShdT8fPGWhSbrz05e0qKv1HMhozNZgo=;
        b=w8Nlt0sMHIv/iRCE9I6TTAOYdW0r0Hy3WSgB3uaEzJmqQOneNe60YkSVxKqHuWLLz5
         BnLhTm7MP7y9tCZZYuHu7QkneNWPTUX5POKv47ti6a4TCS6Igh8P/blmTaAhZJVHN64d
         sRzhLWJszF+0kppRnipTDxqHIWzgICKQbkSu7Ho6mRZB2fEA8UG8tSTySP/zF7ERKfQC
         /iqkaTjIlgL7nWslnGs9k5H98YL4hUYFWhQVf6MgK0v176COdjKPQDSZ3LGE/QBmDQBo
         1wqeVD1yS9vb2It2XLJgBlJwmKZTSyT8RDaueFbiM19JVpP35vA0YCFV0dajm6toVKQQ
         Hpkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548682; x=1798153482;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0EMR+ZQhvOCwShdT8fPGWhSbrz05e0qKv1HMhozNZgo=;
        b=IeJrBs96q3ufXpkOkALPhojuu6TcV3FbUY5fMxTki6DQxKocs5a6Hw8MyInRolsnHX
         Zkz29XciwVgYYK3ja5LeMJRZXJpbDax4e1giyXZXJ0E8subFr1vbY/iDTLMu5iAJKrkg
         PmtfI4KKkAbkmmG46hvulwVibzXivD4I5kgrS3B2yuhno4Fk4wROEgA/IcpZNd5hO5rs
         YakM4bl9K6Kg8dxBNq2JER1Uaf+HqbCjGdvnHT9Ns3HqVbs87fMIOJq3kWoPIBGp7JcT
         VEXGvkQThilo47UJBkLO3HQbdVIjygT5ECXfJcbyRSLjH2CEPKlZU4ZkvfHjJrsXa6Cc
         TILg==
X-Gm-Message-State: AB4q+uEVrtvzg7HljzCCeExCTO7sjhebpCoMZCin8bzboBY3L36U2/XT
	DMCUpoEpTzrrPDTabvKjuFyfKAcUe+N7b5XJ7rYQzfDYJ+bm9Wl+/1dc
X-Gm-Gg: AZFdTZeZzuFqNq28Aj57M7T+Q/3hur2AJAUz6rDfrap+RknBevo/n6RSZwJ1W/g/Ksb
	WPWP1/1nZlI8q3vBm8ehwne3rH+KctIIF+YTJU27O5I0g4DjeKCpamJRXYUOrICXCgiBudtQxdK
	S1FAGCcYDIZeGRAKRH/0aONLomCy+XMQIP9/5nsZJ9/cGBB9EjdWON+orxxGMBUEu574GyCaABq
	LDd/drEroOur/rQOhvW5n9I4TCXvSwm32CmKvKV5BN2tod+/YbPmss93aS2uJBHswj2E9IQDJ5O
	orLV6WvVu2v/PglnKPgNGT2aTkyvbpK4Z8bQf7RsTJEGD/ClEAyB82jaKJUGS/AH4iGMJafDbKK
	k3VnmNA7653Z59JdrXGjBdGk4lNUSGetKPQRcBzx6PMT1CGJlTEXGJjG/R9TfmJe1grbdXI+aqJ
	Pa3gcXINBl7rO+QHEWpyuq3NVHm96dE8wpA1JRsAIhyMill/YYJv9P/RSo8H2Lgb13FfJnwKPMg
	GLKdE7n6/jn5yBABj1aEvKiJ7ORuSR7EaoQwGe5QLjgr8dQHfxPhY+vAlJS7uQRgjw1omF74tqe
	Z515v1PxBhu8+aYslR5r2rt3BpL4vcZdajDf+ldxuj7QOqoJR0w2BbqsjiC4iH1f
X-Received: by 2002:a05:6512:65dc:20b0:5c1:44ea:cfa8 with SMTP id 2adb3069b0e04-5c55af0a82dmr721542e87.47.1797548682010;
        Thu, 17 Dec 2026 15:04:42 -0800 (PST)
Received: from sc-mac-012 ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54d8b541dsm1308145e87.71.2026.12.17.15.04.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 15:04:40 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: linux-nvme@lists.infradead.org,
	lvc-patches@linuxtesting.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH v4 6.1] nvme: fix command effects log lifetime for multipath heads
Date: Fri, 18 Dec 2026 02:04:36 +0300
Message-ID: <20261217230438.70398-1-d.kandybka@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210180830.55685-1-d.kandybka@gmail.com>
References: <20261210180830.55685-1-d.kandybka@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_150444_589233_463C9F34 
X-CRM114-Status: GOOD (  24.72  )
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
[Dmitry:
 - Dropped __guarded_by() usage (not available in this branch).
 - Removed changes to nvme_check_ctrl_fabric_info() - is not present
   in this version.
 - Removed the call to nvme_init_known_nvm_effects() from
   within nvme_init_effects() - is not present
   in this version.]
Suggested-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Dmitry Kandybka <d.kandybka@gmail.com>
---
Changes in v4:
- Added nvme_init_effects() and nvme_init_effects_log() functions.
  Initializes `ctrl->effects` with zero values ​​stored in `subsys->cels` 
  when the `nvme_get_effects_log()` call fails during the initial 
  invocation of `nvme_init_identify()`.
- Removed nvme_init_known_nvm_effects() call from nvme_init_effects() 
  function, as this function does not exist in the 6.1 release.
- Added lvc-patches@linuxtesting.org list to CC.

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

v3: https://lore.kernel.org/all/20261217113825.48362-1-d.kandybka@gmail.com
v2: https://lore.kernel.org/all/20261217083801.23066-1-d.kandybka@gmail.com
v1: https://lore.kernel.org/all/20261210180830.55685-1-d.kandybka@gmail.com

 drivers/nvme/host/core.c | 84 ++++++++++++++++++++++++++++------------
 drivers/nvme/host/nvme.h |  2 +-
 2 files changed, 61 insertions(+), 25 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f35165aa0bb7..aa192f1050d3 100644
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
@@ -3209,6 +3217,51 @@ static int nvme_init_non_mdts_limits(struct nvme_ctrl *ctrl)
 	return ret;
 }
 
+static int nvme_init_effects_log(struct nvme_ctrl *ctrl,
+		u8 csi, struct nvme_effects_log **log)
+{
+	struct nvme_effects_log *effects, *old;
+
+	effects = kzalloc(sizeof(*effects), GFP_KERNEL);
+	if (!effects)
+		return -ENOMEM;
+
+	old = xa_store(&ctrl->subsys->cels, csi, effects, GFP_KERNEL);
+	if (xa_is_err(old)) {
+		kfree(effects);
+		return xa_err(old);
+	}
+
+	*log = effects;
+	return 0;
+}
+
+static int nvme_init_effects(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
+{
+	int ret = 0;
+
+	mutex_lock(&ctrl->subsys->lock);
+	ctrl->effects = xa_load(&ctrl->subsys->cels, NVME_CSI_NVM);
+	if (ctrl->effects)
+		goto out_unlock;
+
+	if (id->lpa & NVME_CTRL_LPA_CMD_EFFECTS_LOG) {
+		ret = nvme_get_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
+		if (ret < 0)
+			goto out_unlock;
+	}
+
+	if (!ctrl->effects) {
+		ret = nvme_init_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
+		if (ret < 0)
+			goto out_unlock;
+	}
+
+out_unlock:
+	mutex_unlock(&ctrl->subsys->lock);
+	return ret;
+}
+
 static int nvme_init_identify(struct nvme_ctrl *ctrl)
 {
 	struct nvme_id_ctrl *id;
@@ -3222,12 +3275,6 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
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
 
@@ -3250,7 +3297,12 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
 		ret = nvme_init_subsystem(ctrl, id);
 		if (ret)
 			goto out_free;
+		
+		ret = nvme_init_effects(ctrl, id);
+		if (ret < 0)
+			goto out_free;
 	}
+
 	memcpy(ctrl->subsys->firmware_rev, id->fr,
 	       sizeof(ctrl->subsys->firmware_rev));
 
@@ -5193,19 +5245,6 @@ void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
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
@@ -5218,8 +5257,6 @@ static void nvme_free_ctrl(struct device *dev)
 		blk_put_queue(ctrl->fabrics_q);
 	if (!subsys || ctrl->instance != subsys->instance)
 		ida_free(&nvme_instance_ida, ctrl->instance);
-
-	nvme_free_cels(ctrl);
 	nvme_mpath_uninit(ctrl);
 	nvme_auth_stop(ctrl);
 	nvme_auth_free(ctrl);
@@ -5253,7 +5290,6 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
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


