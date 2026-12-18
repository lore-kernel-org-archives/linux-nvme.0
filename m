Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E665606A68B
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 18:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xnry81iF;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mQpeVcHJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6S0D/rKEBnBO3iIju3uCX0s8CeeOSy9/rVEn4fRHhxw=; b=xnry81iFbglgJrVAI+XneOqx2S
	BCcPi7gaw7WExukJuAMYBgp9NujHQkDfkbukKbdDU3sLwI4ZwoH2zyo6PvY/G83qh1W7KKSxHh9Bz
	V6jaZnDt+EW4Z06BdMINACLUtgxOxRWhQBBuN2qsmaQ47M3Bb92r61VDw5qqUw6c/e2oBCIQFASEs
	5TJdPRzbWpqHc3J1qlOSnk63zvDECoJxcXZVWRfJ4VaNqHkI5lzR1HxO4zdgxkR0tNs3QylpOZflf
	ojMP3MUmSloDUF2fYRVjfHiXRIu18B2gIKBt3StaItJUHEjQ/1oQ6C0uizLMS5KpGmbXvy0LXEwP2
	EsJG6E1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecgb-00000003NqK-3bP8;
	Fri, 18 Dec 2026 18:28:09 +0000
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecgX-00000003NnA-3VZK
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 18:28:08 +0000
Received: by mail-qk1-x72a.google.com with SMTP id af79cd13be357-94c71ef500aso166166785a.2
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 10:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797618484; x=1798223284; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6S0D/rKEBnBO3iIju3uCX0s8CeeOSy9/rVEn4fRHhxw=;
        b=mQpeVcHJoLgMCrUj7XYjfojA5eBXwnUykjU/v0p7LmLeV+PrT53N8FZKmV9+Aoo8fG
         SLANrbWxXksWK3PgF5j+xkmomYKaRv/5HQEFOfYv0Kv+aywEiB2MHby39EKBDuSKAKuj
         KFfT1EwtA8RhU/KcXldGkwqCnXJqC8Tp3dO1hw+pcKbsjQ2+o57r5lnYz+CiidBunsLd
         wes20HqnQg48mKWT0BZ3crCVv33ZnysMWWEeOD/ImgjxDO2d0NHTZ9Rt3L/+Wwv31A71
         12CSb71JusZCob62eYAZLkaiNqY8jjpWnvvYE5L9obNeZ0u7tsXX81LYZTbNzJFf7bj9
         uarQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618484; x=1798223284;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6S0D/rKEBnBO3iIju3uCX0s8CeeOSy9/rVEn4fRHhxw=;
        b=xRQgQlH+PiL/p8XbHb+I/szjo2gLF5RwubcqUA5gM8XLgeqZayW0RtkyedWQ6s3qM8
         aWpGGuH16dOSVnBBBzxo64tzBdqHsR3AUm76tWlZ/quyIGqqIIisFK8ctLtZYxlnm14O
         LAdEwEaEmOUU4ELEi5HMizMbCA+D9P7+0EdukGKPOMIyTpXHVaCHw02b01emdYIY5FsP
         ahLue6IqrzZ9vx1/JayLLor45NL+r4LRmDsDGiRVyTnSSWLf12IScNTSRKO5G/W8+URI
         bGVuw5XocV0hWeCu2UTvFXvPvDXXzdMZS1P9saCGDih60WfWucet5KOv3/gYYMDNCQZt
         j+QA==
X-Forwarded-Encrypted: i=1; AL+hErHzZh1Rp1DNEDtMkoGLaheGQ3CPFRiQTFbaSqFhFBcmGBpHI5bgDavAQHR5qRv6L2GSMMkiIeJZ34FD@lists.infradead.org
X-Gm-Message-State: AB4q+uHEA1IoSGz6/xXSWyQmHiu/zXLqV4tPouIxgbN57jQHnmrcr8yj
	oHe6bLIm3D04JyI21m/jSxTdE96XXBIeG66BniDOJkLTTsenk2/hU3Ya25qj2/iDHws=
