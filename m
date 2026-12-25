Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07173606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 23:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=22UX+Y3p;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=ZZ/zaaEn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QSkm6RUXYlv/0YkE4qluNX2Pqa058dem0uZytUTWz28=; b=22UX+Y3pGzFrt7
	n5i/bGyJxZOtsQGXK9atBvRngq+b1ywNRY8fC7HzwfxVGvStyWFFGHAZmBccglDP+7h2vWoOg7KmU
	cHJ7OMg76aWzm9HN25e07RYU3g/z8obFubkbwXZxELm/Lo/2Z14mxBMGot8pVtzBmaUlcaSrB17RB
	DCftsM/FBeygSP2Fn0d2nl2BnhhUkePMAluE90WUqz/0YOorqZcTMK6xyLFwUcFj9bq7gn9uIkQzW
	CV4wwGwDjxy66wj8X8J1d2R/envywvt1HcE0XQo9EpvuC3m9q8s0+fZZZk1w5bHZ45WHXUKk5cyaz
	jE09coI9vGryP1QOsNQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhEvP-0000000GoYQ-30GZ;
	Fri, 25 Dec 2026 23:42:15 +0000
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhEv4-0000000GoUp-1BUy
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 23:42:11 +0000
Received: by mail-qk1-x732.google.com with SMTP id af79cd13be357-952e8420bdbso380626185a.2
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 15:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798242113; x=1798846913; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSkm6RUXYlv/0YkE4qluNX2Pqa058dem0uZytUTWz28=;
        b=ZZ/zaaEnfKY/vmWhD/1soecrnDsaanRbceyhmxf4x3MNfHJ+R5xqD6OanA6Lw8v4U5
         a+jxcEXQcaJ6imgY4FRePzaSHyTLSDJ8RyRqRt3bdCQRVLTK2Jd4QzVWmkyrUrW60O2l
         HWSK3n7wcYnVZzInYuTMpoUwkv+4mER0n0sQnB0T2WoQkdKTpxP/IbU/qjS46ms28imS
         6pbINyK06bUdFsHp0+67ggtoMqjcOKxqiOOocOkvf42YBi5MRSKFWWpB4Jg10AXpjOAu
         PywWa0FtMwb6VRJ6XhOn4CHHhh+pdlne/sTioLNplur2pCZj7rkihjvJhm9ESp8m4Y24
         YrHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798242113; x=1798846913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSkm6RUXYlv/0YkE4qluNX2Pqa058dem0uZytUTWz28=;
        b=QLE2QyPrzcvPbnDqFf3Yk2QH1w1iKflb3sSo+jy90aQ1X91N3ehtvAzCd5KEqcQTuC
         E5RnhvK/jp/ZNo2w++Ct4KCamqvudomI0FWxvTHkngZP2cbjIBeSU1QeveUXfyHQ1dcY
         JaDA1E5++XNLG4V2mMFx1RfNEIP/QrfLlW8vYciv4VJb0gMweaPPpbe6/QNX8Pe0V+vt
         zfxcoj6TA7tzoJVK1FTcaFbHbx9a/ngaLky8acOVN06membUyVjKWiUjcdzRQlZTPw2y
         TQQo2bINWAlTldhEl7h9dONMjWKITmxwOVlJ1s8HHLCWzzcpjjIk6Xc0dJ3EkBxWCkpF
         3mqw==
X-Forwarded-Encrypted: i=1; AL+hErE3hamd3HhIiu4Y5MbetvXKAF1ugPcK2xxj3HyqkwlBFvjwne/XVjYKvqcVmB3JnlVfkFxL/bSrhC1e@lists.infradead.org
X-Gm-Message-State: AB4q+uFIaFBp5WfSr4Fk+CsfTr5rfUdeHnsVTKHeC116Vl/B67Cd/NE0
	Txu1fzCy1/QEZPGhxSCBUhcwcVAlN7M+XVPRc2j1wi2CbkEnT5Sak6TWq5bw18q+Z/8=
