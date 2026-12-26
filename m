Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B1A606A320
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 09:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uiUx4MF3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvhtiTX7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2P81/798KY/C88LQ74BdFB2An86G+v0h5ZzhZM2tusM=; b=uiUx4MF343JGNS
	O825Z/E1nQSroy5WBMjS1jMMsB1MPHhrImbCIyjBn/niduW1DjFixiVSDYP4P8bmhdxbNyTUVhrCU
	r01wTXVo4/n3jAyQLbLF+Gtt2sYnghqXov+oWb/BAfBjzzH8ZHDUsm5u0vnup27Wc20YEHjlXcF/g
	og0cfupP/n/6h47vuwi0U/A9K4q38lZvyuKbBkLfonoWKS5OC4woxtFFY0YMPwUCwSbzDrsV04P+P
	CxJ5vSomeIblnoxpszenyPocRJDOaftpIVHSyOvxM5w8xUpYqOfOZejYCaGRF92Imqi7Aj8IJYNV8
	5jIaZ1mL7GBzi4VMALmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNpd-0000000HFci-3URR;
	Sat, 26 Dec 2026 09:12:53 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNpa-0000000HFc4-0lc2
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 09:12:51 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-cc751eddf25so2828821a12.3
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 01:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276369; x=1798881169; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2P81/798KY/C88LQ74BdFB2An86G+v0h5ZzhZM2tusM=;
        b=MvhtiTX79a3n9zDHwxcQAFlXg831WzFPj9B1QooVaj9zC3mysONt0hdpBTQlwc6dgx
         uZk9vzpKfg5bxZg+oAtSYvuROPoPWokD8RRCCBAAZHBMs5FObQhkPvj8dW+1P0s+KPUC
         MOHBdH+xMt/evNSLPPC28gjZqJEvwNGlILowEtnaNuBnhKRRs7kr7INWSe7HSjd3JF8g
         XuRixA+zTXWwbBcCKmClhKNG8gllTV7sNyWx6gNC6cgERBT4W5z10UuBnY3/yTIZz/Pt
         nvts0Wq19tOpjmrhgqu0q/C5U+b4lXHGCJITTKRs640695gmLhZwi84to+YZw/b1mCCz
         Cv4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276369; x=1798881169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2P81/798KY/C88LQ74BdFB2An86G+v0h5ZzhZM2tusM=;
        b=n45+Xfomvr5U8OGqjdz48hRAzGP4c0N3ndgeESnmXjyVuoiaEfpM5vukEPLwX0dJOl
         kVE8HnRBd/WagDUXi4wcLkCpfZ/Ik1UN/iOB9ieq4Z6IilLEsGK1R8sErjpL3i6MfHCO
         TVqfJ/+aAYwZZWxOWuhypR7fh6rq3z9vTBJXXOzHzkqlZ1AwuMoJMXo8Vcb5ufJZvuv/
         VY+b4ohqbtoTVBYRYB4BJFOTrM4kjdT0WOUDBAKnOZBsXkjnS+VpDbkgNO4vrDw2TAUg
         56vc3rLZFzRY9ZRTQS1AZdksYfjTL4YhxgcW0+hc7tAKHYK2wAdThyjf4n96D9TCnD0j
         0kXQ==
X-Gm-Message-State: AB4q+uHX9SbrzOUDUQ9gte/vTKz2Fr97EgsL2YS7ar+IA1+5Sa69DNcl
	6/+GUszHb7G9tl3CzhfqkPEVvXSDh0N6Dw6QYVa8OWvUZ1a7Zw7uQ+3N
X-Gm-Gg: AZFdTZe+sILF06VMXaQzUvUJwMHWLH3VRUzVU//+jFl9Iyl23HASqR7KWccd9OxYhHF
	FD21canlZ6gmXLMO+x6YLJm3IFdXTHOc0ZB8Dz8RI2jY0PJwYqkLBY+sx52sw57NBDCy19yp3s1
	CUPrPhltGPOtKgur2GmCHUm/Snmba24aCzUJndoJ1MuFAx5+8x0AImz9Rx5bAsL5vIkAxYKJRiW
	caE6Niu2vPrLBGVbqXUmgN/8eJw5ih8+UNEEL1lRZ3cgBNRqWs1lk+tpRlV87vY3qpNsr8il3HQ
	2GupemuBJcZsgxg/F9h4pcbsTnJhe9qm3ZsgXukdutNyEr1WbNrhexHeEToL7ZyULX9S/viY/NY
	/8hPJhFmbp42MJEDNxgrfLrw7kWPHBuiz71+d5PImvte+ZxNAyUUnOSpazu1l3pIv1OHeq2x0Cj
	AtmIUkncyFSfWKgVNqCXc1oDszuML+6l0N/Ry0Audob+s9lhMBVZcNjVCeUGZM4MZs5Try83hoG
	nrddU61LL9zLdCF+k4ZQ+EDfbl9GsCuziiNH1iXmFvhbBxwfFz9XuNmoUj2oOuqjFrQpHpu1vp/
	hBMVWx42aUl/cWUpcTt0ifESdSxWe6IMhxZbPaQgHr8TWXi3swjAiGHOrU8iaRdlJSk=
X-Received: by 2002:a05:6a00:9514:b0:8e3:f90a:7b86 with SMTP id d2e1a72fcca58-8f274dca52bmr10402059b3a.24.1798276369231;
        Sat, 26 Dec 2026 01:12:49 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987c5sm15910213b3a.6.2026.12.26.01.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:12:48 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] nvmet: pci-epf: release DMA channels on epc_init() error
Date: Sat, 26 Dec 2026 16:12:40 +0700
Message-Id: <20261226091240.245016-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261226091240.245016-1-congnt264@gmail.com>
References: <20261226091240.245016-1-congnt264@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_011250_360581_6F3F3D36 
X-CRM114-Status: UNSURE (   9.45  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_pci_epf_epc_init() calls nvmet_pci_epf_init_dma() before writing
the PCI header, setting BAR 0, and initializing IRQs. If any of those
fail, the error path destroys the controller without calling
nvmet_pci_epf_deinit_dma(), leaking the RX and TX DMA channels.

Call nvmet_pci_epf_deinit_dma() on the error path in
nvmet_pci_epf_epc_init().

Fixes: 511b3b644e28 ("nvmet: pci-epf: move DMA initialization to EPC init callback")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Fix Fixes: tag to cite 511b3b644e28 instead of 0faa0fe6f90e.

 drivers/nvme/target/pci-epf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 32ef690ab78b..71d343cbf56d 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -2369,6 +2369,7 @@ static int nvmet_pci_epf_epc_init(struct pci_epf *epf)
 	nvmet_pci_epf_clear_bar(nvme_epf);
 out_destroy_ctrl:
 	nvmet_pci_epf_destroy_ctrl(&nvme_epf->ctrl);
+	nvmet_pci_epf_deinit_dma(nvme_epf);
 	return ret;
 }
 
-- 
2.25.1


