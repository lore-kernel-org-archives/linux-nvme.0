Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C748E606A32F
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 19:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fldu2grT;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LVP8Rxga
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MispOkKk6alsVJPAtU+W7GmvfL19Z2+kjMJwfjwU46c=; b=Fldu2grTGt5vw/lk+vnBYiesER
	IxZeKE9wq1KuREEmufpluogqRoZvKDQcg3z1jP6EsApt6dbyPcYE2MincxTTihB3zHa28ZNzgHHqZ
	TWv/0nAM/wiUFCQa2d1FaYL+kURzesxqsTya2pd9aJpZuN4/a8f6iMLBgIImrqlCc/vbquzmlluF4
	NY2yUtow0wS+HhujyWWzrQGWoIBTCMk/4LWGLzJWwgZIJTwgMr9lV3VkxJYkLXf9OuGrZjy1ORDcP
	gJM8BFu8LF9qHoonFrin6XqwbvvaXrRwyQhdl7AFDeyVRW/7wYOSQRg8IHH5WTqWuwqzvAmRHkEtV
	+rpRGjrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpub-0000000CclK-2k5p;
	Wed, 02 Dec 2026 19:22:41 +0000
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpuY-0000000CckI-3MYS
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 19:22:40 +0000
Received: by mail-qt1-x82f.google.com with SMTP id d75a77b69052e-55d360ca878so113649801cf.2
        for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 11:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796239357; x=1796844157; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MispOkKk6alsVJPAtU+W7GmvfL19Z2+kjMJwfjwU46c=;
        b=LVP8Rxga/tkX69m+3AOfpGo/5wFGHH1Al2ZCbP60whBPQEeYT+UOD79cdGMCU9W1Ri
         B+Ig6NYCvUFk8kmFCZoLmS/CCWdf4gxS2ZdTHHj/fpw2wC6tQEguWPcRVS18jBhgMbR6
         0pNxxIuolamGR3QMbBhWKiAeIUBO/NYrfJfpVaaUe30rkK9Iu3lCFaGIx/z3dsilxuH0
         E4mA6Akn9OtrJm3dfcLzSbcsy3NvJ43E5uZvGuGpKKU/ypo9PQpyxuPI4GsND8IXMdnK
         NITNJP1ASnn+JRg+YXJfuPGpD/xBSHA55pCHmZ3fqMAgqxhklQV+7X9oWRrksBboQoQW
         OnOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239357; x=1796844157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MispOkKk6alsVJPAtU+W7GmvfL19Z2+kjMJwfjwU46c=;
        b=yoLB/hHbqrdYVwT83Bolbs7WgxfChcGTJKRE9T0+3eaxpQJClVgsXueX/2TzDi+Tgp
         g4q88m0V34Qh3hbg36SMWRsyD1dgOjnK6moBfxgEMBm4tX/fedAFxxBX5Oi5ZRTY1Rpd
         8GO0xOPvouXLwwIEpq7yixAqUr0t0SxQgRtdeJUxvpE3vp5TgDgFCsnicXPyDeR7Xy9e
         EAJlvnIBJaTDklYvkRnOwZf6+wOaPCSCfQ+PoKwhuGukWVbs8DOK58LtMgiSh0mFrM3b
         SLs017bDo70EiTdp3cnULBzPP7Q49CEfK1RnrBZar1QwkyphcVHE6kHwHbI6U8eT5YQB
         cTIQ==
X-Forwarded-Encrypted: i=1; AL+hErHKvd0eTPo0hDnGVK9PAzSqaRnEFOsplWjm4dMF4xiDfV3gWC301D3pc2qfYTp8rQoq8fMkH2yvmo3a@lists.infradead.org
X-Gm-Message-State: APuU4Z9g4c7sk7SfCkY3XEb+iifT3NIjbwCcrzpAVpMFx8q2NmLkiboW
	BAxlTncVWRP6vGSbsX8m2JSRWyJJXNdJkke5qUZVkjJlKgJaRgg+iJH/uH4UoMlCAycN8kwCIq9
	kr9ypDjg=
