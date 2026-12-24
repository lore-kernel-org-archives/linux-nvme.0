Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F7C606A6A0
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iVgivzYs;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=MiWhk8YD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0vgq+l3hkkJ9xLV6nLWiJmFhvpumYjkUoSSPDTRCylA=; b=iVgivzYsr7+BFK
	GSpJBpwbCwC8F0kx2cc6EZduzhnBcMosvjCiBa1crZ83dinshOX9HHr7B2XWj+moAZt+AFHWRxz/k
	H72zifnsDCM9RUnKEtkjEUwaKvndPHKP/R2mNg4DNbkaXpooiBfHPcaSOz7D/Al4keuVjR6aNeAE5
	RVw9t5xXCtsakI4zN/wOKuGKJcd8+z/F2/Vgp1TVai447gearenLxPSJcFkgMNbZw7vDVupzEmzfg
	mYEksrPiB8kEfi1Q1w6B9tasksBibdFSjPN5WAsbCj5LT0MCrTPcWH5zwv2x/GHFKJ0jNg2RTsXGJ
	/TV5UQIPYyNpah5gBLPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDg-0000000EPXK-2MrU;
	Thu, 24 Dec 2026 04:14:24 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDa-0000000EPQo-2anC
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:19 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38abd922fc3so3910432eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085658; x=1798690458; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0vgq+l3hkkJ9xLV6nLWiJmFhvpumYjkUoSSPDTRCylA=;
        b=MiWhk8YDsb2fBJ2cWvOx8iCm4itLkFMvnEm1mL3Sfkitl+Ao/r/LDyGb3IYWnxor9V
         ByQPK6pfTJax1ytlV38sQh4v/6wCxCmEyeV2GZeZmflJjhumXJTSsVLlLVtM/vVX8eUa
         rKk/PIU74BxnOeygIhhhJZ8X2fQyxJtTnIHe5xkEnHU/qUFJsjPqgsmrNP5bV7lDxZhL
         U9ripF28I++pXRQYYkl+SRn8ZKVS+P+haUZFlGrqNB0Sd/CkcSYScIt4onwsEOoCqJuk
         7BKlVGQpANrEtnaORoAzAqm+Nu18FuOBAv18BapGdXs1XzSYdC5X3JMD/p/Zi/IQnu5h
         e78w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085658; x=1798690458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0vgq+l3hkkJ9xLV6nLWiJmFhvpumYjkUoSSPDTRCylA=;
        b=FPr4L69NS//8zsumRo+Zo4buKltWYv3+ZolyRa5BREvIUDcGnyUKr6+pEiDRBRbesy
         vnUkdw9RkK/6tItQqIdiK2USOoEvbBRgKfO28eXkfG4AxgE7BksRlUTz2m6uTTg0Duh7
         l5vGo76cOAQUhy3PU5vJD3mj01iVmTmqjmSW/fCCWBTBsHHygctYgYa6qMmhImgry1u8
         ihywzgZWLwvEz2PkXehiMwPEuHem+7EsadB2UwgXwdfMDnViZ6E+SW7hJrCw9bhzuTte
         UjcqgbcUTU1nLwHfaH3Z0HWdpWQf/tbZlaUSL2AuvfM1ENJnr66D1lwHKCBigWHm5F13
         tuLg==
X-Forwarded-Encrypted: i=1; AL+hErEcdhybmm6o/qBebQ04IrLfIRwWW0idFhE+KmweqFqloJBNRG7hyvH8NY84LpwNfdRyaiGC/LomOHpf@lists.infradead.org
X-Gm-Message-State: AB4q+uH3tS0zzp9OcyLHLCv+buNlPDjdcLD+YOrCRH8c7vVh3+b8LhHO
	7lwuoI6FdksoBTa8vfx/tDettqbHKqOoOdBfH9gPOA1Ass7+AZbw3mu9XgbBmoOqZ7A=
