Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F9B606A320
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 23:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UNVmAdaL;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=a8RQLnME
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sfVnLY4M3fxpZgoRtRKv2dyVrvV1VO2s45IIprFeOro=; b=UNVmAdaLJFH9iC
	fgOexLRytlXz/0KJ63qR47rpI3CTOsXoZ4P/TwaAruVa4OKvPxzU4oXm5G7JShZ81hujMVCUkdlwa
	V4D4jOd6vdvb9yusjkww31uBjfyFkNrGuz356Y1dwhaNH/4qoduN4+wuku65F0rNttC+zYIws33wi
	CHjE6ND8+FmxqnUk3BO9CmGDClT0Rj7jOlARdYcd0W9Ar4EVG1ga37cJ20blIruyNMhw9zOGHbrQu
	yRqG0TjT1b5/FkrEupqfHlu+MlSxRp8GIs0qnvKBWgx+PSNyaqX+P7PD5yeYhinlgx9kOFuctu6j7
	bSKtc4Am/WYSi/Q6DZpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhEvL-0000000GoWy-2VQP;
	Fri, 25 Dec 2026 23:42:11 +0000
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhEv3-0000000GoUo-2KjU
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 23:42:10 +0000
Received: by mail-qk1-x734.google.com with SMTP id af79cd13be357-94c649bfeb0so390431885a.3
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 15:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798242112; x=1798846912; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfVnLY4M3fxpZgoRtRKv2dyVrvV1VO2s45IIprFeOro=;
        b=a8RQLnMEc7RETMGR+GBWezMMrx5pMvmC0PMBoU0of+/u+GNKb7Cj3DfkPQ+3eAVJy1
         tCn42ltyWi8eW0Ha0EIdJ3cLJ1nW1SCYlcdygrEGpUBi9ZH/7K4qCQMFZ8Swy6ic2obg
         X+purN9b7gkcQchkCECctML/lfZ1fE3afyP4ewUOnl5plOQ0uWV5jBN0jOA6HwQkJvSP
         MJEEQBcDagDcFJjwMCTE2bm+dmLzVg4YnWSfZxXiPtTbdaMz7oiMgdbjQQrqfmn5G+tq
         tVmAkVmRCvhF1TslIFQe/c8BO6iItjtj/DDH5WBeVLjokj/sSDHFphhvfEd0H+rKPl++
         XYfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798242112; x=1798846912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfVnLY4M3fxpZgoRtRKv2dyVrvV1VO2s45IIprFeOro=;
        b=WzU9FQmb0tYNG35SfYZnMxOpMHMXDsy6up0Q+sOuKZEvH5FS3UC3//MF3OFBY0a4gy
         OwgfG7HqIEfErXv7O2rZcp2GsATU8WZU/HDby1k8dNAdUGb1QtRs5jDSTd+6nDBh/yCH
         R1f3TVJzQqs0lynXVw2uqndhtBUi3/RcnPH1033kfy4/mM4mic8xsXGZ+BQ3VAbCTDw8
         XiPlZZhav8q9Wvu88StCgxU8iGH7rbv+rXRF4tgGn7rC7iHOK+RzKeml5+PC38bDh4Es
         qylkTOa9MP47qEyfk/zUcfoEXfhjab+GPZvn4gjgR/OaNO5mPbmab3WTf+1HoqT7XR0D
         Er5A==
X-Forwarded-Encrypted: i=1; AL+hErH7Zx2UmmKH7BZ3ZtKUlrQm0qav31GfPCOBm/WmM71T7XNXd+zv9Qf5J6LZCK+DAlspZJNCnjQ7Vh58@lists.infradead.org
X-Gm-Message-State: AB4q+uEKx7PvSPlcz5N2aUle7JyR1lC7rtdrIheN/NFbTGSJ1wQ3g+gS
	2fVBYnAbqU56Ll7u4L+q8PcyuXdm0Ww2NPRWUJlxOS1XK4dt/+30Oj5ss8KZ80YwqPY=
X-Gm-Gg: AZFdTZfk5vLnCnVJTnTCjTIYUNqn5eOL5GTju+wE/AQNl4iCT7JqDwvjWl3tXOcXkSA
	ClXr9tnv7qLTtUVi39j+/Bc65B7rn+NqD+dn/u6VpMZuvok4a1rrtOIyrcbggPCi4mdVDz21khG
	esr07MbSztDtPKXP3ovUz3ekiQgQ8eeZ23Y1LeXyP71gfm/UzilnO3ZYfnQfyCzlnQKwWa5f3mA
	AS7wnmx6114wrQ/v2KTaneHRxO9xbc9AHrnX8KpkCbU5P+LIYTdLo32fyG5MJDkwrYJwVoF9ntb
	RELmPmM15FCeltqhuPGystcZS2mcAcqHvAU/+ufgjyKHFGvwCxxL2pDFB4z6+hoIXrJ42RCSSVm
	v3i680oPUUP/RNv7FzgNfH3dCK/QMLbjuv2oziiXerYPzRaygYYTl+oybvK5IUoomOgMFSUfv2U
	n60eJS/SdeE5N2b5pBac1eiguZFDUGpbHz8HeOL2nGifz0KlPfxVVnkAW0TaYuEH32bbYur/pR8
	9B5Y4MTRfnU48GQrisDqO0V/ehj7jSYJj2NAWUhe9uiT1MyDRBuBZ4D40sxq7A3mztXbCVORbKE
	ED/MolIwiUDduHa0iiGU7j7A+PS9NjTz5TXnS0JwwIhEGWQDT9JO8lLih0GX4XKUtGWcytoOt6H
	ubVXctRhKV03yYfDYqpG/IFI=
