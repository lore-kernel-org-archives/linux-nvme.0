Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD59606A6A1
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oVnAuhaS;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=E72tgSX+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kyrfoNxYqx7Fi5QwkZ6bBvEY/PpkIpm/qHi2aErC3y4=; b=oVnAuhaSXIiETt
	HI7/5+VuGcjEUP3HiYePzWZvi6OkQT1h+b24RQaDzWc40YVMh/YcGvjKr9xP3svdd00ZWj4pRRauW
	bTGKMgey30ZWkCyOxCTHdD0KkY2mn/KZJGkWicheCEgN0taJNN7H0H55IsNubilrXwnuCLP35zLmp
	5b7qxzlYXPburnkcWPnLXXWoJVpdZqNJnwC3I5qZKGWK3KAvagqd15LKw2vB7Sf0E/QoZsqKT1hoA
	u5U+fNRPYP10R7bx15x8GqsyI1dJZXfgSK8ERDEBa+oZk4hSvn7tA7UNzWRGZU7eg/VTof8CHcQap
	kQ1V3uB/uY/PPi2l6kuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDg-0000000EPXZ-2oYm;
	Thu, 24 Dec 2026 04:14:24 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDb-0000000EPRK-2maC
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:21 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-33fb4680717so1725981eec.1
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085659; x=1798690459; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kyrfoNxYqx7Fi5QwkZ6bBvEY/PpkIpm/qHi2aErC3y4=;
        b=E72tgSX+Nu8Z5UWglSOYiTP8Pkl8pp5SDq0uLI5uLgwpEjqCBo9CoV2Pk4RGYpQISb
         jStAgtwFM91p2e57iEIu5JKKKNnEE5qG07nNXicGNsIGdM/KWV1EBAZGJXzIQNtpQOek
         jMJ+PKbHA0j6uG14MfYeAcDUpB6xCv5lBBvCrYsDB2ItOyNSd4vAvsqodyWn27FZ5xvQ
         puMLw5am2tv7JQiwGuXS2nOUV629U6/negaR7MbeMiBogQeh0+6kYkxEhLllvn3lF8Tx
         aZbqy4Db8tEvueHtUt0w+E1cfhIFMr03wlnUnNS8bzP3XU9C6wM40TqX7yvcraGE4xqH
         aHvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085659; x=1798690459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kyrfoNxYqx7Fi5QwkZ6bBvEY/PpkIpm/qHi2aErC3y4=;
        b=UwXyFcPRjfy2AhYYz2bFObTVOozAl3ur4pGwLwPWph4WfC0pqFD1HqPY4dBaKHggzh
         ippe2OIK2g+MmJa0YC+uBEsze5Luv1Q9NzIm+UPbJxd7DvCH5HHq5Nvz0UJSy9nWhoPL
         CyPudrHogtq8CjaYCQ3VGJn+xz89W4I5q440Z4vPzFgquCDMiHPFSQXp4voLdULbicXC
         IeEbUzqqFnKYzvUYQ++5Oziu31VChE4sVZ0Wlw+KY8p89new966Y3YhaqRVTHoHtCLMH
         Tf+7IJQTgIaPISSnFw101c97ZtEnaFzENUF1aQJ6g4dQxWpMvR3kELGl36jQgVoKiG10
         Pqfw==
X-Forwarded-Encrypted: i=1; AL+hErEmlH8bmaOS+jgmKhCklE4Kes5QlmpPscmr9R13ApUK5TN3l27G+tMhvfBXqM3EzOfba7RhY9dyBXNs@lists.infradead.org
X-Gm-Message-State: AB4q+uHvmoPGrXhzoVWQ8ifB2eKusZiU9GH2JM6MlQnZN4DYNF7PXXG3
	XnGeSNQZ5lInNvVt+z83coBqY1pszPNuLUQT7JIJK64IFNQlQfr2mE+XXPaYIF/b+M8=