X-Gm-Gg: AZFdTZfXDQrGsI9FpX+xvKJwq8s2/XgwjUysPtt5SVIDJxBuM+xaw7QYlUX7h/yy3Uw
	f44sK4ODzqpwE3ZhUu1jRvn8s+e+aDBMx3KPaV56yCEHOXxyDFyW5dLJTTywYIeMg0rIggXyeu/
	yhQAnrp0rcPo9f5ZykcyIaPbcsy5NSwgUKsXqynJ6usfUM9oCVHhWqrBx8qE5zLpQhB9qNqRLk7
	LE7+Sjtve8df3cN0l/MgU2gKKjUXEumxpBmLsrFpN74PLwF/mAIl6bfNyW+YA3repOrWUGB74BD
	ICOOZ83ZzwkJpqraHkBJ4UeknPAgzbSgcloOqFmJ8kTSstmCHiFxUz/yFOJrR+MD1J5eNHrHqoF
	fryV9Ki8u//P0C82ezu3OjWcPnv6LnqVSqP+5sH1h9dvLJRPKOvRKWPmVbuSzbgu3bOVK3ht5sm
	Px7IeOG5Naf05ix8WQ/EhjY9ygoLKPIENlq+TT2zu/98fxbXXSGZ3Ok0Ek01n2ksz91TeyL1ZGI
	0BI13jtWmEI9CvycG2/uAj4J/9nLMklstCFNBinimwre6/99isR+4GDGemwDA/j39kF2DyxcKHJ
	Uqhfq7wkXkZ89ZrkuaAdLN7L/Go+Uoz+iHky31lrQ7sw5QmDrT88HSndwacbEUJ07xyG+zGuFYs
	FO/E=
X-Received: by 2002:a05:7300:a94e:b0:386:a193:7eeb with SMTP id 5a478bee46e88-38b27904de0mr10777306eec.30.1798085657410;
        Wed, 23 Dec 2026 20:14:17 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:16 -0800 (PST)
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
Subject: [PATCH v8 04/17] nvmet: Implement CCR logpage
Date: Wed, 23 Dec 2026 21:12:51 -0700
Message-ID: <20261224041350.4091690-5-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201418_661917_8011116E 
X-CRM114-Status: GOOD (  15.12  )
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

Defined by TP8028 Rapid Path Failure Recovery, CCR (Cross-Controller
Reset) log page contains an entry for each CCR request submitted to
source controller. Implement CCR logpage for nvme linux target.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Daniel Wagner <dwagner@suse.de>
---
 drivers/nvme/target/admin-cmd.c | 48 +++++++++++++++++++++++++++++++++
 include/linux/nvme.h            | 29 ++++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index e383fc63ece6..b18a49a962b4 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -220,6 +220,7 @@ static void nvmet_execute_get_supported_log_pages(struct nvmet_req *req)
 	logs->lids[NVME_LOG_FEATURES] = cpu_to_le32(NVME_LIDS_LSUPP);
 	logs->lids[NVME_LOG_RMI] = cpu_to_le32(NVME_LIDS_LSUPP);
 	logs->lids[NVME_LOG_RESERVATION] = cpu_to_le32(NVME_LIDS_LSUPP);
+	logs->lids[NVME_LOG_CCR] = cpu_to_le32(NVME_LIDS_LSUPP);
 
 	status = nvmet_copy_to_sgl(req, 0, logs, sizeof(*logs));
 	kfree(logs);
@@ -617,6 +618,51 @@ static void nvmet_execute_get_log_page_features(struct nvmet_req *req)
 	nvmet_req_complete(req, status);
 }
 
