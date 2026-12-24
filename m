Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA915606A6B0
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mcDo7BPi;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Pd/srZxx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=enawzDcPLzxL7AS4/pSy+A+KayM0fUYDc1i2qS9VfJw=; b=mcDo7BPiVekA49
	dNTNR/PsQirpBj1vFkH32VyQZ1Rte5vkOYeX+Y7ETSFFAIJIiHNmmE0KEJQP8fD68/HLwNBGUMba4
	QMd9aMGPnP+FNaiaVnRzLDUt8cQrw98nTOiG+ymmLIVbogyL+JeXymfsAOv/WdP83NHQF0irRVa36
	x4HFmVypbtpiePNGsILFR5mC72qztSPkWeSH0+vWKtucma90QhqPOCKm9YljyP+Tk8CVqFgAxie5S
	9+mUgAM/v7ruEnZ112VnypMbZMqthjqQKTvTEP6Hcee87vKr/PV60SHtVgqcZbTxAhsZTQMUxdG2k
	SEyhCm1+54bxWVf4m9aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDq-0000000EPkg-0aGR;
	Thu, 24 Dec 2026 04:14:34 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDg-0000000EPXA-3KyW
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:26 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-387486ad5abso4465056eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085664; x=1798690464; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=enawzDcPLzxL7AS4/pSy+A+KayM0fUYDc1i2qS9VfJw=;
        b=Pd/srZxx+JFigehEig091aaZoLUAIESVTb5n/OOHRzfCHW6uGUaQqb5uePLHrwNalj
         ONoXheNIsxa3LZUbs5y1b0GBFseEcgfKW4ioPIXI0DT4uH1LMdZmmKrVnMGDjuycd3bk
         df42PTmKhWRl+m6MDKOHPHIZ+hOPfTI29QbXdZyFddXVESkkLPeOv9RzhVKn1phU8bHJ
         yFiSx/dgY+dtBd8cCbqWlBPTW4lwlgRvDHB3y/KRoopu3kb2ckKeYJZUF9VhI/Kb4+1J
         1V7A0fCEMQvY4/q+e5LDkN1tzWe0TslaW8kHS0KWY7yM1sg0jlD7lkWPqOtVkIUm4Llc
         bjxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085664; x=1798690464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=enawzDcPLzxL7AS4/pSy+A+KayM0fUYDc1i2qS9VfJw=;
        b=MAEzp07z/Vw64LNdI398NDUTC2/hyQLyGA6dRCTm9RnsyqqC4u9LqVFkrXf1Re+mIf
         OtzwNJC2axOiOxnworRcDkih2Y90wTF+VrRl3AIxcQ0mc4+OtM1n9OXTZy7TV80gI7HD
         SHQbll/D/fFCFzwshm8SuzwqQjRAGpKQk/GUSPri/weMCOvnpXaXslzTQpKPEslyYyyK
         mebOzL25U/ttPyQ7WZrDSceeBRC2HjS80SCWi+6XbTI0xyaxDAd0HbEJWbU2IjsWHwx/
         K9iKZV0LyHzKa+MTR9xA6bBrYCIVyxs4lO42G7l0JRuSwnHLFMu/na5KA9uGvTmiCubl
         770Q==
X-Forwarded-Encrypted: i=1; AL+hErHO0IBAEb29xNfNkYA5RoJYv2n0aFFQ73JvEMB4WS1ijgbapcuTf/5zVOrCaxoVcAy3rfai5dyl6xdo@lists.infradead.org
X-Gm-Message-State: AB4q+uFIqf5vG/NgFmXLL0qIQPt1ajzeQK2OSZQQ+isASVAUJw7XJSO1
	t6fCKvNntvrujWRBOaAkz8TM555wrncn0E26ggRD47aeE6VpP6SSRvSAzW+F2zdqYy4=
X-Gm-Gg: AZFdTZeZen4zahJ7sec/hjzdYJNNPK00ri3W4yQOoFtlCr1kN2IK9Qr3g3cpoItbvye
	QIxBgzQk/FvzZ1xE/fwmi3f7BgnyFQOhmq9Y+W0GQ3eNLYVAUx75oABHiOyK/puSaq84LgGDTiV
	3sP68qcvQFgFRwC3tsGVZcfYtGl9RnLDMTmWQlkwp9HAqcM8FgP2GE5XvvgY32i4WcOEu1gbpU3
	My90vb2M8Gc4vaygWC6AqsV31P/cMGtRH4s9Ugcyze9mRSoRwsoO41HvR8dQ34SuGERP4mWSI6i
	UgH+OoA7Yn546fk+Dvodmfrtnv5bzQVOcKfyoiz1KOG7Ae/MaUTapnGjePsLBq7Nw2UfM75vT+B
	zpSzLxy/IlhwUlpG4LNVOOz14CpJtMXbfNXI/ymK8Wcm+KG1mZmGff6stIF14BkVPB+teE9Z68f
	cCn7bWgHDJGNnUnDheyaFnch+cuppN9u06Uzpk3bwaf40hzoHtlxAkIAsvNNGCYmBaCODEOwg3M
	KFSeTxGD4YO7m/6nlxgGTohVvYEXQLI/ga9BOc3Au8RJaSLoIfI6meJGkAEn2Xa2/TkFRu9Vjv8
	EQclDsqYg4CovbGe3v+JQ50cFWuu9wxiGTPtdsn3I9KgRCWT5SQgiDTN8Yuu7pc1mnS1Rn3m2tt
	+2hk=
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr11432323eec.3.1798085663461;
        Wed, 23 Dec 2026 20:14:23 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:23 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 09/17] nvme: Implement cross-controller reset completion
