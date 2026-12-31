Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27307606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 15:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hdu7wn5B;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=achPPQSE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/pSuKICTWN/r5yIBOHJeDn6KPAOaKOAJxVKHFCKDiD0=; b=hdu7wn5Bp3rfTXN/OV/VFK9wIR
	IW+t0Jzh98gvtwKu3ZR/ZnkgvfKNgvS1KVlt1Lrr2OO1EmJZ0TrP253IG88Omsk09R9kqNBTVQuUL
	Nm1b/8jJZd2qLRliBkSsbO+AyDTdaYLQxhd7wg9nJ8qFOfzX0A0aMlggkayW7Is0lfNCRz/2yWG2z
	RGDCKBCZx1ifPJVEo9ljkp/7pxqJl0qu5Ng8DfnVOrNhbnB85NGYsk8eAducsllGyexGwpMPgj7fU
	BeVgWd6d6XZ8lxOkfaj3lCdlzabzxqdeshwMF00NWNZ19OU4YWCDFy7UE0vWyKIpc1rZ6LfNV/GLP
	D74M2DDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHeP-00000000ERR-3tGL;
	Thu, 31 Dec 2026 15:01:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHeO-00000000ERE-2h5C
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 15:01:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1BF954010D;
	Thu, 31 Dec 2026 15:01:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798729268;
	b=x37CxQAzWsMFZt4Tgf0vXu06IC0KkfgG5RrDZ4/vnI5dZfCNAwnC2GT8Pae116KW2w2i
	 k/wIGoZP1K8O3UXowztt4w56JNqTHum3ltOYWJ0Zz3dW1jnMeEzQqu/Qcq+KUBP3hspeq
	 QPsQnNBD7/KTwaHOVW4xpkfrfdZoiAD3lU7HNz3W9uGXA0KGr3g0FNKOpBknV+kvY3ze3
	 t/eNHCF8O+pasKUIWHl5l4N8hmHPUms4Dopc4J5BoTVyn2PauT80PkEnoT32lHRV5G25d
	 YW1cUWuL0DJ1X9MTB4BVrXK37ez2PEalR73OVhNbgOJUVM2z0sqfR3lK7kZpInxZkJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798729268;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/pSuKICTWN/r5yIBOHJeDn6KPAOaKOAJxVKHFCKDiD0=;
	b=20YzFvNbXxhPDWzSHBRI47l+aFg+fDJof3Wk9AtF0IjwL5yypnvpqFgEntxt76M+maED
	 YBl23aKmjOw+htLXJ321KD15kRqav0Lax1FbYAkCqEDc1FYGUFMHXkoWC9Jv9q0me3FEi
	 kf6J7gXZMKwPSeGz2PuZpvnvL9SasxslTzPCTMe28W4h0sB6hw/e5iBLFOGuRhdZC7CiD
	 IHCoqa/2u+gmP7rPgHrANyLIhDabAh59VUGH9qB5BnOvhEOsLI//m6mcGDa7E5rK0ifl6
	 FOuHFGSm9VtgHiDjRdfVF+MrXheYt9TbS2y9zNRsgPE8x5hd7QmML3+j8aem7yMPfLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 864D71F000DA;
	Thu, 31 Dec 2026 15:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798729267;
	bh=/pSuKICTWN/r5yIBOHJeDn6KPAOaKOAJxVKHFCKDiD0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=achPPQSECBaQpctQTKgrH6QOLo2e94mDn0huP+EIWpx10ocayXviblxDjg6Btk7EU
	 6L1vteO0lxlfQPOufsyIDixaxNPliJXf7hXzkXSecV6Y9UbHipMWRWxodIebUMkvlc
	 QOyqhdVaGYOmq/LmshMVEPy9LMVkxqrIUEeiroQawY03khqK2nJHUzZby9aCrem4dU
	 TNy/dlGGirL7DSTO1FwrLKZ1L6lfP9suXOxlPc9aN8scMIXVbgWBgDcMu+evVcKkuW
	 mMgRRWoWSm1+PGMYB9jtAQvEhQ5j4vNQVgOjSN+MgwLIHga2JgvKBSBiTh/C1QbwQh
	 sgv/GttptnnSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E1B2458ECE;
	Thu, 31 Dec 2026 15:01:06 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 16:01:02 +0100