X-Received: by 2002:a05:620a:294e:b0:955:4f2a:8ca3 with SMTP id af79cd13be357-9562d655cddmr2431473385a.79.1798242112173;
        Fri, 25 Dec 2026 15:41:52 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm1595326585a.20.2026.12.25.15.41.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 15:41:51 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] nvmet: support offsets in fixed-size controller log pages
Date: Fri, 25 Dec 2026 18:41:48 -0500
Message-ID: <20261225234150.77636-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225234150.77636-1-bugs@stellman-greene.com>
References: <20261225234150.77636-1-bugs@stellman-greene.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_154153_620842_721373C1 
X-CRM114-Status: GOOD (  20.79  )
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
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Stellman <astellman@stellman-greene.com>

The fixed-size controller log page handlers read from the beginning of
the log regardless of the offset supplied by the host, even when the
offset is past the end of the log. Validate the offset and return the
requested portion of the log. This also allows short reads of the SMART
and RMI logs to succeed.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with all three patches on nvme-7.5-staging 51eeae9c13d6 in arm64
QEMU/KASAN: offset and short SMART/RMI reads failed before, passed after.
From source reading, the Reservation log still needs a full-size read
and uses up an entry on each successful read, so it can't be read in
chunks.
A reproducer is available on request.
---
 drivers/nvme/target/admin-cmd.c | 75 ++++++++++++++++++++++-----------
 drivers/nvme/target/nvmet.h     |  2 +
 drivers/nvme/target/pr.c        |  8 +++-
 3 files changed, 59 insertions(+), 26 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index e0be6eb0fa04..3285c4828018 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -167,9 +167,52 @@ u64 nvmet_get_log_page_offset(struct nvme_command *cmd)
 	return le64_to_cpu(cmd->get_log_page.lpo);
 }
 
+u16 nvmet_check_log_page_offset(struct nvmet_req *req, size_t len)
+{
+	u64 lpo = nvmet_get_log_page_offset(req->cmd);
+
+	if (lpo <= len && !(lpo & 3))
+		return NVME_SC_SUCCESS;
+
+	req->error_loc = offsetof(struct nvme_get_log_page_command, lpo);
+	return NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+}
+
+static u16 nvmet_copy_log_segment(struct nvmet_req *req, const void *buf,
+				  size_t pos, size_t len)
+{
+	u64 lpo = nvmet_get_log_page_offset(req->cmd);
+	u64 start = max_t(u64, pos, lpo);
+	size_t off, count;
+
+	if (start - pos >= len || start - lpo >= req->transfer_len)
+		return NVME_SC_SUCCESS;
+
+	off = start - lpo;
+	count = min(len - (start - pos), req->transfer_len - off);
+	return nvmet_copy_to_sgl(req, off, (const u8 *)buf + start - pos, count);
+}
+
+u16 nvmet_copy_log_to_sgl(struct nvmet_req *req, const void *buf, size_t len)
+{
+	u16 status = nvmet_check_log_page_offset(req, len);
+
+	if (status)
+		return status;
+	status = nvmet_zero_sgl(req, 0, req->transfer_len);
+	if (status)
+		return status;
+	return nvmet_copy_log_segment(req, buf, 0, len);
+}
+
 static void nvmet_execute_get_log_page_noop(struct nvmet_req *req)
 {
-	nvmet_req_complete(req, nvmet_zero_sgl(req, 0, req->transfer_len));
+	u16 status = nvmet_check_log_page_offset(req,
+			sizeof(struct nvme_fw_slot_info_log));
+
+	if (!status)
+		status = nvmet_zero_sgl(req, 0, req->transfer_len);
+	nvmet_req_complete(req, status);
 }
 
 static void nvmet_execute_get_log_page_error(struct nvmet_req *req)
@@ -240,9 +283,7 @@ static void nvmet_execute_get_supported_log_pages(struct nvmet_req *req)
 	logs->lids[NVME_LOG_RMI] = cpu_to_le32(NVME_LIDS_LSUPP);
 	logs->lids[NVME_LOG_RESERVATION] = cpu_to_le32(NVME_LIDS_LSUPP);
 
-	status = nvmet_zero_sgl(req, 0, req->transfer_len);
-	if (!status)
-		status = nvmet_copy_to_sgl(req, 0, logs, sizeof(*logs));
+	status = nvmet_copy_log_to_sgl(req, logs, sizeof(*logs));
 	kfree(logs);
 out:
 	nvmet_req_complete(req, status);
