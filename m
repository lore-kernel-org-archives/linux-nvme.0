Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182CA606A680
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 03:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rafNiWVW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mr1tko5E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d1neiWmDE35up+j8dmPW+BNTury3qRiyC/vb9/heNSI=; b=rafNiWVWSzY/h0
	25zvcPS6aVtgTnDDFZOitVe4+ZmKiroNRQikOkJllhSP1zH+vbaakjG55KexgP0X2Go+YMDviPV85
	TkzChz40rBPvA+lefZ/WBLundPVSG2y6hrJdqUprOYyTtUMZ10g9zyQYPrsRz0qpUn3n0pK1Ns0Zs
	mIK20ptYm/bCKGNGOxufW1Y2sWHXBJjQE3Cx9rDUcFiUWZHVAF0mFV90TM/Isx/EA1wWohU0njPVj
	ztoJ2x91i/jDdfECE2Hb+0V09ckD8ZXkbLhrStuDgLQELIlQYx59qW2+QSP3KUAahbtZJnZdgo/X9
	y1LPkuvBpzfUu3Umh+lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaqQ-0000000A4Xl-280G;
	Wed, 02 Dec 2026 03:17:22 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaqN-0000000A4WS-3K41
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 03:17:21 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-49412eb1474so8402529f8f.3
        for <linux-nvme@lists.infradead.org>; Tue, 01 Dec 2026 19:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181438; x=1796786238; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d1neiWmDE35up+j8dmPW+BNTury3qRiyC/vb9/heNSI=;
        b=mr1tko5EtDl/hhx9ObAQdew2JIGnedYnc2ldwsdJoeqaJJkucVTUVx2YUm3LHbsp3I
         VJHbExcBmRm90E8Om6RxfG4ppQHYONe64FdRkG8q8lj4hbyz1IZh7UJxIXJmjZMvs0zs
         YO2dUb1BNoZPvMYQCuiKumquZFCYswuXMp5bhBuDuIMLQtej4xIXa1+H4GyaHT5xettY
         qpFwuUhejIToC9slpQN9ZA1VGTzRV647ITcZ1QpS2HsohPWdbF3bOz2WxAKPAPrHkgxa
         bWeiO9SnURKeJYixDRas83YmqpeV4fKIskVKHFapUykDNo186GjezcNn2wtfCQGOzxHs
         Rk1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181438; x=1796786238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d1neiWmDE35up+j8dmPW+BNTury3qRiyC/vb9/heNSI=;
        b=Xg1JTBhTSYyzXHAsTLMMgGVlIWv8v5TfjGfBFR/+fl5GoOIc2LsLWLZUXsUfgJmh6b
         DQ5I9Mg+9uFZUYo0yAHMXkDi3aPGlStO3OU9G9b1K1jT3KFG+HZ/4BQyedzAeqL+VlRQ
         y5BotapJ4eaojKl65dD4euMRyjW0iHvqPROjKPiGnQQEhsLUJyo4LGuEib400uQnDMYj
         z0veSCHm3ggwPxpVduDWNiOcSJ1tNHeukoOfqAWR4KlbnZu69/UNsa3Jwn9RKCaiBNZs
         oTNr+21dkRhi7Cl9QKuJHhMRt03uUVPak3kUtMqqLyXRzLH8vE+MO2lwUxmt3x1C9XjB
         BMEg==
X-Forwarded-Encrypted: i=1; AL+hErFx0AtndQkiwAW44VefxuTimRmtD6qsPw694eTj07Ib/Av0RTyw63nzeiSZgMvAWPD8G6la0GAsCklO@lists.infradead.org
X-Gm-Message-State: APuU4Z94L51ky5TihWH8SFZ6MsYHiL61S5pVASeH+Kq3bc0AEBq+6sOk
	ewyeNcMJGEhsj3+hcB93EmGU1JAERp0UvYkw9rmqaLevTN3dB1R17WX4
X-Gm-Gg: AZFdTZcp5GoMOvptHpZsswvHvidVwTKBT+Y1BEh9fsTLT1rFrmqEgF/vpyReMoez751
	a1ybMdPK9K7fZpQG910AcRkGFfwL9MbnRDvUlKVwkMmwFmV+YvXZQ91L8xTK7XBl2J7xM+Xd627
	K6FgdQYkDrCC6lhTW0LA4kNmd6MdrWHCvei0yzMMn0CmPGqeSJ1NqrFS/hvpSXTqTR+IjhbDM62
	allMb9RT/ccA2Ll8bjQvG6AV1kGonRQ2+lylY6399y5SGfshi3FP4Iez08dDDntwjWLPmFm1zYN
	3MVT8/QdTeFCuXoYq6HDCbQgQ4HjOhg3DYcBxk4imZybOU//oalaxsTdM1sHy0I1nohdRe9NoEz
	22tqgZ9oAxBvD3Ry4FNfimZxf3ioFQZP2EkYGj9416wcobYO+oN28HQWfpxIVphr8qyU4Sx8y1f
	6iRnlSiV2ej3RMfYnsVM6F2N5Qx5y4wSACQ9UBEpmO22MmJ7Ne1wY51mA+VG0Zc0rmAakVxhE8l
	vX1W9RGHEayMNon6KPnTm8S5vAnOOQW5OCxP4yhy7WeUrdpeJ1uUrTV1jwctN2VNIw7w2j0EFmB
	OOs7IFn6rmN9tULMwQo11EQeh1jWzjcWRhHGGJAgfuDqFtYpxkp55DvVXdw=
X-Received: by 2002:a05:6000:2893:b0:494:6f49:246d with SMTP id ffacd0b85a97d-4abb47b24e7mr75505531f8f.24.1796181437874;
        Tue, 01 Dec 2026 19:17:17 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:16 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org
Subject: [RFC PATCH v2 09/13] nvme: Check the DSM range buffer against PAGE_SIZE_MIN
Date: Wed,  2 Dec 2026 03:16:30 +0000
Message-ID: <20261202031647.1690622-10-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_191719_879068_06EE6D37 
X-CRM114-Status: GOOD (  14.11  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

The BUILD_BUG_ON() in nvme_init_ctrl() verifies that the discard page
can hold NVME_DSM_MAX_RANGES DSM ranges. PAGE_SIZE is not a compile-time
constant with arm64 boot-time page size selection, so compare against
PAGE_SIZE_MIN, the smallest page size that can be in use.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/nvme/host/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f43582e5f6c4..8cf78eff9cff 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -5295,7 +5295,7 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
 	ctrl->io_timeout = NVME_IO_TIMEOUT;
 
 	BUILD_BUG_ON(NVME_DSM_MAX_RANGES * sizeof(struct nvme_dsm_range) >
-			PAGE_SIZE);
+			PAGE_SIZE_MIN);
 	ctrl->discard_page = alloc_page(GFP_KERNEL | __GFP_ZERO);
 	if (!ctrl->discard_page) {
 		ret = -ENOMEM;