X-Gm-Gg: AZFdTZfD2m0teZSUMpTpZyOqFEhWEH6MRHir1ixzb2iH92wLZI7U4szdlygBMOPwmNm
	XZxEJE3IcSVzpKlJMY9FK/nYJ7vU1ydG4qUuYHkR9nWkqBr3pAF8dHRyy7r8FBy59E1y04y+6yN
	Rj0bq/wS1iZeqgrVghpvLv7Ewoolid0UZmZWvWuc6kNWNYryGfLAU4eW2cIkLUDyA7tDYcpWw9S
	DiIZRzKWRhDN4F5YgQ85GDBOklkFBiPiL6csOgIu8TX4/3k1IobIyrfIZho06HAcPbRhqhE/Xec
	Uv7xznjNRpZzJi60PAN2XtK3F4o9IY6iX+4Wxd4oEw4MELEmFrY0hmkekeuvVjoxz/PbBxvxlj9
	Cu58SfrLNopPp8aO3xm21z8lUg84qjq4rOYG6OuLUJ8/My2mrPUteNVET4u3loVV4vbPOYH2ZrU
	p5NKuLB+kRncLXeTQlhQCs2dcL4WidX4VfJw7zkPeNgymJkGdfGQWMalkrRA41nP6wTlY5l5A16
	mAB/MprNOA3KPYRGM91dZ5OxMFPRZpANTUjoez37+a/S02sb1hFam7fBCP79d9XVuTN8szp9cgv
	jj7XliEh+foi0dnjNiIKvGnSoy6Nw8ofXve120lFvuyhZteyaD2rbyLMvSAkVJLYtJQY/9HYPEV
	nVnVmF3Y2njLkPtknD33HdeAN
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr10772422eec.3.1798085658389;
        Wed, 23 Dec 2026 20:14:18 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:17 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH v8 05/17] nvmet: Send an AEN on CCR completion
Date: Wed, 23 Dec 2026 21:12:52 -0700
Message-ID: <20261224041350.4091690-6-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201419_753244_052835F2 
X-CRM114-Status: GOOD (  17.08  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an impacted controller that is the target of pending CCRs is torn
down, send an AEN to each source controller that issued a CCR against
it. The notification points to the CCR log page that the source
controller can read to check which CCR operation completed.

Split nvmet_add_async_event() into a locked helper so the AEN can be
queued while ctrl->lock is already held.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Daniel Wagner <dwagner@suse.de>
Reviewed-by: Randy Jennings <randyj@purestorage.com>
---
 drivers/nvme/target/admin-cmd.c |  1 +
 drivers/nvme/target/core.c      | 27 ++++++++++++++++++++++++---
 drivers/nvme/target/nvmet.h     |  3 ++-
 include/linux/nvme.h            |  3 +++
 4 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index b18a49a962b4..1917e93d1726 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -654,6 +654,7 @@ static void nvmet_execute_get_log_page_ccr(struct nvmet_req *req)
 	/* Cleanup completed CCRs if requested */
 	if (req->cmd->get_log_page.lsp & 0x1)
 		nvmet_ctrl_cleanup_ccrs(ctrl, false);
+	nvmet_clear_aen_bit(req, NVME_AEN_BIT_CCR_COMPLETE);
 	mutex_unlock(&ctrl->lock);
 
 	log->ne = cpu_to_le16(index);
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index dff94e625597..b313009182bb 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -208,11 +208,13 @@ static void nvmet_async_event_work(struct work_struct *work)
 	nvmet_async_events_process(ctrl);
 }
 
