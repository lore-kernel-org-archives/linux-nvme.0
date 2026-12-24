Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09217606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 09:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C9ImeVMz;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=QJIUwTcw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4VPSc9fo8Y7s2PJr5xBMOuNdv3G//Ynfq9eDlWBXy1g=; b=C9ImeVMzSn0Vw8
	BWnpUn3Dq1Dm2+ofZYgIXO/3RSgmvkyCTVm5ng8sOvxe8Y8TINLlqltaTC+LjDr2gHMf8bFJ/NQiw
	sVy1xETJyaFy2j7S9ptdLrVCxiev+VsYJhgBd0V5+VW1Y5bAyqVkoM1aPRjjK6j3LdpUcR0WCooDL
	Go/5PVVay7VC8F8QfIQC73/+12iRU8YzoVfShwIWQrejcAy4yssWXCM45XspzvI5PE84k70g65Kr8
	w8oouoKQ3k8TUY/0XBOXu8Ow1Kmm+3BzCbWUFC7SpkesnuJUr3VI/sA7sGpc4Oo7PruUV2evjYL8/
	oTgM5hvPXkPLnjW+tVkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfQM-0000000EpNY-2t7V;
	Thu, 24 Dec 2026 09:47:50 +0000
Received: from out30-132.freemail.mail.aliyun.com ([115.124.30.132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfQG-0000000EpKy-0DBJ
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 09:47:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798105659; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=4VPSc9fo8Y7s2PJr5xBMOuNdv3G//Ynfq9eDlWBXy1g=;
	b=QJIUwTcwmuxFlQ8eAArqfdvqn83fvVRtvLhwFp1qtbMer5BnWCdKCwmV8bzk2KtSYx7wqtX9ujfLDVj+HZW6oB40o8Kf2tryIzMeMcno5KwA7YZfspEHFFalxet/Ty4IFh7UUdzFRF/PQv2HIaqNl/5hKyFyKXlHfgTWMPimf+4=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R271e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XIQuMmX_1798105658;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIQuMmX_1798105658 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 17:47:38 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 2/2] nvme: handle sanitize asynchronous events
Date: Thu, 24 Dec 2026 17:47:32 +0800
Message-ID: <20261224094732.2312887-3-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261224094732.2312887-1-kanie@linux.alibaba.com>
References: <20261224094732.2312887-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_014744_608869_1BFEF214 
X-CRM114-Status: GOOD (  15.85  )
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
X-Spam-Status: No, score=-27.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sanitize completion is reported as an I/O Command Specific Status
asynchronous event, with the sanitization target NSID in CQE Dword 1.
The event stays pending until the host reads the Sanitize Status log
page with RAE cleared, so queue a work item from the completion path to
read the log page and report the completion status, unexpected
deallocation, failure or media verification state.

The work is only queued while the controller is live and is cancelled
in nvme_stop_ctrl() before the transport tears down the admin queue.

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/nvme/host/core.c | 95 ++++++++++++++++++++++++++++++++++++++++
 drivers/nvme/host/nvme.h |  3 ++
 2 files changed, 98 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 5296f9a118ce..aeca6c2f2dd5 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4865,6 +4865,84 @@ static void nvme_aen_uevent(struct nvme_ctrl *ctrl)
 	kfree(envp[0]);
 }
 
