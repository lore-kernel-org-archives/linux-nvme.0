Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A14606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 13:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RsrinAKb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OR4QG2NP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pbZmnliq1TWEsEedFPC2uDER1UEujSEGN5vomKBlTWg=; b=RsrinAKbmh+umo
	pejApRC3pluebsTMlWdJZr5ZHiR284t/S3VPlRJKBleGVoIb8iWS/xmsci0njOr2HCkykg8TnUUGW
	zYl23aIzEQF0z7usyToPu4wmKWtl/EJnaiUPxGJmWm+jchBYHf9/Qh/aQIuKDbgib3ZVEGsCasUix
	nYxgJRVEfuhhYe7QK5Y076sI+3b6JJTvsWqAp0xGk71nxwceVBz0oa0YY4s5vqaZsC0Kp8UGPCoWY
	1fMpxC57k+/EoAog7Aodtn92ANOnDQOptFVF62m6bnE/2NaPO2LLyAvEGKafdni1ZPrZGk++AK2+9
	uadrhpN3Ub8IhTdhJAQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjze2-00000002a89-14He;
	Sat, 02 Jan 2027 13:59:42 +0000
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzdz-00000002a4W-1d0F
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 13:59:40 +0000
Received: by mail-pj2-x06.google.com with SMTP id d9443c01a7336-2f596e11047so35909215ad.0
        for <linux-nvme@lists.infradead.org>; Sat, 02 Jan 2027 05:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898378; x=1799503178; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbZmnliq1TWEsEedFPC2uDER1UEujSEGN5vomKBlTWg=;
        b=OR4QG2NPCGZf5pezr6e2PZJPmdOSk1E9GaUowBaFHXX8ONHBVd5NfWP4xYgXRw6VtO
         pPvlmijnkXNKFPn7BJyu2pTmb0BLz3iK4cNjFiGhxU2UGSzD63c5IUxMxhqs7j9sgMNa
         XEVkIAaecIUIYuX4bDvuQOFrqN9nMxln08kaZEkw0S0W4xpJPcje1EWL42UKe+mEkalV
         bht86IcYWOYE0Jw5PMdY5fQfWcFyNe0MS5ZY5uPNtcpHH9ahvO6WZ9st/UkgM0qZA/wy
         5f3HCnSDz78v259hM0MpZOHbR8yAv0PsgpOTM5IYRLaKrjN1qBycER5YXYjyHodeOcQU
         t7dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898378; x=1799503178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbZmnliq1TWEsEedFPC2uDER1UEujSEGN5vomKBlTWg=;
        b=yvtUlHLkbCbaylTr1j2bIxiF0Xvaz6uTeVFXSX90f+G1h/HRuOKtVnica4TW5ytDMg
         1vckj+4dBCckiFAGYzfqTOpKF1io9DCA1NTeff1r798SZnPasyz5c0ufSF0UQNTK6JFP
         gi/nx1+gGNlk2LF6X19L0tP0m/z4aWRy8LWh6n7yNXKeSjZTNlPHM8jgi2uz87tYZNKI
         p7LW0cs71N6XRqi2+eEGytc6paQt9rjR4h6zz3t9Lrex7oKvQviVJ5uXQQ4SPP6ITkwg
         Rv0VtXtGYY5Rji++3Yhsoha2rB2cypn6Tv6gCCe6nQ9S7kEpA4p0IhKkf8SaNiMI+P17
         4/1w==
X-Forwarded-Encrypted: i=1; AL+hErHsxFbqef7VLoCBaps8PnTjDV5Dqo2s5EAlM1izRPMQzNhZrlsl8dYO7DiSpNRtleRNKpNsvqQXsxmY@lists.infradead.org
X-Gm-Message-State: AB4q+uEADdTJtrCxp5G8EfUMhLzXIkCAkNqSPZX01vdaAj8paki4UPDW
	8iL8f38OYmZi9X68iWgpMgvEo7sKQEQhR6gAoKhLuxjQeLI/rCK79+83
X-Gm-Gg: AZFdTZcXvBflDGdjxk7EHnOoF0G7JB+LuIrGzSEyxR4oeTTOHp8Og8z5I9xzTr4/n5g
	AesxyHaIIl843q3xJREib1ZExEC+CNffbMMZ0c7Hcbz3tLZOXLJGfaAV0mogF1IRXvD3m0EKARN
	3Oz4dURPJRabpxPiKcpjBHWyrsM4dNj2cB7fQIwqy0M0I2QokVn3tgvoglTKn/SycSuZAQlNBgq
	pghDZpAtLEsQ4brc0ODgOpO61sW7urqEwP+niZYary3WE/xxWsaSYjdkWyKMnf9ntI9q69tpv2P
	uy3Lg5x2Hhr+zmOQnxOC5I8pJ4hYp99VjYtTGx4CAsPuHmAPK8g/I5jnwmjGeclKzkJXzfXdCTj
	ZxQWwU9EocwHjxXGR6KE7Ef5ZLlV5O4Sy8HPBLKPAYEnDpKsp+qQTNXBP77yjh1EyQtyEe4NdWf
	/XCM2hRQt61CtJ9zPKM0yuItzTNJMcayGm+JOSESGC5BMEbZWZGmiEqzM944qgSUC1jvRVSM0+v
	s6G5FX8VLM6eWN4Fx/8jGPzQvCBEmhgth1yrl9ssRsfBIkNm0uqYY19NJ59kYtVc3NjF5Q1HGbr
	7rp5UqEuQuycj6XTASEjGqt8snQiLD4Epo3FlG9CnpVerOacdpzUB1nguqWrpSSJ3ptYpY1VEDR
	ejff+jT9bergXIQ4mO+NqqSJyx/56Xw/Yd4PgUiQ794qBeQ3toOqIgOjsD+X2Z9IvDWk3j8iq77
	v/dWK5EGuhzwpnC6Xc2mwnKe+6xKSUPn0WkbDigBl8DPgJs0WNLxsO19HrcSkHS6M=
