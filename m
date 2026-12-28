Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDF8606A682
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 07:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yY880OjS;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ITDZKikC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4dEuQheGjWJGWRkZMVQlBY7lcbh5+3VAYTSb/y3U8PQ=; b=yY880OjSj2HmiB
	nCYO2fQSUTYCZHqCyn8pQpDCx2kQ2e8IefJKxbcXwpX1Im+cxRmm+YPRZa46Nfr2riDeQJrt5dZDb
	SZtm0ojHYSZyt6d+CuQnUepBLXL8QuA/Vxhah4Oy2gcVnzaR3hhkuW4WWyZRqGs23Fn/51QCuElRQ
	nXBtTzSQ0ica0RvA2KnlQVZ72fdkt9JxNc9XeLJL955ZKeLoSogFbS29cK1z0ylvMvzCNwBgfAb4z
	JABD26BjNnEQfoMPQxqMjbNhRthER2sJkj7aGwLjK53nkFESiM8pzyWEsOSykr7feOpj+b9xYzkbv
	pDgrLja2e5RFthjorQpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Q6-00000001mly-2rhj;
	Mon, 28 Dec 2026 07:45:26 +0000
Received: from out30-119.freemail.mail.aliyun.com ([115.124.30.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Py-00000001mjd-3tBr
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 07:45:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798443914; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=4dEuQheGjWJGWRkZMVQlBY7lcbh5+3VAYTSb/y3U8PQ=;
	b=ITDZKikCM4OEGWRjxQo7kOU/ItsDZHLHZID1vMvNbz0xbCM5VyitZe4GuvT+d23hv2EE2d8fl1WfWCpf/uL3vh6Xm84wmz2J34J0WQeOBFE4KM78mqTheFlryIyIVEJvl7iRAVb5oRHkvDXOVIfoCkRPvHjHKO3QPzusMhIBXgs=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R481e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XIr3nHW_1798443913;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIr3nHW_1798443913 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 15:45:14 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v2 2/2] nvme: include CQE Dword 1 in the NVME_AEN uevent
Date: Mon, 28 Dec 2026 15:45:07 +0800
Message-ID: <20261228074507.3793807-3-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261228074507.3793807-1-kanie@linux.alibaba.com>
References: <20261228074507.3793807-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_234519_665433_FB1B72AA 
X-CRM114-Status: GOOD (  14.48  )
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
X-Spam-Status: No, score=-27.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NVME_AEN uevent only carries CQE Dword 0, which drops the Event
Specific Parameter in Dword 1.  For I/O Command Specific Status events
the parameter contains the sanitization target NSID, so userspace
cannot tell which namespace's Sanitize Status log page to read to clear
the event.

Add the value as the NVME_AEN_DW1 environment variable.  Dword 1 is
only filled in for events that define it: I/O Command Specific Status
sanitize events and vendor specific events.  Other events report 0.
The Dword 0 and Dword 1 pair is synchronized with ctrl->lock.

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/nvme/host/core.c | 48 +++++++++++++++++++++++++++++++---------
 drivers/nvme/host/nvme.h |  1 +
 2 files changed, 38 insertions(+), 11 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 5296f9a118ce..696c1d1c7b3e 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4851,18 +4851,26 @@ static void nvme_change_uevent(struct nvme_ctrl *ctrl, char *envdata)
 
 static void nvme_aen_uevent(struct nvme_ctrl *ctrl)
 {
-	char *envp[2] = { NULL, NULL };
-	u32 aen_result = ctrl->aen_result;
+	char aen[32];
+	char aen_dw1[32];
+	char *envp[3] = { aen, aen_dw1, NULL };
+	unsigned long flags;
+	u32 result;
+	u32 dw1;
 
+	spin_lock_irqsave(&ctrl->lock, flags);
+	result = ctrl->aen_result;
+	dw1 = ctrl->aen_dw1;
 	ctrl->aen_result = 0;
-	if (!aen_result)
-		return;
+	ctrl->aen_dw1 = 0;
+	spin_unlock_irqrestore(&ctrl->lock, flags);
 
-	envp[0] = kasprintf(GFP_KERNEL, "NVME_AEN=%#08x", aen_result);
-	if (!envp[0])
+	if (!result)
 		return;
+
+	snprintf(aen, sizeof(aen), "NVME_AEN=%#08x", result);
+	snprintf(aen_dw1, sizeof(aen_dw1), "NVME_AEN_DW1=%#010x", dw1);
 	kobject_uevent_env(&ctrl->device->kobj, KOBJ_CHANGE, envp);
-	kfree(envp[0]);
 }
 
 static void nvme_async_event_work(struct work_struct *work)
@@ -4970,6 +4978,16 @@ static u32 nvme_aer_subtype(u32 result)
 	return (result & 0xff00) >> 8;
 }
 