+static void nvme_get_sanitize_log(struct nvme_ctrl *ctrl, u32 nsid)
+{
+	struct nvme_sanitize_log_page *log;
+	u16 sstat;
+	u8 ssi;
+
+	log = kzalloc_obj(*log);
+	if (!log)
+		return;
+
+	/* Read with RAE cleared to clear the sanitize asynchronous event. */
+	if (nvme_get_log(ctrl, nsid, NVME_LOG_SANITIZE, 0, NVME_CSI_NVM,
+			 log, sizeof(*log), 0)) {
+		dev_warn(ctrl->device, "Get SANITIZE STATUS log error\n");
+		goto out_free_log;
+	}
+
+	sstat = le16_to_cpu(log->sstat);
+	ssi = log->ssi;
+	switch (sstat & NVME_SANITIZE_SSTAT_SOS_MASK) {
+	case NVME_SANITIZE_SSTAT_SOS_SANITIZED:
+		dev_info(ctrl->device,
+			 "Sanitize operation completed successfully (NSID %#x)\n",
+			 nsid);
+		break;
+	case NVME_SANITIZE_SSTAT_SOS_UNEXPECTED_DEALLOC:
+		dev_warn(ctrl->device,
+			 "Sanitize operation completed with unexpected deallocation (NSID %#x)\n",
+			 nsid);
+		break;
+	case NVME_SANITIZE_SSTAT_SOS_FAILED:
+		dev_warn(ctrl->device,
+			 "Sanitize operation failed (NSID %#x, state %#x)\n",
+			 nsid, ssi >> NVME_SANITIZE_SSI_FAILS_SHIFT);
+		break;
+	case NVME_SANITIZE_SSTAT_SOS_SANITIZING:
+		if ((ssi & NVME_SANITIZE_SSI_SANS_MASK) ==
+		    NVME_SANITIZE_SSI_SANS_MEDIA_VERIFICATION)
+			dev_info(ctrl->device,
+				 "Sanitize operation entered media verification state (NSID %#x)\n",
+				 nsid);
+		else
+			dev_info(ctrl->device,
+				 "Sanitize operation in progress (NSID %#x, state %#x)\n",
+				 nsid, ssi & NVME_SANITIZE_SSI_SANS_MASK);
+		break;
+	default:
+		dev_info(ctrl->device,
+			 "Sanitize status %#x, state information %#x (NSID %#x)\n",
+			 sstat, ssi, nsid);
+		break;
+	}
+
+out_free_log:
+	kfree(log);
+}
+
+static void nvme_sanitize_work(struct work_struct *work)
+{
+	struct nvme_ctrl *ctrl =
+		container_of(work, struct nvme_ctrl, sanitize_work);
+	unsigned long flags;
+	u32 nsid;
+	bool live;
+
+	spin_lock_irqsave(&ctrl->lock, flags);
+	if (!test_and_clear_bit(NVME_EVENT_SANITIZE, &ctrl->events)) {
+		spin_unlock_irqrestore(&ctrl->lock, flags);
+		return;
+	}
+	nsid = READ_ONCE(ctrl->sanitize_nsid);
+	live = nvme_ctrl_state(ctrl) == NVME_CTRL_LIVE;
+	spin_unlock_irqrestore(&ctrl->lock, flags);
+
+	if (live)
+		nvme_get_sanitize_log(ctrl, nsid);
+}
+
 static void nvme_async_event_work(struct work_struct *work)
 {
 	struct nvme_ctrl *ctrl =
@@ -5021,6 +5099,7 @@ void nvme_complete_async_event(struct nvme_ctrl *ctrl, __le16 status,
 	u32 aer_type = nvme_aer_type(result);
 	u32 aer_subtype = nvme_aer_subtype(result);
 	bool requeue = true;
+	unsigned long flags;
 
 	if (le16_to_cpu(status) >> 1 != NVME_SC_SUCCESS)
 		return;
@@ -5048,6 +5127,20 @@ void nvme_complete_async_event(struct nvme_ctrl *ctrl, __le16 status,
 			nvme_hwmon_smart_event(ctrl, aer_subtype);
 		break;
 	case NVME_AER_CSS:
+		ctrl->aen_result = result;
+		if (aer_subtype == NVME_AER_CSS_NVM_SANITIZE_COMPLETED ||
+		    aer_subtype == NVME_AER_CSS_NVM_UNEXPECTED_SANITIZE_DEALLOC ||
+		    aer_subtype == NVME_AER_CSS_NVM_SANITIZE_MEDIA_VERIFICATION) {
+			spin_lock_irqsave(&ctrl->lock, flags);
+			if (nvme_ctrl_state(ctrl) == NVME_CTRL_LIVE) {
+				WRITE_ONCE(ctrl->sanitize_nsid,
+					   le64_to_cpu(res->u64) >> 32);
+				set_bit(NVME_EVENT_SANITIZE, &ctrl->events);
+				queue_work(nvme_wq, &ctrl->sanitize_work);
+			}
+			spin_unlock_irqrestore(&ctrl->lock, flags);
+		}
+		break;
 	case NVME_AER_VS:
 		ctrl->aen_result = result;
 		break;
@@ -5194,6 +5287,7 @@ void nvme_stop_ctrl(struct nvme_ctrl *ctrl)
 	nvme_auth_stop(ctrl);
 	nvme_stop_failfast_work(ctrl);
 	flush_work(&ctrl->async_event_work);
+	cancel_work_sync(&ctrl->sanitize_work);
 	cancel_work_sync(&ctrl->fw_act_work);
 	if (ctrl->ops->stop_ctrl)
 		ctrl->ops->stop_ctrl(ctrl);
@@ -5308,6 +5402,7 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
 	INIT_WORK(&ctrl->scan_work, nvme_scan_work);
 	INIT_WORK(&ctrl->async_event_work, nvme_async_event_work);
 	INIT_WORK(&ctrl->fw_act_work, nvme_fw_act_work);
+	INIT_WORK(&ctrl->sanitize_work, nvme_sanitize_work);
 	INIT_WORK(&ctrl->delete_work, nvme_delete_ctrl_work);
 	init_waitqueue_head(&ctrl->state_wq);
 
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 480e1aebd6d7..dd641ec87041 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -351,6 +351,7 @@ enum nvme_ctrl_flags {
 enum nvme_events {
 	NVME_EVENT_NS_CHANGED,
 	NVME_EVENT_SMART_TEMP,
+	NVME_EVENT_SANITIZE,
 };
 
 /*
@@ -446,6 +447,7 @@ struct nvme_ctrl {
 	u16 cctemp;
 	u32 oaes;
 	u32 aen_result;
+	u32 sanitize_nsid;
 	u32 ctratt;
 	unsigned int shutdown_timeout;
 	unsigned int kato;
@@ -460,6 +462,7 @@ struct nvme_ctrl {
 	struct nvme_command ka_cmd;
 	unsigned long ka_last_check_time;
 	struct work_struct fw_act_work;
+	struct work_struct sanitize_work;
 	unsigned long events;
 	atomic_long_t errors;
 	atomic_long_t nr_reset;
-- 
2.43.7