X-Received: by 2002:a05:6a00:3d0d:b0:8e0:a955:34ec with SMTP id d2e1a72fcca58-8f274d8aee3mr26601436b3a.44.1798898378438;
        Sat, 02 Jan 2027 05:59:38 -0800 (PST)
Received: from localhost.localdomain (111-242-183-85.dynamic-ip.hinet.net. [111.242.183.85])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm30779691b3a.21.2027.01.02.05.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:59:38 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	linux-nvme@lists.infradead.org,
	dennylin0707@gmail.com
Subject: [PATCH 4/5] nvmet: use SGLs for unchecked passthru I/O commands if possible
Date: Sat,  2 Jan 2027 13:59:19 +0000
Message-ID: <20270102135921.307144-5-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102135921.307144-1-dennylin0707@gmail.com>
References: <20270102135921.307144-1-dennylin0707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_055939_444863_B4929A98 
X-CRM114-Status: GOOD (  19.76  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The target does not check the data length of every passthru command.
PRPs do not tell the controller the size of the buffer, so a buffer that
is too short still makes it access memory beyond the buffer, or take the
second page for a PRP list.

Set NVME_REQ_USERCMD for the I/O commands that are not checked, as the
ioctl path does.  nvme-pci then uses SGLs if the controller supports
them, which lets the controller check the length itself.  This does not
help if the host sends no buffer at all.

Do not do this for all I/O commands.  Linux hosts send a Dataset
Management buffer that is longer than the transfer, and a controller may
reject that when it is described by an SGL.

Fixes: c1fef73f793b ("nvmet: add passthru code to process commands")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/nvme/target/nvmet.h    | 1 +
 drivers/nvme/target/passthru.c | 8 +++++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 174d6e2aa283..c4c44156a504 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -506,6 +506,7 @@ struct nvmet_req {
 			struct request		*rq;
 			struct work_struct      work;
 			bool			use_workqueue;
+			bool			use_sgl;
 		} p;
 #ifdef CONFIG_BLK_DEV_ZONED
 		struct {
diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index 37dd14ee0986..0c13415aa97c 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -364,8 +364,10 @@ static u16 nvmet_passthru_check_io(struct nvmet_req *req, struct nvme_ns *ns)
 	case nvme_cmd_write:
 	case nvme_cmd_compare:
 	case nvme_cmd_zone_append:
-		if (!ns->head->lba_shift)
+		if (!ns->head->lba_shift) {
+			req->p.use_sgl = true;
 			return NVME_SC_SUCCESS;
+		}
 		return nvmet_passthru_check_rw(req, ns);
 	case nvme_cmd_dsm:
 		len = ((u64)le32_to_cpu(cmd->dsm.nr) + 1) *
@@ -380,6 +382,7 @@ static u16 nvmet_passthru_check_io(struct nvmet_req *req, struct nvme_ns *ns)
 		len = ((u64)le32_to_cpu(cmd->imr.numd) + 1) << 2;
 		return nvmet_passthru_check_len(req, len);
 	default:
+		req->p.use_sgl = true;
 		return NVME_SC_SUCCESS;
 	}
 }
@@ -449,6 +452,8 @@ static void nvmet_passthru_execute_cmd(struct nvmet_req *req)
 	cmd->common.metadata = 0;
 	cmd->common.dptr.prp1 = 0;
 	cmd->common.dptr.prp2 = 0;
+	if (req->p.use_sgl)
+		nvme_req(rq)->flags |= NVME_REQ_USERCMD;
 
 	if (timeout)
 		rq->timeout = timeout;
@@ -534,6 +539,7 @@ static u16 nvmet_setup_passthru_command(struct nvmet_req *req, bool use_wq)
 		return NVME_SC_INTERNAL | NVME_STATUS_DNR;
 
 	req->p.use_workqueue = use_wq;
+	req->p.use_sgl = false;
 	req->execute = nvmet_passthru_execute_cmd;
 	return NVME_SC_SUCCESS;
 }
-- 
2.43.0


