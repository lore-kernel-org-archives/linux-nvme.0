Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FA2606A327
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hOY3J5ct;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eAqX9RB1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=K0phsNQL5zcmFB9YR/65goZcJG40tqW7hkyprRwQ40g=; b=hOY3J5ct1E1rYwj65kqpgWmjYU
	CD4iIe8e5CJrgQCI3aHJsDs231D7KZKZFg1zbRTZ0tdt0pEhmjzpeZ3n0R0IdyHoeSqFJ8nuTGwIx
	5JkqybyrPibwSuCUOynAQHgKZdSm5bekTzRh/GX2k/M8xCOgs7MqYq0EKXolLRdDxOB0esqdKtof4
	fpn66npSRa7RHjmN3zUPUk7WfV2beZkumvcmvqcMgo3+LgSXV806okUlW7Io3Re3a9Bs9u8VGQlH8
	oDUBY4HCqROLttNSXys8wLBY4UHh4mH6Yx8+sPHl0mxjFU5kgxsLfy/QFOOISWcBDqbRiynx0qi+l
	71lBNIYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnKo-0000000CEDh-16wz;
	Wed, 02 Dec 2026 16:37:34 +0000
Received: from mail-qv1-xf30.google.com ([2607:f8b0:4864:20::f30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnKk-0000000CEDG-3w3b
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 16:37:32 +0000
Received: by mail-qv1-xf30.google.com with SMTP id 6a1803df08f44-9213fddb596so105882036d6.2
        for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 08:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796229449; x=1796834249; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K0phsNQL5zcmFB9YR/65goZcJG40tqW7hkyprRwQ40g=;
        b=eAqX9RB1fuNDDATlOKfIBE0n+851T2BgIQ2lSVSyCnIlDKHx6kHXdiGaBmxpN08SOL
         ymf0fUJYPTxgf9W4kvJYkaQEzFKOYYY/1o/fprdM+YHjP94QQLoT/wBOE1fUqG2N9EAA
         weqaw4oRAEpCMJ+O+jrGDlxhMShfgZJyQPZps0XbwMbXDkqOhFisqHrxDv/ZtEYeWn/J
         Cb18NzeqnjX4kxcyv24z+evmyZmrH5K9iAnYLp+CucwLXJPmuU6iDhHdRWHTcsFDt4dC
         5dwz/udaG++3BOiRFSSo5e5QftJI0wYVlTn27NBz6kC+bulVeVbwZkS4WM2nb2KLE/8+
         AX0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229449; x=1796834249;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0phsNQL5zcmFB9YR/65goZcJG40tqW7hkyprRwQ40g=;
        b=ZTGghV2I5UNMkosMGUh3oOVcGCUkXq1J/ypqQvmF1Pl9Jt/0Dd2O5K1qoPzQpa9dZC
         lnbDEDe2KaPDh+sodR0MRqa8lLMSK7mm2V+bJ4JDWh3EQteyq7Ro6Gv4cJt7rbCBh6LW
         TTiqf6tRgTNM1HX0NYpb6Bwx4UeoPkGH/zzBezEJfY8MxYD5+Kwzo0g09qTCGd/GctqO
         +aUv1jk3Z193aGCjN01KQdvMUizzdD0+sFVcGekXmE8kY25XM2v1SaQABM3PdDIi+rz3
         f0ROlAOYqajBofUpvS0+3Q8IEZmcaVY7ou+GkxcJbYTZy7jWkRJqiAkMkvt1DBqdgBEC
         KsbA==
X-Forwarded-Encrypted: i=1; AL+hErGvbOJQAYhEHSnQVBOzS4i1FWn+kNo+WiEMNxRuPUCspHgat+qJ7pgrm28ZBjqMzjZBjddGjUSgnUqL@lists.infradead.org
X-Gm-Message-State: APuU4Z+CpQVeJ/Di+Tw/JTxk3WLBLd2EPk6Nh06FqySTR/Z91kmNA3jy
	Znqm8/pjS3O0rohhqeNf2RcJSRtSr7A22ROq9Ns/QLhqZZvPCGZibH4JXgoKKXXZIWCezXsD9Te
	4ANOYOck=
X-Gm-Gg: AZFdTZeIqleSYTlv5YfYsZrxA/YNa9E+ZA03Ta/rhv7a95BQ/lxWPaCwRfJdVzeTAj3
	CWPEi5Zn5Az1jES4OyFZAYRBxew2TEj65vuXONIvGeyhuhwFQLszxXr+0fV7/pX9BiGU6Ur21v1
	NoT+WTSXyAGadUWUvNxwYUZmsM9iBgaayBXssLgRGppofxF0YL8eNd/+NuAeEbz7N9R9Mjvzm80
	n+Q649gYuhg13DoJNyZVMt2TJMOwCMJ0ze6+HGk2sdZsigH1XFLMQkTRgCUgeGOHPWGZZegl8m4
	4AiRdR3KmuaSjwQEJuWwEU7j+ZnuGFFBGPuwLZH89Edx4zlz6FP1rdklv4UeVfNXp7svFkXGV8Q
	R3nCyH+QAGpn0byzzlBptg6jVJLGyZBSe84gpeNWrwowwELvGJzfzh5ryT5nmLfjEoSjHAUlDIj
	x7n/EiJtpvGepIb1fEkz8CmrUJRiUyic1hhVNlx2IBxPIZ7lREyiB3bv24mJddSoVHZcn/gRIIr
	HcOpE7uS6iXuNLtiRkgF0e5k+q3QDrQ7u5pNncK9I9M0NC4KeALLz9r5u6DvzPqt86Z35lc5md/
	JkYYO4y8GGPI83orluDjTcLYLjfL/eHWNV+XQ5Bxda6NKqJ9soz9lRroB2ykfzqVj2CfdiqEPgd
	L
X-Received: by 2002:a05:6214:1311:b0:91c:7b1c:2748 with SMTP id 6a1803df08f44-9213498a6cemr814935066d6.2.1796229449064;
        Wed, 02 Dec 2026 08:37:29 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213479655asm352791266d6.4.2026.12.02.08.37.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:37:28 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme: requeue keep-alive work when a Keep Alive fails
Date: Wed,  2 Dec 2026 11:37:28 -0500
Message-ID: <20261202163728.48705-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_083730_986226_B41DFA89 
X-CRM114-Status: GOOD (  12.04  )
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


