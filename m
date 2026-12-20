Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D82606A334
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 14:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zN4p4Yim;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AofI13zd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+u33ePuD+HQLqpw/vB+ffaFvsPvNRnZ6DcYVCtzlTw0=; b=zN4p4YimSvS6YUxcU1Nr302kON
	sG7wdta9cBkHTxUyQVB0+x9rUOQNf5WXM1037aAVn2LYJ9tD7v/bxwgHBl9Adc2UHcDo7AGO8Uf4d
	S/YZCaFOPdtcE4wpgSPeqqgXO6Bwjy3bZegMTqS8rXmtgLFQTELEAAhTd/haj9/zxlBSut68bCSBV
	HZIXnGt02yZ4JP02Ou91pZmCx5LY+w9/6mT1Y7hu8HQstq/hPw3Ftijx+X7/wo8neQFEhmL0r6k0h
	IAq8ZLxyNwEF3GoEe+XAunnVkAzHitapgfXgp4kdIMCXMdv0EZvtviVGy1sb4mMxeSwUPuJP5CVNM
	YANou0eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHnq-00000006JYi-3qBz;
	Sun, 20 Dec 2026 14:22:22 +0000
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHno-00000006JWI-0Z3h
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 14:22:21 +0000
Received: by mail-qv1-xf2c.google.com with SMTP id 6a1803df08f44-91e7af9a67fso21587376d6.2
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 06:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797776539; x=1798381339; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+u33ePuD+HQLqpw/vB+ffaFvsPvNRnZ6DcYVCtzlTw0=;
        b=AofI13zd7EhBxvfa8gCeWd9zkRtst+zeOUtqYO210H8HVNUNLKrR8YhlGq0HZFP+wx
         2LNFu1jwaUDCSSzBefAnmTQcjoChg+TAmyUdZb0UStnKue+7nwfXAQujEloIyKdznH79
         tS7HSylHxyTvjq988FZY07PFtOuIRCp4ITDh7gcmpGpANAhNWWnPpJj/UIU6Vylm3r78
         LJ1DGJ7QIco5HjiwY8ESQNjUh2vzhYTpxL927uYVavdu4RJkqA2ED29YA5uMopQKhOKl
         0KdfJsjHwuUCArECa+snN8xdJ1VG3G1kAb1haMW2Qn1S/QyNa7HJtwRAiFNENhPSxi0W
         TAlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776539; x=1798381339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+u33ePuD+HQLqpw/vB+ffaFvsPvNRnZ6DcYVCtzlTw0=;
        b=PR+O8CBpR9J6FuDDZMKpUm5D33iDjkfp6BWobqXm4vZhSWMPTxo90Q9lq1JDif46vq
         JW/e5msTo5yC/TqcmZSoWTmtmxfXOSqaqRqIby+KkSx55YLSMDWx8f/oBGXklv7sKJZm
         MHV1AYutbgwtY6Hvd1aJks6IyeLE+jd9CCiexEypdNlpLULHsePRiOsjtjS/Lg22Jw6v
         QRMcJgHs8cKeKlW4rGhz/kAg1JuuD7D+QY3cWRNRXjvIPThvM3ccxYa47/TPhWZgvinw
         l09ltbub/GJHbCsQQxHdQnyR9+FBDftUmPP5mpM+/7q0mcL+bydhNpBcE1xwyll0vTZ1
         j1bw==
X-Forwarded-Encrypted: i=1; AL+hErExcTSoe2ZV6Qw3hAd6foNkf/H6U1qVMrKoUK1T4OD//hZAJtTgMamboNWsJneHqGALCv19JcSv8xDt@lists.infradead.org
X-Gm-Message-State: AB4q+uFD3MG27Pou8pXt3OM9siPXyvWrT0h0J16f3OI61mqG9EBDGunc
	ZqHrFpP798hSD7QFNRU0AI8LtJCDeJhVL9wu9relnEYFCywsXeDPvAGvS17CnWlM+Ts=
X-Gm-Gg: AZFdTZdvtYltkm5Bql0U2e9TvI9B3g5/HM6C92NtTCJlSRtJDnoL1PgqoQI5I1NF7Ez
	VdsWtX0/6NBtGatSXout7iEwwYk8E7cyCqis+VYiLexYOXQcTG2NVqoNEYZ7JuryOybxy9Szw+Q
	zsGtzV72CM9+CMsHiyfJCNSXb57vPx5p4Gcq6eRpajEQXTdsQqyRfXhI0ua2L8wFyJkwcmrlXW0
	0c0BUQaMJoiMn1FkmuTzshcDPjBg+5FkNroxMTQHrumP2TXe8VED2ECbpvAKkrGMhhpXXzKUI9N
	QrIlTX3hJnHnNz23G4cq/INhe9xzFleotUr1uu2qsB4QdNzqVUxMGKM9pcOfzKswnG6gvkWTfWl
	IfEAHQM7yb/Jo6a1NBlBgZs61Ja9pnYAd14U41LtyihMVYmkehgDBfq+pQ/IAxbiKUuyxcma6D3
	5OyISP1+NtSV7fUAOErLky7f08PCVnXyo38qT3BYTc1w8QqYcGCe2ZrncZCt7M6tI3hcZrqqbci
	O/vE1IYpDjLMc8GcuvWKSJhQQmymGSoCIuyVtrZvk+NVESc6Jb0kVKCwgCSXfq+s5yELef8q9VJ
	/rdPy4QEHPetVbcryRTo0+VfWb0Aq1zeFWpLJCEDA8/lf/0O9H5VU54Ipm5walmNGuHxZd8XMqT
	lPC7xv/1ldSE0xUoR3so9etQ=
X-Received: by 2002:a05:6214:29c3:b0:924:7c40:d5eb with SMTP id 6a1803df08f44-9247c40d68amr59868296d6.57.1797776539214;
        Sun, 20 Dec 2026 06:22:19 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:ec24:7c0c:7828:2fe9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef160c6sm34118296d6.15.2026.12.20.06.22.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:22:18 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	Martin George <marting@netapp.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-fabrics: remove stale keep_alive_tmo=0 warning
Date: Sun, 20 Dec 2026 09:22:18 -0500
Message-ID: <20261220142218.17779-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_062220_215060_18FF32A7 
X-CRM114-Status: GOOD (  12.26  )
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

nvmf_parse_options() warns that setting keep_alive_tmo to 0 disables
keep alives on an I/O controller, but it subsequently replaces the zero
with NVME_DEFAULT_KATO. kato isn't 0, so remove the warning.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with Claude Sonnet 5.5; I wrote this changelog.

Fixes: 32feb6de4724 ("nvme-fabrics: fix kato initialization")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 741be8d29b7e in arm64 QEMU with KASAN, nvme-tcp loopback:
the warning printed before the patch, not after; sysfs kato was 5 both times.
A reproducer is available on request.

 drivers/nvme/host/fabrics.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 5aaf8fd13d8f..247f064b0978 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -841,9 +841,6 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 				pr_err("Invalid keep_alive_tmo %d\n", token);
 				ret = -EINVAL;
 				goto out;
-			} else if (token == 0 && !opts->discovery_nqn) {
-				/* Allowed for debug */
-				pr_warn("keep_alive_tmo 0 won't execute keep alives!!!\n");
 			}
 			opts->kato = token;
 			break;
-- 
2.53.0