X-Gm-Gg: AZFdTZerRPpZNLqUixmONDFb0Tj1T6Vu8WSb+vvl+ZDnLnLecVCFwdUp8LWqCwO1NpG
	2tFM73L2kqoW28N8WsyLzeX68K/wtNBEdrlAS19XRQqg2x7BKdcAti5UBlMcnEqZbPtqK4RD4nd
	1eGZWS8veHcockp35a3NN0wlFawQ1Nc0OOuq2UyEq5iVz1OqO4rVc/owCwFEgzC4y3dK9C+4LLO
	u+oDIyCBUQ9FU9BTxa2qJ+a85mBTbmPMvNtfaIU81VfqssGekOpRYbkfZiAnNhKp74u5VdyxT/1
	+0Mg1Y2ixffoZZml8UUc3VvySEsRFGYsJMWOp+KpTq8UTCzMYyZhf889uoNPbO2oepfBMxlH5P/
	qrfjP/wk7qBLefwB8y4kkRZWiz1W76Z4DlHQevIDoUtDRAHR6s1Ba1UG1w0KlC4UTzucsI1BHDR
	zKEAtge6tqSLKtFMdjZ62VLz8K9cL+QaGs6jJ3PPRjjYaxNUDpm8dFXiGpYqZRx8ejadI7/++MR
	Sc8HtnyVr9FKnyskiaTt5oQNZSNwlV0LCivDAK9QtEF8p61M8sp7hQ4AG54lnwm3N+T+EZNVIu8
	NTLBWymH9cOHKIX68hlOtyhGl96jPsyUufI0cEviL8ahsZKTEMjdvJIPpr9E8dJKmWTRlPuJ5nA
	lytEiLek6op7NW+NBR6tcRHNI
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr1733264385a.83.1798242112947;
        Fri, 25 Dec 2026 15:41:52 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm1595326585a.20.2026.12.25.15.41.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 15:41:52 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] nvmet: support offsets in Error and ANA log pages
Date: Fri, 25 Dec 2026 18:41:49 -0500
Message-ID: <20261225234150.77636-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225234150.77636-1-bugs@stellman-greene.com>
References: <20261225234150.77636-1-bugs@stellman-greene.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_154154_334798_F1D5DADC 
X-CRM114-Status: GOOD (  22.78  )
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