Date: Wed, 23 Dec 2026 21:12:56 -0700
Message-ID: <20261224041350.4091690-10-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201424_865106_336D1B4F 
X-CRM114-Status: GOOD (  18.49  )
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

An nvme source controller that issues CCR command expects to receive an
NVME_AER_NOTICE_CCR_COMPLETED when pending CCR succeeds or fails. Add
ctrl->ccr_work to read NVME_LOG_CCR logpage and wake up threads waiting
on CCR completion.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/core.c | 54 +++++++++++++++++++++++++++++++++++++++-
 drivers/nvme/host/nvme.h |  1 +
 2 files changed, 54 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f6fa30c696f1..4cfb95922d8c 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -1967,7 +1967,8 @@ EXPORT_SYMBOL_GPL(nvme_set_queue_count);
 
 #define NVME_AEN_SUPPORTED \
 	(NVME_AEN_CFG_NS_ATTR | NVME_AEN_CFG_FW_ACT | \
-	 NVME_AEN_CFG_ANA_CHANGE | NVME_AEN_CFG_DISC_CHANGE)
+	 NVME_AEN_CFG_ANA_CHANGE | NVME_AEN_CFG_CCR_COMPLETE | \
+	 NVME_AEN_CFG_DISC_CHANGE)
 
 static void nvme_enable_aen(struct nvme_ctrl *ctrl)
 {
@@ -5111,6 +5112,51 @@ static void nvme_get_fw_slot_info(struct nvme_ctrl *ctrl)
 	kfree(log);
 }
 
+static void nvme_ccr_work(struct work_struct *work)
+{
+	struct nvme_ctrl *ctrl = container_of(work, struct nvme_ctrl, ccr_work);
+	struct nvme_ccr_entry *ccr;
+	struct nvme_ccr_log_entry *entry;
+	struct nvme_ccr_log *log;
+	int num_entries, ret, i;
+	unsigned long flags;
+
+	if (nvme_ctrl_state(ctrl) != NVME_CTRL_LIVE)
+		return;
+
+	log = kmalloc_obj(*log);
+	if (!log)
+		return;
+
+	ret = nvme_get_log(ctrl, 0, NVME_LOG_CCR, 0x01,
+			   0x00, log, sizeof(*log), 0);
+	if (ret)
+		goto out;
+
+	spin_lock_irqsave(&ctrl->lock, flags);
+	num_entries = min(le16_to_cpu(log->ne), NVMF_CCR_PER_PAGE);
+	for (i = 0; i < num_entries; i++) {
+		entry = &log->entries[i];
+		if (entry->ccrs == NVME_CCR_STATUS_IN_PROGRESS)
+			continue;
+
+		list_for_each_entry(ccr, &ctrl->ccr_list, list) {
+			struct nvme_ctrl *ictrl = ccr->ictrl;
+
+			if (ictrl->cntlid != le16_to_cpu(entry->icid) ||
+			    ictrl->ciu != entry->ciu)
+				continue;
+
+			/* Complete matching entry */
+			ccr->ccrs = entry->ccrs;
+			complete(&ccr->complete);
+		}
+	}
+	spin_unlock_irqrestore(&ctrl->lock, flags);
+out:
+	kfree(log);
+}
+
 static void nvme_fw_act_work(struct work_struct *work)
 {
 	struct nvme_ctrl *ctrl = container_of(work,
@@ -5187,6 +5233,9 @@ static bool nvme_handle_aen_notice(struct nvme_ctrl *ctrl, u32 result)
 	case NVME_AER_NOTICE_DISC_CHANGED:
 		ctrl->aen_result = result;
 		break;
+	case NVME_AER_NOTICE_CCR_COMPLETED:
+		queue_work(nvme_wq, &ctrl->ccr_work);
+		break;
 	default:
 		dev_warn(ctrl->device, "async event result %08x\n", result);
 	}
@@ -5381,6 +5430,7 @@ void nvme_stop_ctrl(struct nvme_ctrl *ctrl)
 	nvme_stop_failfast_work(ctrl);
 	flush_work(&ctrl->async_event_work);
 	cancel_work_sync(&ctrl->fw_act_work);
+	cancel_work_sync(&ctrl->ccr_work);
 	if (ctrl->ops->stop_ctrl)
 		ctrl->ops->stop_ctrl(ctrl);
 }
@@ -5419,6 +5469,7 @@ EXPORT_SYMBOL_GPL(nvme_start_ctrl);
 
 void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
 {
+	cancel_work_sync(&ctrl->ccr_work);
 	nvme_stop_keep_alive(ctrl);
 	nvme_hwmon_exit(ctrl);
 	/* transports remove their queue directories before this point */
@@ -5493,6 +5544,7 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
 	ctrl->quirks = quirks;
 	ctrl->numa_node = NUMA_NO_NODE;
 	INIT_WORK(&ctrl->scan_work, nvme_scan_work);
+	INIT_WORK(&ctrl->ccr_work, nvme_ccr_work);
 	INIT_WORK(&ctrl->async_event_work, nvme_async_event_work);
 	INIT_WORK(&ctrl->fw_act_work, nvme_fw_act_work);
 	INIT_WORK(&ctrl->delete_work, nvme_delete_ctrl_work);
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index a517041c88e7..b27a099ce115 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -468,6 +468,7 @@ struct nvme_ctrl {
 	struct nvme_id_power_state psd[32];
 	struct nvme_effects_log *effects;
 	struct work_struct scan_work;
+	struct work_struct ccr_work;
 	struct work_struct async_event_work;
 	struct delayed_work ka_work;
 	struct delayed_work failfast_work;
-- 
2.56.1