X-Gm-Gg: AZFdTZea3x3027ZsWy+xADRxM7wglaA75kSLF5ERiuvqkW0vAWoj7TBxJ7SNKR37kzH
	FvDd/SYEjnfls5SqNcpOtfITkjhr3cguTkDuyhSDT/xPGOwE3hqmj0Mdeh20hc8Wh6OiXrwRe6U
	GBIPTFtVPo7hy/hJuuHsOZ0uHLlKJeAEX37UbZe2zov0T1bkU3qE4kZmaQ18k6fHOor1eiaYyew
	QIOF3zK+zyfAWXdioIgLR+//P9WWdHqkdiDouegxnj2oBG/OpT2BigbVmqhKJ166FvuHqdp50sI
	peILOy2de/nrdxAr1WyiYuvYjMllQ6KK4RnULc2/5755obDkNlYJMnAW6Ho8LokQyQnKPYZYuZe
	JnkQiEcaz8mm4CGhBxCKY/jBBzJ7hAuOuiO7VMV0dv7gDwYw/m4fxk2R8DqIWhpbYkcQjDZvKWU
	sUJdd6FAwLZBXOADziQgSJ3PGpottAOohItSSzgEpcMfkJiSHt2Hiy1qkIdt5+pvLu6qGPO9JDT
	cSn8o0Rjp9MrTkxd/9Tk+g+iYCWN23KVPGQNOj+5MOAFHEYkT7vqadi1Lq1lrIHjRLCSCv59iug
	vj1k1G52UFDKGsOmozpDO3Bc1BYBBUF1mmlHlZQLzQNo2MwHzRirA82dVKDhSQISpiY7bte1MwW
	rN/amw1YrosT7CLlfFr2wGJtKwTDKWStGNjGljuvbWNrB
X-Received: by 2002:a05:6214:1310:b0:924:269b:7160 with SMTP id 6a1803df08f44-9245338a97amr121246406d6.38.1797618484282;
        Fri, 18 Dec 2026 10:28:04 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3846:c538:3783:4275])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92455fd4295sm40629796d6.21.2026.12.18.10.28.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 10:28:04 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvmet: pci-epf: bound the SGL segment walk
Date: Fri, 18 Dec 2026 13:28:03 -0500
Message-ID: <20261218182803.61372-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_102805_888755_A99BADBF 
X-CRM114-Status: GOOD (  14.63  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Stellman <astellman@stellman-greene.com>

A PCI host can send an SGL segment containing only a descriptor that
points back to the segment itself. The parser keeps fetching the same
segment with no limit. Limit the number of segments the parser can
process per command to one per byte of the controller's MDTS. Commands
with longer chains now fail with status 0x400e.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: store the limit in struct nvmet_pci_epf_ctrl, set from mdts in
nvmet_pci_epf_create_ctrl(), instead of a macro (Damien Le Moal).
v1: https://lore.kernel.org/r/20261216151918.84169-1-bugs@stellman-greene.com

Tested on nvme-7.5 aa83af9da4f6 in arm64 QEMU with KASAN, using a test
module that includes the pci-epf.c SGL parser and sets the limit itself:
a self-referencing segment ran past the module's 4096-fetch stop before
the patch and failed with 0x400e after. No PCI endpoint hardware.

A reproducer is available on request.

 drivers/nvme/target/pci-epf.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 8bc660937a92f..3f14ede33db22 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -180,6 +180,7 @@ struct nvmet_pci_epf_ctrl {
 	size_t				mps_mask;
 
 	unsigned int			mdts;
+	unsigned int			max_sgl_segments;
 
 	struct delayed_work		poll_cc;
 	struct delayed_work		poll_sqs;
@@ -1020,6 +1021,7 @@ static int nvmet_pci_epf_iod_parse_sgl_segments(struct nvmet_pci_epf_ctrl *ctrl,
 	struct nvme_sgl_desc seg = cmd->common.dptr.sgl;
 	struct nvme_sgl_desc *sgls = NULL;
 	int n = 0, i, nr_sgls;
+	unsigned int nr_segments = 0;
 	int ret;
 
 	/*
@@ -1033,6 +1035,12 @@ static int nvmet_pci_epf_iod_parse_sgl_segments(struct nvmet_pci_epf_ctrl *ctrl,
 	}
 
 	while (seg.length) {
+		if (++nr_segments > ctrl->max_sgl_segments) {
+			iod->status = NVME_SC_SGL_INVALID_COUNT |
+				NVME_STATUS_DNR;
+			return -EIO;
+		}
+
 		sgls = nvmet_pci_epf_get_sgl_segment(ctrl, &seg, &nr_sgls);
 		if (!sgls) {
 			iod->status = NVME_SC_INTERNAL | NVME_STATUS_DNR;
@@ -2038,6 +2046,8 @@ static int nvmet_pci_epf_create_ctrl(struct nvmet_pci_epf *nvme_epf,
 	mutex_init(&ctrl->irq_lock);
 	ctrl->nvme_epf = nvme_epf;
 	ctrl->mdts = nvme_epf->mdts_kb * SZ_1K;
+	/* Allow one SGL segment per byte of the maximum transfer. */
+	ctrl->max_sgl_segments = ctrl->mdts;
 	INIT_DELAYED_WORK(&ctrl->poll_cc, nvmet_pci_epf_poll_cc_work);
 	INIT_DELAYED_WORK(&ctrl->poll_sqs, nvmet_pci_epf_poll_sqs_work);
 
-- 
2.53.0