X-Gm-Gg: AZFdTZcgU8Z/gb00wKIgYSxkkdVlw4e9lfksD2B54z8Q1StVrsdMAyxx5F+l6pUnGqB
	2WtctfDennmHK8Uvy6y8ymxt5Qbl5L3VSnJDNTqw1Een/6QhUjCd+ikUw+/yKdN7HFWOdTWnCgU
	CU1Hp9xdayb020RNaYx3OuxWVY6zfYDPh703yh0XnSZs4ZYfc/pQ/9Nd6EXxrZKJphmQLYrwAHM
	IUXD+zXo1wuqRLsvevZhfmKSv6HlGlfnxROmVmlIx6AwHiVItkHVE9f5KHH5xiwfyM0d73S1Wlo
	NrQMHMv0+Ly5PzrULCj17pWbXgWsn6uK3hq5LYAkzmnaH8DwZ9IP7jwzCpT/26o3shBkNB676zj
	IGQHCJcCyimb7WigQPWRV2OojUMkmWbwNVbealPQrCdcFBvWMbXAzBWk7PG469wj+H+X19ILoKs
	HGcBY4jS2TBAEtbGY66+pHhOecX3RP0dhVTXm+0AWcyFtJdYa71DX3RBZ3JhNk62jJLulQAP3bg
	TR8d1079bAK7qhcTTo+yzgOjjw5HNxVQfAV18xPJ5ctCfa2oeaJ/l8/KlvWS4i4dADbz5f4mLbH
	1fbTFYpyeGdB/Ic+YK+w4DXpYQfEdQ9y1REv1oPdX/dpReD8cw0x5hyCLdlxg2adG3HwQIB7xH1
	7
X-Received: by 2002:a05:622a:4e95:b0:55c:cdb4:9e73 with SMTP id d75a77b69052e-55d76ae8368mr717098631cf.48.1796239357272;
        Wed, 02 Dec 2026 11:22:37 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm358780376d6.37.2026.12.02.11.22.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:22:37 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvme: requeue keep-alive work when a Keep Alive fails
Date: Wed,  2 Dec 2026 14:22:36 -0500
Message-ID: <20261202192236.88068-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_112238_983922_CEF75D01 
X-CRM114-Status: GOOD (  12.81  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Stellman <astellman@stellman-greene.com>

When a Keep Alive fails, nvme_keep_alive_end_io() returns without
queueing ka_work again, so no more Keep Alives get sent and the target's
keep-alive timer expires even though the controller is still LIVE. Fix
this by requeueing ka_work in LIVE with nvme_queue_keep_alive_work(), so
a failed Keep Alive gets retried after the normal delay.

Fixes: 038bd4cb6766 ("nvme: add keep-alive support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: requeue only in LIVE, with the normal delay, after Sashiko's review
of v1. A failed Keep Alive in CONNECTING still stops keep-alive, as it
does today.
v1: https://lore.kernel.org/r/20261202163728.48705-1-bugs@stellman-greene.com

Tested on mainline 19cc08c1a6a6 in arm64 QEMU with KASAN over NVMe/TCP
loopback with a test-only nvmet error: before the fix the target's
keep-alive timer expired, and with it another Keep Alive arrived first.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude
Opus 5.5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 drivers/nvme/host/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f43582e5f6c4..58bae0e85a01 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -1387,6 +1387,8 @@ static enum rq_end_io_ret nvme_keep_alive_end_io(struct request *rq,
 		dev_err(ctrl->device,
 			"failed nvme_keep_alive_end_io error=%d\n",
 				status);
+		if (state == NVME_CTRL_LIVE)
+			nvme_queue_keep_alive_work(ctrl);
 		return RQ_END_IO_NONE;
 	}
 
-- 
2.53.0


