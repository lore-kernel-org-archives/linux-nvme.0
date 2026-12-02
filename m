Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F2D606A330
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1I5fzYze;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PC2v559d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=K0phsNQL5zcmFB9YR/65goZcJG40tqW7hkyprRwQ40g=; b=1I5fzYzeq0AoOaTTYADEHWBK7q
	Qk7fKpV20l3QGw4c1jTRHgxu0bv9ptzNH0NcWn0ewQUa5o+pDfumW4Avff0laTmeDaOuuLVtKzoN3
	AWtoWZyAzCUMRI0Y8iF1FafP03iv08Wn0H0Vn9SEEfUX0IeqcIyeDW6KoJHU0SjR1aygdTvNaAIf1
	EMFrY9ZaebVeZdKg9tGeoIA16FVILacUzQRaPQV/zsY9Fjpl57ubHty5wulXZKN8u/jUlPpPUCzip
	uoeFEA/b4akEhPGeKn1yeBS56xyE5zcKZlcm+juArY7uXWf1hUmjw0YWOMA51Y7TlDxQmmbMMWMhK
	/5eaaoTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnWf-0000000CH4y-4BYj;
	Wed, 02 Dec 2026 16:49:49 +0000
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnWc-0000000CH3q-318c
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 16:49:48 +0000
Received: by mail-qt1-x831.google.com with SMTP id d75a77b69052e-536c8f958d7so100862791cf.1
        for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 08:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230185; x=1796834985; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K0phsNQL5zcmFB9YR/65goZcJG40tqW7hkyprRwQ40g=;
        b=PC2v559dsQLVTyV2uE2GBhAGKSLsZshLg+NAKhW9DXJZnvOA9O4b2KLvdLQKeDxEY9
         cB9Xp5mxwMSlkfkHbxsKxzh5bAKWimQyPUln/he/VRKHaF83YTkjnyVze2OiUVPfeLRe
         oOaWPjFX3ZF8RC84jHyNUraqB3aQ2arkDf1JZCAR7pBd0KxarjNIN6WR17t8DIFgaZtE
         1OhVhEXCDv7YH6OwUmgckUxPC1LLlwA/K5oAH4KK7sGQfPl5xLOv51d8XAG5SNa+vczq
         ijWqqevR+V126QFPB4BI0LHTKg313rQQCAcnLxUkAAB2Bke3TRimdu2I9HKeV3TGnoRY
         h+Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230185; x=1796834985;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0phsNQL5zcmFB9YR/65goZcJG40tqW7hkyprRwQ40g=;
        b=QK06ngLWZq41m30tEIDVb7UcDcE0nx8+MUOwdsvGaBazQMz+28/7Vg0/WP6Hd6mJA8
         XwuHz3vR+hnwPzrLxXRU1Wbj3yD6j9t6qshYbJMz+QX6AC/JnhIcEnquueHsXki5qqeH
         Wt6rdsZZEZ0Lc3YXAqeDwAPl0axf+EvmY7Ay1iLwq8chdPZ/TIox7iZraS+JREF/+zc9
         +s1TPjXu0BqAsjwKqPgzszlUElg2flOjehTRFtyBKIeQAl8T1YJUut0BqVaWK8dSDDQz
         uUe1usgx6adRbLg155wNU8mFK4Uw9b4fmgqfL3k1GF9kr17SxgadO0jodL1KFD/7Q0hy
         FEtg==
X-Forwarded-Encrypted: i=1; AL+hErHzIrkcM6ub+aaDthNukYT2CwAwR8H7JHwBTABjCCAtnIkNPyV9DDV1/4W+WLplrKzC3wPbbypKfXMK@lists.infradead.org
X-Gm-Message-State: APuU4Z8nfV8n6lVu8o3Zyoz7tYHHYc63C/mWMWhvbk+Xb5YiW8LPD0fy
	3pIJDf7AWaXYJoxCEljaVS3veQb4UQmcxpNBTsh9V9G8Sn4PbvKwIqpksqA196+OTx4=