nvmet_execute_get_log_page_error() and nvmet_execute_get_log_page_ana()
ignore the log page offset, so a host reading either log in chunks keeps
getting data from the beginning of the log. Return the requested portion
of each log without clearing the ANA change AEN if the offset is
rejected.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 11ad507784ed ("nvmet: add error log page cmd handler")
Fixes: 72efd25dcf4f ("nvmet: add minimal ANA support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with all three patches on nvme-7.5-staging 51eeae9c13d6 in arm64
QEMU with KASAN: offset reads failed before and passed after.
A reproducer is available on request.
---
 drivers/nvme/target/admin-cmd.c | 63 ++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 33 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index 3285c4828018..515ad98f39a7 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -219,34 +219,31 @@ static void nvmet_execute_get_log_page_error(struct nvmet_req *req)
 {
 	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	unsigned long flags;
-	u32 offset = 0;
-	u32 len;
+	size_t offset = 0;
 	u64 slot;
 	u64 i;
-	u16 status = 0;
+	u16 status;
 
+	status = nvmet_check_log_page_offset(req,
+					     sizeof(ctrl->slots));
+	if (status)
+		goto out;
 	status = nvmet_zero_sgl(req, 0, req->transfer_len);
-	if (status) {
-		nvmet_req_complete(req, status);
-		return;
-	}
-
-	len = min_t(u32, req->transfer_len,
-		    NVMET_ERROR_LOG_SLOTS * sizeof(struct nvme_error_slot));
+	if (status)
+		goto out;
 
 	spin_lock_irqsave(&ctrl->error_lock, flags);
 
 	/*
 	 * The NVMe base specification requires the most recent error to be
 	 * the first log entry, so walk the ring backwards from the slot of
-	 * the last error and stop at the end of the requested buffer.
+	 * the last error and copy only the requested range.
 	 */
 	slot = ctrl->err_counter % NVMET_ERROR_LOG_SLOTS;
 
-	for (i = 0; i < NVMET_ERROR_LOG_SLOTS &&
-	     offset + sizeof(struct nvme_error_slot) <= len; i++) {
-		status = nvmet_copy_to_sgl(req, offset, &ctrl->slots[slot],
-					   sizeof(struct nvme_error_slot));
+	for (i = 0; i < NVMET_ERROR_LOG_SLOTS; i++) {
+		status = nvmet_copy_log_segment(req, &ctrl->slots[slot], offset,
+						sizeof(struct nvme_error_slot));
 		if (status)
 			break;
 
@@ -257,6 +254,7 @@ static void nvmet_execute_get_log_page_error(struct nvmet_req *req)
 		offset += sizeof(struct nvme_error_slot);
 	}
 	spin_unlock_irqrestore(&ctrl->error_lock, flags);
+out:
 	nvmet_req_complete(req, status);
 }
 
@@ -597,45 +595,44 @@ static void nvmet_execute_get_log_page_ana(struct nvmet_req *req)
 	u16 ngrps = 0;
 	u16 status;
 
-	/*
-	 * The header and one descriptor per enabled group are the only bytes
-	 * written below; zero the whole transfer first so the unwritten tail
-	 * does not leak stale kernel memory to the host.
-	 */
+	status = nvmet_check_log_page_offset(req, SIZE_MAX);
+	if (status)
+		goto out;
+
 	status = nvmet_zero_sgl(req, 0, req->transfer_len);
 	if (status)
 		goto out;
 
-	status = NVME_SC_INTERNAL;
 	desc = kmalloc_flex(*desc, nsids, NVMET_MAX_NAMESPACES);
-	if (!desc)
+	if (!desc) {
+		status = NVME_SC_INTERNAL;
 		goto out;
+	}
 
+	status = NVME_SC_SUCCESS;
 	down_read(&nvmet_ana_sem);
 	for (grpid = 1; grpid <= NVMET_MAX_ANAGRPS; grpid++) {
 		if (!nvmet_ana_group_enabled[grpid])
 			continue;
 		len = nvmet_format_ana_group(req, grpid, desc);
-		status = nvmet_copy_to_sgl(req, offset, desc, len);
+		status = nvmet_copy_log_segment(req, desc, offset, len);
 		if (status)
 			break;
 		offset += len;
 		ngrps++;
 	}
-	for ( ; grpid <= NVMET_MAX_ANAGRPS; grpid++) {
-		if (nvmet_ana_group_enabled[grpid])
-			ngrps++;
+	if (!status)
+		status = nvmet_check_log_page_offset(req, offset);
+	if (!status) {
+		hdr.chgcnt = cpu_to_le64(nvmet_ana_chgcnt);
+		hdr.ngrps = cpu_to_le16(ngrps);
+		status = nvmet_copy_log_segment(req, &hdr, 0, sizeof(hdr));
+		if (!status)
+			nvmet_clear_aen_bit(req, NVME_AEN_BIT_ANA_CHANGE);
 	}
-
-	hdr.chgcnt = cpu_to_le64(nvmet_ana_chgcnt);
-	hdr.ngrps = cpu_to_le16(ngrps);
-	nvmet_clear_aen_bit(req, NVME_AEN_BIT_ANA_CHANGE);
 	up_read(&nvmet_ana_sem);
 
 	kfree(desc);
-
-	/* copy the header last once we know the number of groups */
-	status = nvmet_copy_to_sgl(req, 0, &hdr, sizeof(hdr));
 out:
 	nvmet_req_complete(req, status);
 }
-- 
2.53.0