+static void nvmet_execute_get_log_page_ccr(struct nvmet_req *req)
+{
+	struct nvmet_ctrl *ctrl = req->sq->ctrl;
+	struct nvmet_ccr *ccr;
+	struct nvme_ccr_log *log;
+	int index = 0;
+	u16 status;
+
+	if (req->transfer_len != sizeof(*log)) {
+		status = NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR;
+		goto out;
+	}
+
+	log = kzalloc_obj(*log);
+	if (!log) {
+		status = NVME_SC_INTERNAL;
+		goto out;
+	}
+
+	mutex_lock(&ctrl->lock);
+	list_for_each_entry(ccr, &ctrl->ccr_list, entry) {
+		u8 flags = NVME_CCR_FLAGS_VALIDATED | NVME_CCR_FLAGS_INITIATED;
+		u8 ccr_status = ccr->ctrl ? NVME_CCR_STATUS_IN_PROGRESS :
+					NVME_CCR_STATUS_SUCCESS;
+
+		log->entries[index].icid = cpu_to_le16(ccr->icid);
+		log->entries[index].ciu = ccr->ciu;
+		log->entries[index].acid = cpu_to_le16(0xffff);
+		log->entries[index].ccrs = ccr_status;
+		log->entries[index].ccrf = flags;
+		index++;
+	}
+
+	/* Cleanup completed CCRs if requested */
+	if (req->cmd->get_log_page.lsp & 0x1)
+		nvmet_ctrl_cleanup_ccrs(ctrl, false);
+	mutex_unlock(&ctrl->lock);
+
+	log->ne = cpu_to_le16(index);
+	status = nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
+	kfree(log);
+out:
+	nvmet_req_complete(req, status);
+}
+
 static void nvmet_execute_get_log_page(struct nvmet_req *req)
 {
 	if (!nvmet_check_transfer_len(req, nvmet_get_log_page_len(req->cmd)))
@@ -650,6 +696,8 @@ static void nvmet_execute_get_log_page(struct nvmet_req *req)
 		return nvmet_execute_get_log_page_rmi(req);
 	case NVME_LOG_RESERVATION:
 		return nvmet_execute_get_log_page_resv(req);
+	case NVME_LOG_CCR:
+		return nvmet_execute_get_log_page_ccr(req);
 	}
 	pr_debug("unhandled lid %d on qid %d\n",
 	       req->cmd->get_log_page.lid, req->sq->qid);
diff --git a/include/linux/nvme.h b/include/linux/nvme.h
index 9f1c9fb826d7..898d7464e853 100644
--- a/include/linux/nvme.h
+++ b/include/linux/nvme.h
@@ -1442,6 +1442,7 @@ enum {
 	NVME_LOG_ANA		= 0x0c,
 	NVME_LOG_FEATURES	= 0x12,
 	NVME_LOG_RMI		= 0x16,
+	NVME_LOG_CCR		= 0x1e,
 	NVME_LOG_FDP_CONFIGS	= 0x20,
 	NVME_LOG_DISC		= 0x70,
 	NVME_LOG_RESERVATION	= 0x80,
@@ -1468,6 +1469,34 @@ enum {
 	NVME_FIS_CSCPE	= 1 << 21,
 };
 
+/* NVMe Cross-Controller Reset Status */
+enum {
+	NVME_CCR_STATUS_IN_PROGRESS,
+	NVME_CCR_STATUS_SUCCESS,
+	NVME_CCR_STATUS_FAILED,
+};
+
+/* NVMe Cross-Controller Reset Flags */
+enum {
+	NVME_CCR_FLAGS_VALIDATED	= 0x01,
+	NVME_CCR_FLAGS_INITIATED	= 0x02,
+};
+
+struct nvme_ccr_log_entry {
+	__le16			icid;
+	__u8			ciu;
+	__u8			rsvd3;
+	__le16			acid;
+	__u8			ccrs;
+	__u8			ccrf;
+};
+
+struct nvme_ccr_log {
+	__le16				ne;
+	__u8				rsvd2[6];
+	struct nvme_ccr_log_entry	entries[NVMF_CCR_PER_PAGE];
+};
+
 /* NVMe Namespace Write Protect State */
 enum {
 	NVME_NS_NO_WRITE_PROTECT = 0,
-- 
2.56.1