X-Gm-Gg: AZFdTZeq+PQD1c8kNjZM4TseV8SAMpxvlblfux0yh2sGx+Kj+kv1buFsVHB+I8GPFgs
	U6gf20p6R454OY1P74B8r6B2CaklO2Z6S1dKEr5aJgMzbRlVvhdlTsbYROwXLvLRsr2eJ21bQWM
	VJ8BKCYL8aTd8HAqTl3UhCOcbEF/S0bLQ3/Eb46ygefaWpGKWlZK20LcMVE+6b2k7czyeiQBEJB
	z2R2kEf/BMTq4tHDNvExdCJhfgILGZW/lQApTPKjW2wtGUqWRfsxVAosZZgyHsDNHSz/vCg50t9
	oo44SpNk1OqTL2avdIwGmjQPU6aEPhbKefJ0uLest0d6FeMeav8RM2QwExLxrpvwCOhnNCofbmk
	YszR751RjF7pGAb1pOoWJUMV+VYivSXkOUGVkteNgBj+22ld8TBlbuw7iN7dNDX+wSJN3Ea1kO2
	AZRTUccWOo8w2HGt1sHduL4WnxbrUd6KMPsdn8LaJZghxZDd/uzY2d1m0o3GFUDZONhDvrPiFkO
	2sPJbzqGkiB2mXhTDRa5MwOfhPVvcqqLJnRHhAlpbJ/hEfcJSon4s5We8kuWHRkqkA62d8wMx38
	9vrTmKoIhNO4Rq1lBZmUymtAsPJSoyTw6y3uvPVaM3DoRaNNhXavYZ/J6MnMl9QxvrPHPFUXyh3
	i
X-Received: by 2002:a05:622a:2512:b0:536:3600:f0af with SMTP id d75a77b69052e-55d7688dc30mr782573221cf.7.1796230185142;
        Wed, 02 Dec 2026 08:49:45 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm341248071cf.9.2026.12.02.08.49.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:49:44 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme: requeue keep-alive work when a Keep Alive fails
Date: Wed,  2 Dec 2026 11:49:44 -0500
Message-ID: <20261202164944.49770-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_084946_817756_7E7EA960 
X-CRM114-Status: GOOD (  12.01  )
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

When a Keep Alive command completes with an error,
nvme_keep_alive_end_io() logs it and returns without requeueing
ctrl->ka_work, so no further Keep Alives are sent while the controller
stays LIVE. With a test-only nvmet change that failed one Keep Alive,
the target's keep-alive timer expired.

Requeue ka_work on the error path under the same LIVE/CONNECTING check
the success path uses.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook).

Fixes: 038bd4cb6766 ("nvme: add keep-alive support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
This changes behavior: after a Keep Alive error in LIVE or CONNECTING,
Keep Alives now continue instead of stopping.

Tested on mainline 7.4.0-rc5 (19cc08c1a6a6) in arm64 QEMU with KASAN,
NVMe/TCP loopback to nvmet with keep_alive_tmo=6, using a test-only
nvmet change that fails one Keep Alive with Internal Error/DNR. Without
the patch no further Keep Alive was sent before the target's keep-alive
timer expired; with it the next Keep Alive arrived about 3 seconds later
and the controller stayed LIVE. No other status, transport or the
CONNECTING case was tested.

I found this issue running Quality Playbook with Claude Opus 5.5. The
fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me. A
reproducer is available on request.

 drivers/nvme/host/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f43582e5f6c4..ca04ff0f437d 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -1387,6 +1387,8 @@ static enum rq_end_io_ret nvme_keep_alive_end_io(struct request *rq,
 		dev_err(ctrl->device,
 			"failed nvme_keep_alive_end_io error=%d\n",
 				status);
+		if (state == NVME_CTRL_LIVE || state == NVME_CTRL_CONNECTING)
+			queue_delayed_work(nvme_wq, &ctrl->ka_work, delay);
 		return RQ_END_IO_NONE;
 	}
 
-- 
2.53.0


