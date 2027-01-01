Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6F7606A683
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 14:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ppbjjUbX;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A0m7MwVZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aK8yEzYlR7O6qq/OaGAT/elz9lG9e3rsWLq+B6OPbdA=; b=ppbjjUbX1wEPJ7SckOu060C/sv
	rNtuigW1yr9n8t1OP0dlaEsYxhHHclOYxdy0hAp/kJIfm7Ki8BY6ETRP+aSwHV62wGOwzlrfhkqOv
	K26OUaJTuAPefk+59lG6H4Fk+f48hHO8WT1RAQMn+TRv8YtC1G20d0yW0rvu+kgv2BHkZ60BN3w1i
	YpWFn0Y1LKOC/bp1z74MtcPNs4AWlL1WAfpZsJVI2S8DkA/DZwTxaCskqgZBnPaTDYxhBwo1SwjiI
	rFtYbttO0gYlR2dLVUSAcryIY4ITo/2yRrsdOm7ipty0A35per4NVrsbJ09QkyOxs/VWAB2EYUuWT
	8+OgCMAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjdaG-00000001Z27-1Mxj;
	Fri, 01 Jan 2027 14:26:20 +0000
Received: from out-43.mta1.migadu.com ([2001:41d0:203:375::2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjdaB-00000001Z0g-1XCT
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 14:26:18 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=bISE9OHC/lQZQ8IlWThOa2MyvF8EeuqOpUa2JO4fREw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798813571; v=1; x=1799418371;
 b=A0m7MwVZJ3908uLJFgWdj+4ERpZRKNo7hDsa8PDcLsaxxMlDFT2MjOphgULB1ocOt2FM8NBV
 RRaca2BPKxOqBrbxSPKlv1kNaa1A5IQ2pXIT4FgZcaNhpfy+8MP160iTsgBw1HwKAQiu35Rd/D+
 PD5GOphrRTbprSJ86i5xzo7w=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id fd42f959a1fc589f;
	Fri, 01 Jan 2027 14:26:10 +0000
X-Mizu-Trace-ID: fd42f959a1fc589f
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: hare@kernel.org,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: sreeraj.kurup@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: [PATCH] nvmet: trace the Set Features Save bit correctly
Date: Fri,  1 Jan 2027 14:25:07 +0000
Message-ID: <20270101142508.3237-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_062616_954364_B64FDD64 
X-CRM114-Status: UNSURE (   8.94  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Save (SV) bit of the Set Features command is bit 31 of
CDW10. However, nvmet_trace_admin_set_features() currently
masks byte 3 with 0x8, which checks reserved bit 27 instead.

Use 0x80 to extract the correct SV bit.

Fixes: 8d84f9de69ca ("nvmet: add set feature tracing support")
Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
 drivers/nvme/target/trace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/trace.c b/drivers/nvme/target/trace.c
index 6dbc7036f2e4..5f83825be51f 100644
--- a/drivers/nvme/target/trace.c
+++ b/drivers/nvme/target/trace.c
@@ -54,7 +54,7 @@ static const char *nvmet_trace_admin_set_features(struct trace_seq *p,
 {
 	const char *ret = trace_seq_buffer_ptr(p);
 	u8 fid = cdw10[0];
-	u8 sv = cdw10[3] & 0x8;
+	u8 sv = cdw10[3] & 0x80;
 	u32 cdw11 = get_unaligned_le32(cdw10 + 4);
 
 	trace_seq_printf(p, "fid=0x%x, sv=0x%x, cdw11=0x%x", fid, sv, cdw11);
-- 
2.55.0


