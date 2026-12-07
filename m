Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44F4606A32F
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 10:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h/nQk+TL;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=RplCbK8i;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=LXUlLOuG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PuV9VsS0ed6f9dh+hkRHQh/FQZJE6N/rmal+fjumlTg=; b=h/nQk+TL24wUU+VXwC4LUGk3rq
	/SGCHdNms4cqFk7sLmg0/g1SvepYzOFF6EgThCJiRbaHb/RFCT+LPgsIksxvV4IlAcm7FddhqV6qV
	JWt/mSY6VWU3nyJ2UQizd/FNxT7I8cst0zhbQkHP+t7q84xrp9E83NXHFRxkfggghKGaEouzySJxD
	TRMWFArerLMi35vCdvwhCcWbiaqIKbdqnuyC28JZspYauvGxqxOU3KWnoJoAY3H35ihmVmWnjKsWl
	nUmoKZQKgqLiKCPhAnfS4hkHbI3VRhnx53vDCdAVSF1x2JIxT70p/b23TcCfjiGp7ddJyFs8NTS6d
	LaT8oRAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVqv-00000005E8h-4BoV;
	Mon, 07 Dec 2026 10:21:50 +0000
Received: from cluster-r.mailcontrol.com ([116.50.60.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVqr-00000005E7i-0jjI
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 10:21:48 +0000
Received: (from mailcontrol@localhost)
	by rly06r.srv.mailcontrol.com (MailControl) with ESMTP id 6B7ALgQr355206
	for linux-nvme@lists.infradead.org; Mon, 7 Dec 2026 10:21:42 GMT
Received: from rly06r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B7ALYhf354238
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Mon, 07 Dec 2026 10:21:42 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly06r.srv.mailcontrol.com (MailControl) id 6B7ALYA2354232
	for linux-nvme@lists.infradead.org; Mon, 7 Dec 2026 10:21:34 GMT
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by [10.82.0.116] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B7ALWWG353935
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Mon, 07 Dec 2026 10:21:34 +0000 (UTC)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so9740633eec.0
        for <linux-nvme@lists.infradead.org>; Mon, 07 Dec 2026 02:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796638892; x=1797243692; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PuV9VsS0ed6f9dh+hkRHQh/FQZJE6N/rmal+fjumlTg=;
        b=RplCbK8iHaEtGXXkhs35xVcYQ6T7RS3Nw6rz6TUBUgmyWk+SOIzAbNOFYf/1MNgWz8
         o7fpfrpJB40bTlXN4BdLtHnM3VPbuCZYxuezhZ9aBwbLF+LlYwJro8E32AI9mxpCt9Ii
         9ScZ0Ezu/62AFKd3z5q/Lboq5JhPCVbfvJJQw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638892; x=1797243692;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PuV9VsS0ed6f9dh+hkRHQh/FQZJE6N/rmal+fjumlTg=;
        b=XF1nkM4Qt1oPXdEmPPMh5gGviRw3PvTqcMN0ZWIeerTBN5v8qDJ/tjMvuqJx9Dw9oJ
         l1G+hEMPz1j4i43xrbWfBWIAp/CoAYc7x0PNoXUtRIv874AUKAYlA088OLN2T8k4SaLv
         LXJxHTaxRLguWzBaf5SvWdmrXA/e03Sq29bQuuDGVi9nh45N0EXuN5yosGJn0MB2M8mh
         A1kcSAm4XPOO8ZUp1QJ9s8CM85wFmKmg9r7oZebfXyd6KMhyAKdZ5et0RFG9BLc3ps+U
         IRdCVsC6sUMrjv8sKB0FYZCG+gVdCpawXH9HcISRFySrC4Qr4wdWZQgE3ICeLskWgxbs
         yy6Q==
X-Gm-Message-State: AB4q+uHUhSFFRKqQnpFDSj3obpTw4Ic7tr+dPbFghZ3zNfTrUdUBu5LS
	OUTuQW188Qchi9ddyFOosleNz5GDIXqgDvT/CC/A9P5KRhhGBUtSkXuX+ubNeYFTOZx93HsAdZu
	jAUrtZkPLUig9UB8UgQbOTprbTk19OomuRRsmd+xnyybAsAh7e+UjkRRGz3Qule/jfNw11bATk1
	3MePawKYVryvspdErbVWc=
X-Gm-Gg: AZFdTZeVDfGLtPHTwloW5MbNhgSf5aXQJ+dN0X4J4+cUvL0kPxZw/IvYrmeP+4AYhd2
	rqVdbvzObtFMF3bO2eVzjVxLSEFpb87XVqG5qpVlOEnkAhAmrEmu1uVQzIjEwnPyjUrq9mWMDby
	0otxaIJGBOy42cpl6SUyz7AtJ+9j/IcddNC4g52bsG7cwciFTTAL4HDIfiVLTX636i83y45RxLH
	FffTp8EiWWi4pnmaCUXdCOB+1e7Ac4za5iuF1/P2qbPbyt7YAAOgfmhpNKbns8khwJ5jDvUhtOo
	3LBI79poV/ANR0qXL9R7KnbYKt4tNvTNl/2vSX7L9pzDqohsjZgWpnMaCQyJOtnyv3u+eUpMA1e
	cHOZoS2HCjU+f6MbkiZlvtZL2IvjupqO1KH36gGIAKtUGLwGNZcg5GLolx2U8nFw=
X-Received: by 2002:a05:7301:a28:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38752126cb5mr10321224eec.19.1796638891882;
        Mon, 07 Dec 2026 02:21:31 -0800 (PST)
X-Received: by 2002:a05:7301:a28:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38752126cb5mr10321193eec.19.1796638891129;
        Mon, 07 Dec 2026 02:21:31 -0800 (PST)
Received: from [127.0.0.1] ([103.2.246.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm39036027eec.9.2026.12.07.02.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:21:30 -0800 (PST)
From: Kenta Akagi <kenta.akagi@linecorp.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: [PATCH v2 1/2] nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
Date: Mon,  7 Dec 2026 19:21:15 +0900
Message-ID: <20261207102116.70518-1-kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.51.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjYzODkwMjpGUEtleTEucHJpdjpVLy3c5hh1NdGZP19hr3hgEucGk1ZTH205cfLgc/R1E3qldjTFxYEOTu+3Rir7z3HIxojmZZw+rULJhxjM1h1FNdPYBx1Q/160I6m4rHsvO9ujvHBfsO5m0fLC7SEf87rfgm6uGxfSdaMaghPgERysuMRw85lJuBFPU+UCA9WZFHOsb7gA+V2WqV9QSiy8tQP0q6B2UwiCnlkrNkjCm5V5NUaCaYoy+wMMBpPEHC0H8KCxzC3Sk60RrxHJUK97Jbqt7Rcsm6p66oNOTQ5XTjATcadkUKdQ9T87u5xWHIabWQIvIzkmPEQeX27jl5kiS3P0a6PvLNk3MtgUeOMDQrdg
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 74.125.82.198
X-Mailcontrol-Refers-To: 6B7ALYhf354238
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:to:cc:subject:date:message-id:mime-version:content-transfer-encoding; s=fpkey82084-1; bh=PuV9VsS0ed6f9dh+hkRHQh/FQZJE6N/rmal+fjumlTg=; b=LXUlLOuGMLApRvmXMWX74Xxhu7aLEhXOBlAONn/FIR6K+OY6iJ7CmVCXo/LK7y6IGuWvLA2ocSB+yJaqFJfrm+uKvVbQ3ip5tqrOe8evrh9ak3ZCm0j+Q7vZvg3LfmdpPsW1svaqhrA28/yCsW38QiKBzI4HrEHhQO01lBvZ/cgoVSsoDKCbqdjqH13vCJDTEq1ns/R4FwlaDUhD+XVeLmRXa+UHbPzN8V3KK/x3oxmLbQ8c2yK1Bkqy9KgUKZoMTZxgMKIK6WfVaBVyxSPWTKOTy894TjnbJ2+v0aqYVafRASUjP5SRq3jzlM+/XISvbJTEJsG8wRpGBYy8er0meQ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_022146_164400_88AC6179 
X-CRM114-Status: GOOD (  16.78  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The constant is 0x400000, 4 MiB, but the comment next to it said 16M.
Use SZ_4M instead of a value and a comment that can drift out of sync
with each other.

The limit is unchanged at 4 MiB.

Cc: stable@vger.kernel.org
Link: http://patch.msgid.link/179013720383.9364.11263428288753603011@idkmanager.com
Suggested-by: Alfonso Kuen <gerencia@idkmanager.com>
Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
---
v1: https://lore.kernel.org/linux-nvme/CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com/
Changes from v1:
- Use SZ_4M based on review comments.
  - This is mostly a resend of Alfonso's work, except the include placement has
    been adjusted so it can be backported cleanly to v6.12 and earlier.
- Cc'ing stable for context on the subsequent commit.
---
 drivers/nvme/target/tcp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 8a2e0e056131..b649eb61cb7b 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -5,6 +5,7 @@
  */
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 #include <linux/module.h>
+#include <linux/sizes.h>
 #include <linux/init.h>
 #include <linux/jiffies.h>
 #include <linux/slab.h>
@@ -24,7 +25,7 @@
 #include "nvmet.h"
 
 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
-#define NVMET_TCP_MAXH2CDATA		0x400000 /* 16M arbitrary limit */
+#define NVMET_TCP_MAXH2CDATA		SZ_4M
 #define NVMET_TCP_BACKLOG 128
 
 static int param_store_val(const char *str, int *val, int min, int max)
-- 
2.51.2