+static void nvme_set_aen_result(struct nvme_ctrl *ctrl, u32 result, u32 dw1)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&ctrl->lock, flags);
+	ctrl->aen_result = result;
+	ctrl->aen_dw1 = dw1;
+	spin_unlock_irqrestore(&ctrl->lock, flags);
+}
+
 static bool nvme_handle_aen_notice(struct nvme_ctrl *ctrl, u32 result)
 {
 	u32 aer_notice_type = nvme_aer_subtype(result);
@@ -4999,7 +5017,7 @@ static bool nvme_handle_aen_notice(struct nvme_ctrl *ctrl, u32 result)
 		break;
 #endif
 	case NVME_AER_NOTICE_DISC_CHANGED:
-		ctrl->aen_result = result;
+		nvme_set_aen_result(ctrl, result, 0);
 		break;
 	default:
 		dev_warn(ctrl->device, "async event result %08x\n", result);
@@ -5018,6 +5036,7 @@ void nvme_complete_async_event(struct nvme_ctrl *ctrl, __le16 status,
 		volatile union nvme_result *res)
 {
 	u32 result = le32_to_cpu(res->u32);
+	u32 dw1 = le64_to_cpu(res->u64) >> 32;
 	u32 aer_type = nvme_aer_type(result);
 	u32 aer_subtype = nvme_aer_subtype(result);
 	bool requeue = true;
@@ -5039,17 +5058,24 @@ void nvme_complete_async_event(struct nvme_ctrl *ctrl, __le16 status,
 			nvme_handle_aer_persistent_error(ctrl);
 			return;
 		}
-		ctrl->aen_result = result;
+		nvme_set_aen_result(ctrl, result, 0);
 		break;
 	case NVME_AER_SMART:
-		ctrl->aen_result = result;
+		nvme_set_aen_result(ctrl, result, 0);
 		if (nvme_hwmon_present(ctrl) &&
 		    nvme_ctrl_state(ctrl) == NVME_CTRL_LIVE)
 			nvme_hwmon_smart_event(ctrl, aer_subtype);
 		break;
 	case NVME_AER_CSS:
+		if (aer_subtype == NVME_AER_CSS_NVM_SANITIZE_COMPLETED ||
+		    aer_subtype == NVME_AER_CSS_NVM_UNEXPECTED_SANITIZE_DEALLOC ||
+		    aer_subtype == NVME_AER_CSS_NVM_SANITIZE_MEDIA_VERIFICATION)
+			nvme_set_aen_result(ctrl, result, dw1);
+		else
+			nvme_set_aen_result(ctrl, result, 0);
+		break;
 	case NVME_AER_VS:
-		ctrl->aen_result = result;
+		nvme_set_aen_result(ctrl, result, dw1);
 		break;
 	default:
 		break;
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 480e1aebd6d7..42eb6d6624a4 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -446,6 +446,7 @@ struct nvme_ctrl {
 	u16 cctemp;
 	u32 oaes;
 	u32 aen_result;
+	u32 aen_dw1;
 	u32 ctratt;
 	unsigned int shutdown_timeout;
 	unsigned int kato;
-- 
2.43.7


