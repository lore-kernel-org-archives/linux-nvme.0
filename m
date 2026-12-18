Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56602606A32E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 18:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MbPNJM82;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eKdp50j/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rhzT4bzl+0yDLs77swBPPfy1+iEEZ+UCd9glMzQZ3nE=; b=MbPNJM82D1Qa0/0+ktha/a2x9A
	XfM970EfEEYeKsBBsP69Q9Os1MspkK4Ww1mxJFxx2y11kLlsL28EmdcvUApvd3ZKeGSbJ3Tia1Mue
	nOlpCVN+XKHHer8kljlMOTaAA+5c+ipu16qIT2HP9gkzaI5WJhZm4twt5xAwVlY2DJnpsiqlRDWMc
	JM9Od2Ensh94Sixh31hNmkxLPT80CvieXztSGyxv2vgQC2ogFIgp0lkXy9e/zaHdCXx/Xja2xIFUf
	pfV6vl/iq4JHf9HjMp1AYByaVmEXAoSPNixBhwmCb+d8GvXBzcrfceabRhm9udwkXhCK1cf1hvIMq
	j63x5wGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecga-00000003Np1-1Sfe;
	Fri, 18 Dec 2026 18:28:08 +0000
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecgW-00000003Nlu-1nGY
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 18:28:05 +0000
Received: by mail-qt1-x82a.google.com with SMTP id d75a77b69052e-56026665960so28816501cf.2
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 10:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797618482; x=1798223282; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rhzT4bzl+0yDLs77swBPPfy1+iEEZ+UCd9glMzQZ3nE=;
        b=eKdp50j/lY8AiZjfjdmazwOwd6IH7plGxCXZis4Tbjc7V7gXTM3lFv06AYqGH9XQK/
         pnHvaFBPzZfcDW4lkhZIm5mpBvXlwFz8a08auMmyeyRvuWrWVD9XC+bKQ7PmMNYSHryY
         KHW3u6ZfUDX6aOcOLl5l5wTvNW8ejmMhRnQ1WMO0fD9rfxA8buOGqjdJmt+0edpL7hbf
         lfm40wFw/ks+Yuh2KM+KEX+wnfj6NXaqq+320HKX/wK6FjidLJRPZOOcZVJMlbvCVNN0
         golpuboWk11XgrIHM1wTcMz/kQJgPMuZTMbmcuPIaXAf3/7H0Y81aBsAP4GsP3IlsX23
         uxxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618482; x=1798223282;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhzT4bzl+0yDLs77swBPPfy1+iEEZ+UCd9glMzQZ3nE=;
        b=cEXyQz3BSd0JGvGItU7rKjcbD+FyZUWwfTDSmTWs7EWAKqnwOeXDZKZsE9MvJzzvou
         pnQMYz4F2GV9pTGS901mI7fcn+QuIl14oHxva8pF9WYy87T8XuJhKAjMEGMUUAHUzda2
         nd16phtr5p7BmLefUo/UPj3SRZcRbaD2QHOsK3fucvZiAvdZH6dNGMqpUneLxv4NNwy5
         q07VNZ3rx2AuSwSIoWHysUqJGG11wllLGEzVx8iMAIAKxXHYfLf3q3MUnrdEkrqV6ux4
         NxYwMFDlwt73LUqrzl+ag8DDbnK0TqW5LExPJdJZarmChlHTyQN+cCQcLAo1ZTCwOL+A
         0bMQ==
X-Forwarded-Encrypted: i=1; AL+hErF4Jo09E7UnrVfyqvGUQ3zU2v3MZXSTKYMsg3vWhKyNnteWbuWCAvq1z6J6TgzyvGKPYeMBkHi9qLHf@lists.infradead.org
X-Gm-Message-State: AB4q+uH59zWh5jcw5VdT0xQDNtqgGzFoTt/nlFLTEMOGV21TTBbjiBEC
	W5c33UdwT/ZzBqkBlH8YY335pHy5ueaHKnZnyIu+EeJFAH42pTT7jq161XYHSJC70AI=