Subject: [PATCH] nvme-pci: skip counting DMA-BUF segments when PRPs are
 certain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-perf-nvme-dmabuf-skip-sgl-count-v1-1-ffdc2fc3a6cb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAC1uNmsC/yWNQQ6CMBBFr0Jm7UTaRo1exbiYlilUpTQdICaEu
 9vq8r38vL+BcA4scGs2yLwGCVMsoA4NuIFizxi6wqBbfVbaKEycPcZ1ZOxGsotHeYWE0r/RTUu
 ckS4nMtZ759srlErK7MPn93B//FkW+2Q312xdWBJGmym6oap6oMyxWtj3L7CTEuOhAAAA
X-Change-ID: 20261231-perf-nvme-dmabuf-skip-sgl-count-a75a3bffcf09
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798729265; l=2074;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=rKi/UZwzrapI5TCsiLV/n3g8C9MP1smus+mlbCdRZvo=;
 b=GBQJuTRsEPKQIWQ2gA4AWUlhfdlSGNOp4uLEjN5Hz0sYBPPvAquk/K795nJusDb/T46Vl8g/0
 lKv6r+5MnpeDaMb7vofnyh7zFPxky2Wo1GXzQNk22dja1D5ceRmlbHI
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: peder.bergan@gmail.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peder Bergan <peder.bergan@gmail.com>

Counting DMA-BUF segments requires walking past every segment
before the request offset. The average segment size cannot exceed
the payload, even rounded up.

When SGLs are optional, use PRPs directly if the threshold is
zero or exceeds the payload. Read the threshold once.

I ran io_uring fixed reads into a fragmented 64 MiB udmabuf on
QEMU NVMe under x86-64 KVM. At the default 32 KiB threshold,
median paired time for a 4 KiB read at a buffer offset of 63 MiB
fell by 34% across ten boot pairs. At offset zero it changed by
less than 1%.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
OpenAI Codex assisted with coding and testing.
---
 drivers/nvme/host/pci.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index ab4ed0ac23a7fa..60a33193630354 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -1363,10 +1363,14 @@ err_free:
 static blk_status_t nvme_rq_setup_dmabuf(struct request *req,
 		struct nvme_queue *nvmeq, enum nvme_use_sgl use_sgl)
 {
+	unsigned int threshold = READ_ONCE(sgl_threshold);
 	unsigned int entries;
 	size_t avg_seg;
 
-	if (use_sgl == SGL_UNSUPPORTED)
+	/* The average segment size cannot exceed the payload size. */
+	if (use_sgl == SGL_UNSUPPORTED ||
+	    (use_sgl == SGL_SUPPORTED &&
+	     (!threshold || blk_rq_payload_bytes(req) < threshold)))
 		return nvme_rq_setup_dmabuf_map(req, nvmeq);
 
 	entries = nvme_pci_dmabuf_sgl_nents(req);
@@ -1376,7 +1380,7 @@ static blk_status_t nvme_rq_setup_dmabuf(struct request *req,
 
 	avg_seg = entries ?
 		DIV_ROUND_UP(blk_rq_payload_bytes(req), entries) : 0;
-	if (sgl_threshold && avg_seg >= sgl_threshold)
+	if (avg_seg >= threshold)
 		return nvme_rq_setup_dmabuf_sgl(req, nvmeq, entries);
 
 	return nvme_rq_setup_dmabuf_map(req, nvmeq);

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-perf-nvme-dmabuf-skip-sgl-count-a75a3bffcf09

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>



