Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A91606A329
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i6E+oE0Q;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tvj32tUH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HdzMoJSQt4MQYXglbI6SEyd9yOkf2hsKbmF5UryBHZ8=; b=i6E+oE0QDpdMsNScbAMrfJt6Uq
	MxD2liKbOkUa0myD3SXh3c+m8woQqqpmXH7XCHh1cgBH4PPvFAfiabrxXmlquiR7UDuptifOMHQ5l
	y5HVUATmAUeB2eOmHlzv2PJIVAyEeWkDVbHp8++72N1mDABjIaYqlMnqcrVZuBu0NIQG1qFzCxP1l
	R9EeYm/Rc7u38LXOcrKCEGBFDOZWqqztfZ69lmfPc/3zlthbLzVlqSvKzC10qgvsJSCUDtilgcFIs
	GmHQNkgR/KDAbkNqqLSmEwOoml1Rg0ljDJqwO8fQ5UIXIGItx7k2TR+Z6cw1Wm4k1qa2IDrcY4IDg
	EUytPHSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqmn-0000000EAWJ-44qR;
	Wed, 16 Dec 2026 15:19:21 +0000
Received: from mail-qv1-xf30.google.com ([2607:f8b0:4864:20::f30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqmh-0000000EAUm-0fsT
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:19:16 +0000
Received: by mail-qv1-xf30.google.com with SMTP id 6a1803df08f44-923d573f6cbso12572476d6.3
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434353; x=1798039153; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HdzMoJSQt4MQYXglbI6SEyd9yOkf2hsKbmF5UryBHZ8=;
        b=Tvj32tUH3ELuM7bevonz2B0f26p5+4i2IEsEUMOX6uEOSoeZ72P/gXBupaeMk18k2D
         7EjTAhlwuuLL/5YuI8i6+Dvw4EmhIsdwR9ZqTyRXuN1j7hqPFeBjZTw+u4FSRTJwzuXV
         R1od3ToO0FqFKzvAExchykXJcoTHscuNsFTdg/lPxuF1kybUwu4hbZAqDuajimiGwc+4
         ZPpDEybrAduKtgI4eHAeb40G0NoANCdqeE6YIUhrLTzfCG35S8RwExEfNhuDLbF/tGUY
         HngTqZF1HuQsoKEKNVIJnja0wHbEM1ULakA3E5gSTV/z9yUmn4gOCO19MLpBQ0C4mUV7
         mL4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434353; x=1798039153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HdzMoJSQt4MQYXglbI6SEyd9yOkf2hsKbmF5UryBHZ8=;
        b=npyG3gD6zsnK724Stlh/oAtChE++RtDhui1UIGjjUDu4eUsDrJbvoB5A2M90/21ppL
         s8P14Ia+ky6Ri9jtTvowRJvjyxzYgtzDxP40B324yEJlMAHaBAUtWexQNFMjBrwpfLGT
         Xk45O1LFm1ZRRmw2NHo3YMDxemcRgkHfUcapCZtsxDHAqCMMXtLEZDQE0MQK4tao4TBU
         yK/H0fIs3roYq8k+bWzSLc4775tj2Znd4j1qZiUbLZSuTd9fYkedQZZVfqcEivin/EeG
         4roH0cFIVyboZ3g54HrhLQIp8Ea5iYHuZEuCsp7A3CehpJC+CYbXN/gMOFPCSNon47nG
         5cMQ==
X-Forwarded-Encrypted: i=1; AL+hErGB0GTJ2w0uQ7Ge40gvMbyTpuhlyAijf1KWm5tNyoltFWLBRWNX81Lthl+8qbpyKGDBSeKG6w0BC9H0@lists.infradead.org
X-Gm-Message-State: AB4q+uGJGqY9TOb2BHY96rIKN4hc6eakCKtbXpAlWg+mMjorDMpaFHeg
	aKkTNgGUu4xCBmTZJ9UkDobINszjIqQaT3FJGf50pUnxgCjWzehSx5HoFNYiSjfQJts=
X-Gm-Gg: AZFdTZdP51ww82GJNI3Iaf4+t2Gzg9mJHnKX/L+oOeFsO9PYfx/GD436yD6q1c+Wak6
	vSfgZNUPA8U/p+c3Dcknce9EFceX+zkfe0kNOHh2Yln/fLbQnrv1OlFGDUbkg/z5pVSF4OTHGOS
	qGTTtL2ltyxlybVucSFoD4Uh0BdmBdUVTKfNf4Dol/Tw0t185Uw9AB2MMmwpMX6QyC11MjBo3ax
	qGD6VqzmNlx5lBdiwzeQPqv146g45yXl7z4/I6YmqyQPewliMRo7EavL6MHlpEdQd3eJv9kIkTr
	KAIqd8tXJjyhS+C3KDD7a1M0HsC0chk9JA0Pn39pyDh+3fNLK4i1YrMXNgY+QbqA0F8/ILw7Pad
	k3vWSPjXPPJaL8Z45V45s+c7uUzjVRYwmmmc03vlp0LhsFsjhOQDG9fscktjrGh7GJcAhgoT1mt
	UrEiLBe0GsvCjiC0C1HHfYwYM//ea9imumtMaCCRavDOj1E55irOsCTCWGbH31KYtepec4Su1if
	+zC+Oj1va4WZIC0LyEpc4TDo/r2tDDp2xK4ew6i6TEXnCCz0s5XNV4IqQXjHB+nAcz5Q5yHBeGC
	0ABFiFyURs+BwpdivS5CWWxnjOYvm5BpDf24VMBboIc2yT038EZxONs28N+oeM9iGMFqvBn/WtX
	hoGmcKddLcGM4ryqu/ZpVDQ==
X-Received: by 2002:a05:6214:3289:b0:921:c67e:e36d with SMTP id 6a1803df08f44-924367eb2fcmr45308876d6.50.1797434353425;
        Wed, 16 Dec 2026 07:19:13 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa9f0sm20945376d6.20.2026.12.16.07.19.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:19:13 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] nvmet-tcp: calculate receive data digest per H2CData PDU
Date: Wed, 16 Dec 2026 10:19:11 -0500
Message-ID: <20261216151912.84124-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_071915_211924_61FCBF7A 
X-CRM114-Status: GOOD (  14.55  )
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

The receive path calculates the data digest using the entire command
buffer instead of the data in the H2CData PDU. In testing, an 8 KiB
write split into two 4 KiB PDUs failed the first digest check and closed
the connection. Calculate the CRC over just the data in the received
PDU.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: ed0691cf5514 ("nvmet-tcp: fix regression in data_digest calculation")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with both patches on nvme-7.5 c39d0347ad6e in arm64 QEMU with
KASAN, port inline_data_size 4096.

A reproducer is available on request.

 drivers/nvme/target/tcp.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 4757122617c5..fbadafcb2fb8 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -496,21 +496,27 @@ static int nvmet_tcp_map_data(struct nvmet_tcp_cmd *cmd)
 	return NVME_SC_INTERNAL;
 }
 