X-Gm-Gg: AZFdTZcmNyPMXB5wyWk7lBM++h/WcI3no/WmWv5aJmP3cvjrQXcTwicwUjBI04RyNqq
	iSoy4kTVReOcfeR+Xb133PWHa39dEA6SBUb8RTkeV2OGgW/Gjtf3Nv5RyZEKMkdjJ2Jmpg7Vbwh
	k+nC4AgIq/oEzfexephmCJhhkq953G16UGcReM2wONRAGVaORbgsCp3oqHGbF7T+VCQBM7sNVqT
	VndgeXSI19YwrsAlwJuV6IVrKm9zHL1WB86wmfn1kBpCmqLN9sSkxDX9slDNmuHQhIjoPUDtFk2
	d5KSquAWP+6w4lWTEqHK1TR0XqLUbvFE3Dz9y+STyVoOK7KQ/JRoDEltpOkVth2fpRY9NWpzJMK
	NtWYACkOvPaOO9BmFt8kE3Q3LPaTPmBrbE5DBs0d1texswt5akW8S23c9eRXVMGwlSUAgbl6BuC
	gjW8YRPmf6ilNM1wf/nTWv2shdQLD5sL5flIt2Xf1/WAh2Wyx4P4UPSwhONC+3qd4bCu6BgqQt2
	7gynSn8jQAzhfKKYo/DR8yicvCabXOWqZfl52WCuR30QpyCgkKnF7/WEn5SiKvYthKaKttTbwPx
	o9ZUjB60qfH59FGu1dvCrzn1OHUNJKVQNoIZetk7BM9EW6iZwC74tMa9Suljd4KBxmH9qWX7lOm
	iJ3YqIFWAtQkr5JXVhEX3vg7ef7aVwaqwQyQSdfyQtdeA
X-Received: by 2002:a05:622a:1a9d:b0:560:2217:32e4 with SMTP id d75a77b69052e-5605082684fmr102798871cf.0.1797618482445;
        Fri, 18 Dec 2026 10:28:02 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3846:c538:3783:4275])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d190fsm76062586d6.9.2026.12.18.10.28.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 10:28:02 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvmet: pci-epf: complete commands on the SQ's bound CQ
Date: Fri, 18 Dec 2026 13:28:01 -0500
Message-ID: <20261218182801.61350-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_102804_513910_D2BABA78 
X-CRM114-Status: GOOD (  13.43  )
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

The endpoint records which CQ an SQ is bound to but uses the SQ ID to
select the CQ when allocating an IOD. If SQ 2 is bound to CQ 1, the IOD
ends up on CQ 2 instead of CQ 1. Use the CQ bound to the SQ when
allocating the IOD.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 94ee8708c91f ("nvmet: support completion queue sharing")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
v2: use sq->nvme_sq.cq->qid as Damien Le Moal asked; Christoph's
Reviewed-by from v1 kept.
v1: https://lore.kernel.org/r/20261216151916.84147-1-bugs@stellman-greene.com

Built pci-epf.o with W=1 for arm64 on nvme-7.5 aa83af9da4f6, with and
without the patch, with no warnings. A userspace test of pci-epf.c showed
an SQ created on CQ 1 completing on CQ 2 before the patch and on CQ 1
after.

A reproducer is available on request.

 drivers/nvme/target/pci-epf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 8bc660937a92f..d876d28bd3258 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -664,7 +664,7 @@ nvmet_pci_epf_alloc_iod(struct nvmet_pci_epf_queue *sq)
 	iod->req.port = ctrl->port;
 	iod->ctrl = ctrl;
 	iod->sq = sq;
-	iod->cq = &ctrl->cq[sq->qid];
+	iod->cq = &ctrl->cq[sq->nvme_sq.cq->qid];
 	INIT_LIST_HEAD(&iod->link);
 	iod->dma_dir = DMA_NONE;
 	INIT_WORK(&iod->work, nvmet_pci_epf_exec_iod_work);