-void nvmet_add_async_event(struct nvmet_ctrl *ctrl, u8 event_type,
+static void nvmet_add_async_event_locked(struct nvmet_ctrl *ctrl, u8 event_type,
 		u8 event_info, u8 log_page)
 {
 	struct nvmet_async_event *aen;
 
+	lockdep_assert_held(&ctrl->lock);
+
 	aen = kmalloc_obj(*aen);
 	if (!aen)
 		return;
@@ -221,13 +223,19 @@ void nvmet_add_async_event(struct nvmet_ctrl *ctrl, u8 event_type,
 	aen->event_info = event_info;
 	aen->log_page = log_page;
 
-	mutex_lock(&ctrl->lock);
 	list_add_tail(&aen->entry, &ctrl->async_events);
-	mutex_unlock(&ctrl->lock);
 
 	queue_work(nvmet_aen_wq, &ctrl->async_event_work);
 }
 
+void nvmet_add_async_event(struct nvmet_ctrl *ctrl, u8 event_type,
+		u8 event_info, u8 log_page)
+{
+	mutex_lock(&ctrl->lock);
+	nvmet_add_async_event_locked(ctrl, event_type, event_info, log_page);
+	mutex_unlock(&ctrl->lock);
+}
+
 static void nvmet_add_to_changed_ns_log(struct nvmet_ctrl *ctrl, __le32 nsid)
 {
 	u32 i;
@@ -2034,6 +2042,18 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 }
 EXPORT_SYMBOL_GPL(nvmet_alloc_ctrl);
 
+static void nvmet_ctrl_notify_ccr(struct nvmet_ctrl *ctrl)
+{
+	lockdep_assert_held(&ctrl->lock);
+
+	if (nvmet_aen_bit_disabled(ctrl, NVME_AEN_BIT_CCR_COMPLETE))
+		return;
+
+	nvmet_add_async_event_locked(ctrl, NVME_AER_NOTICE,
+				     NVME_AER_NOTICE_CCR_COMPLETED,
+				     NVME_LOG_CCR);
+}
+
 static void nvmet_ctrl_complete_pending_ccr(struct nvmet_ctrl *ctrl)
 {
 	struct nvmet_subsys *subsys = ctrl->subsys;
@@ -2057,6 +2077,7 @@ static void nvmet_ctrl_complete_pending_ccr(struct nvmet_ctrl *ctrl)
 		list_for_each_entry(ccr, &sctrl->ccr_list, entry) {
 			if (ccr->ctrl == ctrl) {
 				ccr->ctrl = NULL;
+				nvmet_ctrl_notify_ccr(sctrl);
 				break;
 			}
 		}
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 46e88811e0d5..108bf65860c8 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -45,7 +45,8 @@
  * Supported optional AENs:
  */
 #define NVMET_AEN_CFG_OPTIONAL \
-	(NVME_AEN_CFG_NS_ATTR | NVME_AEN_CFG_ANA_CHANGE)
+	(NVME_AEN_CFG_NS_ATTR | NVME_AEN_CFG_ANA_CHANGE | \
+	 NVME_AEN_CFG_CCR_COMPLETE)
 #define NVMET_DISC_AEN_CFG_OPTIONAL \
 	(NVME_AEN_CFG_DISC_CHANGE)
 
diff --git a/include/linux/nvme.h b/include/linux/nvme.h
index 898d7464e853..d1736668c5f4 100644
--- a/include/linux/nvme.h
+++ b/include/linux/nvme.h
@@ -873,12 +873,14 @@ enum {
 	NVME_AER_NOTICE_FW_ACT_STARTING = 0x01,
 	NVME_AER_NOTICE_ANA		= 0x03,
 	NVME_AER_NOTICE_DISC_CHANGED	= 0xf0,
+	NVME_AER_NOTICE_CCR_COMPLETED	= 0xf4,
 };
 
 enum {
 	NVME_AEN_BIT_NS_ATTR		= 8,
 	NVME_AEN_BIT_FW_ACT		= 9,
 	NVME_AEN_BIT_ANA_CHANGE		= 11,
+	NVME_AEN_BIT_CCR_COMPLETE	= 20,
 	NVME_AEN_BIT_DISC_CHANGE	= 31,
 };
 
@@ -886,6 +888,7 @@ enum {
 	NVME_AEN_CFG_NS_ATTR		= 1 << NVME_AEN_BIT_NS_ATTR,
 	NVME_AEN_CFG_FW_ACT		= 1 << NVME_AEN_BIT_FW_ACT,
 	NVME_AEN_CFG_ANA_CHANGE		= 1 << NVME_AEN_BIT_ANA_CHANGE,
+	NVME_AEN_CFG_CCR_COMPLETE	= 1 << NVME_AEN_BIT_CCR_COMPLETE,
 	NVME_AEN_CFG_DISC_CHANGE	= 1 << NVME_AEN_BIT_DISC_CHANGE,
 };
 
-- 
2.56.1


