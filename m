Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75F4606A31D
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 03:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZuADuGuG;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=A0qwtCSv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RxrN8AU5yjcJpVLha3mv8N6rIjJBmYpfVbdLSCj0sYM=; b=ZuADuGuGGdLDcSUYwx3mQRk1Zy
	zpslg2EqLUonlPQJo1/1Uo9WPi3TQhrwAuQchJMxMSLa3Z9xQjqpIJNfq1KHj5OIFTM2sc4rzntIn
	yiaqdKIiT4POBK/mHZ5/mGivK5i6R3kdATvoD+YemH/8hXDnxDDh6jocUuc9OE+cz0sKvMyO+Rj4/
	zfS23/J6nrrNusiMy3H+wE0JIhcJnIg0DPXS3P6GpYnZJnS73dP4lVV/WiVpPG95pQOz3XL1zS+6d
	X55EGH3FERKdD/+YgLyyFYKfyOoe/vZBUI7nFbXo1rJXN+vZFMrqy8gdrUFWzjcVjnQ/TXKgW+j72
	VuhfEDVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDiv-00000002OOm-45cW;
	Sat, 12 Dec 2026 03:24:38 +0000
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDis-00000002OMy-1WVn
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 03:24:35 +0000
Received: by mail-qv1-xf2d.google.com with SMTP id 6a1803df08f44-9213f004a14so20231536d6.3
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 19:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797045873; x=1797650673; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxrN8AU5yjcJpVLha3mv8N6rIjJBmYpfVbdLSCj0sYM=;
        b=A0qwtCSvNGWUqd27Lnf+dfPGidJSvxoWGUuocCz3NlD3DgZOcFg5ZAt+6tPTley+mK
         xaurfGyG87vGGuKlSjMvVjfI2lfnsp4vt16ijRuhacTHmm9tc9641EnacYl5+/82INvp
         XL6dlIHg54+v3v3X1xzpCuBa+McUuHZuoG63/L3L9eI7ctyk0lPp01vKE63FXU8V8BzB
         IFJSQDXQ6nl9wVRAnrbno+zojhvrXaGWNFUyYvR/I2WHWWjkjfWLITDKKdCV5BGwShy+
         ts8xGvPJutCrHPs1EnpBYxrxiMlt+oV2nyrUBMdWXG69jdsT/iKFaxTjZ9ZO0DENyrmu
         pyKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045873; x=1797650673;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxrN8AU5yjcJpVLha3mv8N6rIjJBmYpfVbdLSCj0sYM=;
        b=qK8PJzOvr/jsMOdnGcGZCiSvngLFJeWCfF2QjX1CFLBx1b2iCOHv/3AT0X+DKyODOt
         weZrhgxip3T9+2QGMwl51tUc320JBuPC8vEObymiJhLMRX3QmfoIdrUuEgsVMTcBpB89
         6SIl69AMinH70GTkYfAvohL2XODdiv97cWSl/PMTxFEzeHO8o7DKZwtZ8UJqmswnbMpo
         9Amax8O2pmgpQjAmybYCvLBxnZhljTP5uQ8dHsFpa5zGoMmNOSYn23bde6+n8yN9jJj5
         vSixa7RuA1FxADus3o/6ah3Q6PSFeJL6XJOaW4ZusfQEdzSK97fFxcUe8AsBiH8bf/Z2
         G5Ww==
X-Forwarded-Encrypted: i=1; AL+hErGNh1KFM/hd55q/mjXcnAm0EL9GaxDv9XMRpk/v30wSl4PjNz1H7sob+ufydTVm30l1V1VsorvSFW2U@lists.infradead.org
X-Gm-Message-State: AB4q+uG/inisO2qYXlVNvvK7q6gGdPT9kXnTX4TQq1m5KfDWGZuYWhlO
	cxn6/oFKSQSbpJJWU+bJMEHWKNa/TzW2P5tJbibEpxmAMfE3QmX5Y66Qua1OkE1vRvQ=
X-Gm-Gg: AZFdTZcNWD7HmMAmJpSzZuKQMyf8Gyeu3krKtx0du27+jdvuo6XXgGLh7qyzE2kJIe3
	Sf51OXP8e5VTvjrPHfX9usQmFr6Uv70aWH8YtDayrCUjSHOQyFDgzN4Zte1ifOYjL4bWR9hTiAP
	4xRQVX91qkpC/+d2M6AkKTaq0avBmZCBDXtJFVkEn0bb7oymoiepqxFJXWbaxHVG71QmHgaGvVu
	1pXMwi6lc7t9Bcuw3Vt09YvSAT+T+MLPRTen63ZGMLYO56cyOSoJPsQiVnPmOq27eNeFbKsIVv0
	2zhsj8fdHsur8MTYX63++G4qXYReBnH6r8GNhtl1KxrQAtbLwZ50FWAoYe7ZgQtZGuwTwza2Sw0
	E2Op9eDj7K/cNDRl847kdL8zrT8WnmY99MbUSEHOWp0YV5KYG81SGorl9T1srZKtBM/lhhLqeGX
	LM72Koiv0Q14yr+gbghxwfRl9stiTAkBCCJnvo3dUjuD7J69XSg+p3dgAYyDGcXqqcwA0u/S+b8
	uibXMXjpcOVdEGk2pKbXNJolhSFByATFVah0FUVNE2d84XPR6U5vb2OMbdht2l81f5rdqVYnPh5
	58KFistde8zIWXP/Z/wkIB7qFI8CBranR4wAIqxobvX33oGktUN8A6LZhDRaIEvGc5ctK/aFxwq
	yFw==
X-Received: by 2002:a05:6214:2301:b0:923:ef3e:b08e with SMTP id 6a1803df08f44-923ef3eb095mr44363356d6.44.1797045873022;
        Fri, 11 Dec 2026 19:24:33 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eaa31csm35878186d6.19.2026.12.11.19.24.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 19:24:32 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: require authentication before property get
Date: Fri, 11 Dec 2026 22:24:32 -0500
Message-ID: <20261212032432.8938-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_192434_421580_43AB5320 
X-CRM114-Status: GOOD (  10.01  )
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

nvmet_execute_prop_set() checks whether the admin queue has
authenticated, but nvmet_execute_prop_get() doesn't. In testing, a host
was able to read CAP on a controller that required authentication
without authenticating first. Add the same authentication check to
nvmet_execute_prop_get().

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN: an
unauthenticated CAP Get returned success before the fix and
Authentication Required after.

A reproducer is available on request.

 drivers/nvme/target/fabrics-cmd.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nvme/target/fabrics-cmd.c b/drivers/nvme/target/fabrics-cmd.c
index 35d8c2abfcaf..8f381dc0fe59 100644
--- a/drivers/nvme/target/fabrics-cmd.c
+++ b/drivers/nvme/target/fabrics-cmd.c
@@ -47,6 +47,10 @@ static void nvmet_execute_prop_get(struct nvmet_req *req)
 
 	if (!nvmet_check_transfer_len(req, 0))
 		return;
+	if (!nvmet_check_auth_status(req)) {
+		nvmet_req_complete(req, NVME_SC_AUTH_REQUIRED | NVME_STATUS_DNR);
+		return;
+	}
 
 	if (req->cmd->prop_get.attrib & 1) {
 		switch (le32_to_cpu(req->cmd->prop_get.offset)) {
-- 
2.53.0


