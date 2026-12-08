Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C02606A32D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 16:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0YhbH4hp;
	dkim=pass (1024-bit key, unprotected) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=TS425c3Q;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=Q5B5T1BQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LpPB1S9l81dvDWwVeG8m58m8x1lJaj88ZPc3OKwsoFQ=; b=0YhbH4hpne9U/xBNFyTQPB9TMd
	ysmZ6INzozIYTunMkDb1Y+NFyrrcjm/vXGXFhki0Bn2/LNuujDe0q6Zxb8lrvEwI8+/wn04bocidV
	J1MQHriIEAwIxJGDdB2MOD8yZi4Uhs5ZOFOkh3vuhzLWF+G7696D4Si+ZeUlHXnA+quW6uYOyb/UW
	2/IWEh8VfvFQonUZSfjhNcohQWIak59Ppspz7KfaAR2YRUr/Qy0lB5nfEH2tx+vWbLuODddM0O1Zu
	t8ZKCqzUA4idf+3RGjrhoQlg68K0fWKEcZ7l6/sFSZDlb+X/ZfYm7E2OCOTjWCqO8rC0LKpvDtMq3
	C5zWKdww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayM1-00000009hCH-4AIJ;
	Tue, 08 Dec 2026 16:47:49 +0000
Received: from cluster-r.mailcontrol.com ([116.50.60.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayLt-00000009hAd-0GmH
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 16:47:48 +0000
Received: (from mailcontrol@localhost)
	by rly05r.srv.mailcontrol.com (MailControl) with ESMTP id 6B8GlZwH3925058
	for linux-nvme@lists.infradead.org; Tue, 8 Dec 2026 16:47:35 GMT
Received: from rly05r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8GlRmZ3924310
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Tue, 08 Dec 2026 16:47:35 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly05r.srv.mailcontrol.com (MailControl) id 6B8GlRXI3924307
	for linux-nvme@lists.infradead.org; Tue, 8 Dec 2026 16:47:27 GMT
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by [10.82.0.115] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8GlP4m3924225
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Tue, 08 Dec 2026 16:47:27 +0000 (UTC)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387568f8f14so4862117eec.1
        for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 08:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796748445; x=1797353245; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpPB1S9l81dvDWwVeG8m58m8x1lJaj88ZPc3OKwsoFQ=;
        b=TS425c3QOzLQeSDy8tIo2e1vh4A5CO2NFRu9xOxt8HXpSyP1nEc74N8mp645fbz66t
         Hlm7LgHC3vO0WkpgdpFBsAI/EUT7OqFK+sGMJpS+PVvJYXFvBrpUvOgiB9+y4PxpFccf
         hRoT0p8wjaJiAfkSgcWoqPEi1tckC840x9CJU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748445; x=1797353245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpPB1S9l81dvDWwVeG8m58m8x1lJaj88ZPc3OKwsoFQ=;
        b=0fwwA96WDoVViHDyDSas0oFf40LQR8QogNvR/fp7pFmaq+Hal+mbfdQaHQOVX5puq4
         gwLLymBF/TY15R2kF939sS3EFK0/8s3BKwGbx80/k7yTA66oIa+mPxVrdQkgDgwXIT/i
         fQBBGD9IAKX5Vah+9KFrVMfkB3TgEhomzDl+LbYNWsW5O4SMJjNl9irZTZrBWr7TC/XB
         mzUZaCYi/8Erewia196TrUDOVwqOBdvWLggv/+AKJrXybDMDdqfhtJU9upb6b7mPHhZk
         iv7OV3HSouJK9RHCs11wNXep2jS53z2rP5+ATEsVVinffJsj++KC/tDc8iMOVK0rzgmw
         lCcQ==
X-Gm-Message-State: APuU4Z9zrY1EjQYhFAhgpnYkHhvM+UxL7WgjFoWswrCq5bW/XrUn1r2R
	dPhpndche7y3kr8XDQWO7235Iu9qTubYFxcVJ7J2nzEpLkZIEKeIMd71SNpjLCPuHHak9TwtDF8
	NsRdvY9yhw/7lXMpEIA164on9HPxDeJjr/Y5SrJykNmcFM6ExyFcmLGV3wrhrswFyPo1BoXzlWs
	mGyW3WgrMR49VmpXzC0HA=
X-Gm-Gg: AZFdTZdKeSnH66/dQo1abZS3nYhVt9o0os3SFB5mE+Nqr93Og8BIEwKpYlwsGzj5WD1
	51s277np6r9l5InX3ySQD/8H/+2n8hfp9xSHI1o0mbyLuwAffnOU9qaYsjOO534H16Z8sPGNqFa
	+ZAvE7+eOo+Badyi8EiY5zgSEEdEloyf4E9YbeICdVa4dszrND/tdewIqlUSOR18ae/CZTqT5Je
	5KhDTg6eRtdZKqZwbUBUMNphfjPLBHKyfhHy/rB/7R7GXk0j1Rhf+g/UM84uUE30FXJNvmf3fuL
	JIgQ17K7l1ugNWyj6ABe95J1mYe1VcwnNStKtgIRkW2sR81KCQws+2kf4OzTzSihJj4Gdo9yMrR
	7leh9rH7OWlSccyBOD7shTel4qj2X7ssIds8W/TnOmkc6DveIZp2jSFZTN2zduHw=
X-Received: by 2002:a05:701a:845a:20b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1b5d70e16c8mr14562338c88.16.1796748444742;
        Tue, 08 Dec 2026 08:47:24 -0800 (PST)
X-Received: by 2002:a05:701a:845a:20b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1b5d70e16c8mr14562299c88.16.1796748443878;
        Tue, 08 Dec 2026 08:47:23 -0800 (PST)
Received: from [127.0.0.1] ([103.2.246.231])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm43770170c88.15.2026.12.08.08.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:47:23 -0800 (PST)
From: Kenta Akagi <kenta.akagi@linecorp.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: [PATCH v3 1/2] nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
Date: Wed,  9 Dec 2026 01:47:12 +0900
Message-ID: <20261208164713.9536-1-kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5Njc0ODQ1NTpGUEtleTEucHJpdjq0V+RgB8UnXeYu1G18CEDzgQZHGeBjT/utRXOKJdZDQCc2wLvc9daRK49eKa1rECOD6NoyIe1TAwudRlabJx/c0pfNQAhn+kqWkUJEB1dGpP/+YOPgxrKggjZEDspzSKuPLY2d3zI2y7iL3ZYo001gVdksBrd0Ox1n5mg7eo8MFFNyv3lV+yupBnmKCnECT869auk1/alG2vNtwBClyNJbkc1t3vUKpQVe40k+Y6f0r68SXMDEJR78zGgyTxuKiHUOgt9t99XwKh7/bTcPX8k+R6IcnA287FL5x3CwNSIpuBRP4OX+yfaN2liqq9NykzM6A/HaH4sCrtn+8nj2MLxc
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 74.125.82.198
X-Mailcontrol-Refers-To: 6B8GlRmZ3924310
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:to:cc:subject:date:message-id:mime-version:content-transfer-encoding; s=fpkey82084-1; bh=LpPB1S9l81dvDWwVeG8m58m8x1lJaj88ZPc3OKwsoFQ=; b=Q5B5T1BQElHgpv4MShTF0GXVbdgmvvwURtXfZwja2IIfPFkwA+yUCdB8kv5kiAn75zfi/3tmQ9CMFR0lvVXzrw85w1KyAGAfBif33oBcicy2Xc2I8aEUM8wbxttwSEy3KyH/cFcmHhAB4vNAhRU9W0UCVU0d0pGUVt3BDciCwLUHPacrA+dSGpm1ZyIDT+d9BS+e/OPYiNJY4nhGdLZNlxOdnfeGglEc15h0dFkW0yMn/dvj0U5XeM2lkP/cYpMW94bcax1Zl/RzFR7wtAb3PM6344f8jjWDgrcIL37ejPKmPLfquCXM5EjldVh1D86oXcSH6oqlX5RhRPHLFbVkmQ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_084742_156268_4143E291 
X-CRM114-Status: GOOD (  17.28  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
---
v2: https://lore.kernel.org/linux-nvme/20261207102116.70518-1-kenta.akagi@linecorp.com/
Changes from v2:
- keep the "arbitrary limit" part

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
index 8a2e0e056131..3a6ac459c583 100644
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
+#define NVMET_TCP_MAXH2CDATA		SZ_4M /* arbitrary limit */
 #define NVMET_TCP_BACKLOG 128
 
 static int param_store_val(const char *str, int *val, int min, int max)
-- 
2.56.1