-static void nvmet_tcp_calc_ddgst(struct nvmet_tcp_cmd *cmd)
+static void nvmet_tcp_calc_ddgst(struct nvmet_tcp_cmd *cmd, size_t offset,
+				 size_t total_len)
 {
-	size_t total_len = cmd->req.transfer_len;
 	struct scatterlist *sg = cmd->req.sg;
 	u32 crc = ~0;
 
+	while (offset >= sg->length) {
+		offset -= sg->length;
+		sg = sg_next(sg);
+	}
+
 	while (total_len) {
-		size_t len = min_t(size_t, total_len, sg->length);
+		size_t len = min_t(size_t, total_len, sg->length - offset);
 
 		/*
 		 * Note that the scatterlist does not contain any highmem pages,
 		 * as it was allocated by sgl_alloc() with GFP_KERNEL.
 		 */
-		crc = crc32c(crc, sg_virt(sg), len);
+		crc = crc32c(crc, sg_virt(sg) + offset, len);
 		total_len -= len;
+		offset = 0;
 		sg = sg_next(sg);
 	}
 	cmd->exp_ddgst = cpu_to_le32(~crc);
@@ -540,7 +546,7 @@ static void nvmet_setup_c2h_data_pdu(struct nvmet_tcp_cmd *cmd)
 
 	if (queue->data_digest) {
 		pdu->hdr.flags |= NVME_TCP_F_DDGST;
-		nvmet_tcp_calc_ddgst(cmd);
+		nvmet_tcp_calc_ddgst(cmd, 0, cmd->req.transfer_len);
 	}
 
 	if (cmd->queue->hdr_digest) {
@@ -1302,7 +1308,8 @@ static void nvmet_tcp_prep_recv_ddgst(struct nvmet_tcp_cmd *cmd)
 {
 	struct nvmet_tcp_queue *queue = cmd->queue;
 
-	nvmet_tcp_calc_ddgst(cmd);
+	nvmet_tcp_calc_ddgst(cmd, cmd->rbytes_done - cmd->pdu_len,
+			     cmd->pdu_len);
 	queue->offset = 0;
 	queue->left = NVME_TCP_DIGEST_LENGTH;
 	queue->rcv_state = NVMET_TCP_RECV_DDGST;
-- 
2.53.0


