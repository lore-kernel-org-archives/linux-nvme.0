Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10885606A323
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 08:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kbL1IYJS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQb32mOp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vmJWefwwk3cPTvbLoMqfFwHZykYk0DLbXTDfErJK9ZY=; b=kbL1IYJSnLuFgu
	DEjpe7405PMj0BhPq+VS+drVbTqW4OaZ3cTW2p6gvZ/SPRsIEfauQGWB+6uoCtH8Y42fvaJ6kAJI2
	eoLCV6PHe0te3On/Os8XQDSAgIpHI1qI9ew8qD5+0DMa46AiIYqxhq1FHELRmai2FnC2LCUEcYUjG
	7mw3q+MbOy5s98nCasjmw8ow48F9v4zElDV/b/6mStmUauvGd0B/fEjMNTj+btwKVwmdKX5lI+fvV
	stctJCTv+8stRI+aLYLF4cWqfgr+dZmv+lRT7QlH+ONNTkNxpyedxVJtAinHf8MgC1XljmIEhOE8Q
	cG4+dScdYQBhFe5caBWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzp-0000000H9G7-2hov;
	Sat, 26 Dec 2026 08:19:21 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzh-0000000H99l-0xmJ
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:16 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1668773a12.0
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 00:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273152; x=1798877952; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vmJWefwwk3cPTvbLoMqfFwHZykYk0DLbXTDfErJK9ZY=;
        b=zQb32mOpMYHofeWI/9yqq3mAOpuTApoH/3TiutcJcFS9W0FZBHePK6Tlj+fLFxevff
         XmunV3rzWcwOufqR0/V0N49EYKVtXzTBjcAqnU+NzzyXLDJzUfQlMjLbnxU31neFxViU
         awXs4zfTRQw78oyzxhnnSISogcggibDkInCq/3mmIrqh8oOGf04O4OI2hKdI3tPn14jA
         tkmQ191s0Wx8zvxGD7fdWoSX9OPc7hqSv4+LF1WUf4zrUJXKhD33uF3t4m09kWhamruF
         jeHbXG79D0gbFVYCEdJR5QS/282fbvWZUp0taLaO32PJSq0ZxZ1kZBg+Zou25hbrMUED
         NwLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273152; x=1798877952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vmJWefwwk3cPTvbLoMqfFwHZykYk0DLbXTDfErJK9ZY=;
        b=mnvhCrsN9HddpSVKyo1oF5ut8B0ZP0bQ3079JaWAF4cr1hLebv60ryhvhmMXW2tMQ0
         ydrRlSUdJbaGQRUPL4DMFFgPuQ0IRrHdiUUMOI/76Ur/t+ztg20DR4xoI5Bu+8RpBb6p
         p5nxGKtP2KDcP3BPsQJ8+BidXn36GzmEUtRtD70L4O/UuTwy4G2UbOhN7niG23lKR5HA
         pYZh97fJ4J15Ds0uQfhM/93vNz9rhHGMN02sQMClNHz2baJyz4r5S0vcSmOVf5uNFB2G
         jb51XUAv3OHPu6nKCcjDbuxZJXcTh43GxXBT0cbfAeYC53eBMRF8I7uJZI4qqFFQn9wh
         dwWg==
X-Gm-Message-State: AB4q+uHX8ps+5wopy8DcdGY8xYFUNoNxTrCnQep4Jlus/nzfzwQsmzjv
	FwEPQd6Y/rCfaYI+gT38izthxIgHRXg2HTCaaJewj+NLhBNKMhwa9xbM
X-Gm-Gg: AZFdTZeXqWRgK79OupvwJv8NYUgvYBQnRLaF2WmHkFOOna2PCgmeOsSLHIie7i9VF7m
	cWE/VSJTBpYU4gw/VmwoJOAIrBLMgIi+0koNhM/dru2Pe6N69olrHgNCHGvYBWBHFpPfqAzkBfa
	PTUs1/Z9Uf+a5+oac7I8iDZshwIoa67qoNaHUEUuW+oc/4FnfQXdhyS5u7ByQZ3t23jFb1Mq65z
	riwITgvPekY51f+BaH9ZXL3+8PgeGzGvSrAKyKHvXOHM5NqVougMwss9+67LbNvnrMWwIaBz4in
	LHvm26BThn2VrQ/4Q4XgX+WUxJY8fFPCAtXCopP+7j7H7hbMfX6iOF+4a57C7TA+JXw0x6F3XA9
	+CtXUuEVWQUi0NA1OTX0G8KmS3gYE98fnOQWozWTJu9Rb5eT57nE4oVumyF1Z6SSsEPzw0x0Zr7
	mUGKU+mQLq3K/yfzovhdsuU6ao5oQqRFMQvkk8Xp9zCzIiszgVGjNNR1A5pgPcnTE3jNv+6xjFo
	6R4yR98e2QZ1nCQLT4Ru9Pr2K4G1JdylOgEcCfi4YJ/fd2nV2NT2lN4BOFYYeGCLw8hy10Q9dNx
	bN17ZrSOX/tEdyVnn4kk7OLcC67Bq4Pw1APLkgIiFNZOAYSOTu+VqrotDWET6TKv8Bk=
X-Received: by 2002:a05:6a20:a105:b0:42f:772d:ebb2 with SMTP id adf61e73a8af0-430dd31dffcmr13689977637.13.1798273152190;
        Sat, 26 Dec 2026 00:19:12 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535a5sm16041386a12.18.2026.12.26.00.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:11 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] nvmet: pci-epf: release DMA channels on epc_init() error
Date: Sat, 26 Dec 2026 15:19:03 +0700
Message-Id: <20261226081903.125079-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261226081903.125079-1-congnt264@gmail.com>
References: <20261226081903.125079-1-congnt264@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_001914_018485_EE26C084 
X-CRM114-Status: UNSURE (   8.92  )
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

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/nvme/target/pci-epf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index fd5343caabd4..26a12d4dd667 100644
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