@@ -324,11 +365,6 @@ static void nvmet_execute_get_log_page_rmi(struct nvmet_req *req)
 		goto out;
 	}
 
-	if (req->transfer_len < sizeof(*log)) {
-		status = NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR;
-		goto out;
-	}
-
 	log = kzalloc_obj(*log);
 	if (!log) {
 		status = NVME_SC_INTERNAL;
@@ -342,9 +378,7 @@ static void nvmet_execute_get_log_page_rmi(struct nvmet_req *req)
 	else
 		log->numa = cpu_to_le16(1);
 
-	status = nvmet_zero_sgl(req, 0, req->transfer_len);
-	if (!status)
-		status = nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
+	status = nvmet_copy_log_to_sgl(req, log, sizeof(*log));
 	kfree(log);
 out:
 	nvmet_req_complete(req, status);
@@ -356,9 +390,6 @@ static void nvmet_execute_get_log_page_smart(struct nvmet_req *req)
 	u16 status = NVME_SC_INTERNAL;
 	unsigned long flags;
 
-	if (req->transfer_len != sizeof(*log))
-		goto out;
-
 	log = kzalloc_obj(*log);
 	if (!log)
 		goto out;
@@ -375,7 +406,7 @@ static void nvmet_execute_get_log_page_smart(struct nvmet_req *req)
 			&log->num_err_log_entries);
 	spin_unlock_irqrestore(&req->sq->ctrl->error_lock, flags);
 
-	status = nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
+	status = nvmet_copy_log_to_sgl(req, log, sizeof(*log));
 out_free_log:
 	kfree(log);
 out:
@@ -459,9 +490,7 @@ static void nvmet_execute_get_log_cmd_effects_ns(struct nvmet_req *req)
 		goto free;
 	}
 
-	status = nvmet_zero_sgl(req, 0, req->transfer_len);
-	if (!status)
-		status = nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
+	status = nvmet_copy_log_to_sgl(req, log, sizeof(*log));
 free:
 	kfree(log);
 out:
@@ -552,9 +581,7 @@ static void nvmet_execute_get_log_page_endgrp(struct nvmet_req *req)
 	put_unaligned_le64(host_writes, &log->hwc[0]);
 	put_unaligned_le64(data_units_written, &log->duw[0]);
 copy:
-	status = nvmet_zero_sgl(req, 0, req->transfer_len);
-	if (!status)
-		status = nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
+	status = nvmet_copy_log_to_sgl(req, log, sizeof(*log));
 	kfree(log);
 out:
 	nvmet_req_complete(req, status);
@@ -637,9 +664,7 @@ static void nvmet_execute_get_log_page_features(struct nvmet_req *req)
 	features->fis[NVME_FEAT_RESV_MASK] =
 		cpu_to_le32(NVME_FIS_FSUPP | NVME_FIS_NSCPE);
 
-	status = nvmet_zero_sgl(req, 0, req->transfer_len);
-	if (!status)
-		status = nvmet_copy_to_sgl(req, 0, features, sizeof(*features));
+	status = nvmet_copy_log_to_sgl(req, features, sizeof(*features));
 	kfree(features);
 out:
 	nvmet_req_complete(req, status);
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 58fccd379939..df0eff4618a7 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -708,6 +708,8 @@ u16 nvmet_zero_sgl(struct nvmet_req *req, off_t off, size_t len);
 
 u32 nvmet_get_log_page_len(struct nvme_command *cmd);
 u64 nvmet_get_log_page_offset(struct nvme_command *cmd);
+u16 nvmet_check_log_page_offset(struct nvmet_req *req, size_t len);
+u16 nvmet_copy_log_to_sgl(struct nvmet_req *req, const void *buf, size_t len);
 
 extern struct list_head *nvmet_ports;
 void nvmet_port_disc_changed(struct nvmet_port *port,
diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index fb0b9dc77037..20f9174e62de 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -102,6 +102,12 @@ void nvmet_execute_get_log_page_resv(struct nvmet_req *req)
 	if (!nvmet_check_data_len_lte(req, sizeof(log)))
 		return;
 
+	status = nvmet_check_log_page_offset(req, sizeof(log));
+	if (status) {
+		nvmet_req_complete(req, status);
+		return;
+	}
+
 	status = nvmet_zero_sgl(req, 0, req->transfer_len);
 	if (status) {
 		nvmet_req_complete(req, status);
@@ -137,7 +143,7 @@ void nvmet_execute_get_log_page_resv(struct nvmet_req *req)
 	log.nr_pages = kfifo_len(&log_mgr->log_queue);
 
 out:
-	status = nvmet_copy_to_sgl(req, 0, &log, sizeof(log));
+	status = nvmet_copy_log_to_sgl(req, &log, sizeof(log));
 	mutex_unlock(&log_mgr->lock);
 	nvmet_req_complete(req, status);
 }
-- 
2.53.0


