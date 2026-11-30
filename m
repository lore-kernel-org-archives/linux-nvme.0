Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336D3606A32C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 13:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GrFISe/p;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qtTgkPbf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MvZQ20qw+/GLj7huIjdmihHi7xPbIofHNUd4A4JjO1g=; b=GrFISe/pMaNq/l
	bFk4tmr5LiO2GjY2GWUHwdzidw69mHXIQ/HLLZp263KuEHaP4vbBa8IEwM7tBg4RYJtGhvXIA7jiV
	d8dBPJ1R6q6k1gQiHD5nst898onHB3lnaJ1kxqHTH1P7KjppjNgCXiA1Pd63R/PaYLiu9w1YMI2Ly
	Ds4qTYOWpD+KOd/vYMMIcp0C9ibasN7krc0+F+NLjwS998w6+oIlYtou4/ejwNFkufa9HPYJLXXNL
	w5pMUFQvS7Dfd3aOy0zWQInvW4yujK3gaX+xyRudcEWSJutPm15fx9mVIR/6CXKi29H6J5T+Od0pv
	lNlr2I8c+avGaYd6zfwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY16a-00000004d1Z-0fpO;
	Mon, 30 Nov 2026 13:07:40 +0000
Received: from mail-oo1-xc34.google.com ([2607:f8b0:4864:20::c34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY16X-00000004d06-2PAs
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 13:07:39 +0000
Received: by mail-oo1-xc34.google.com with SMTP id 006d021491bc7-716b58a4365so5795104eaf.3
        for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 05:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796044056; x=1796648856; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MvZQ20qw+/GLj7huIjdmihHi7xPbIofHNUd4A4JjO1g=;
        b=qtTgkPbfr9BmB1uM2IhtGYTapH8I85IoYW5WBdTMiPKe4kqdy7w7e8IYRoukmJCUCx
         V+dIuFmF7lVYnqnIYJXnvIsEVYOlcCuFs///y4EMBdoQnBpGtFJBBOSvae2uzbYcRFLr
         mEnSTqclK8kW0I/meU1YqBJgZHmUovOidNEhKgkWi3/6nXkzI7Gu75StY1TLvXUZWS3W
         2y5mfbMOT1gqCWYu91rrjNPyylp6/4zRl9IQPmJeGckmaDwxnkfXASCZJVSQogS9xePS
         hYSAamY867R9Sb7YdlfAyOmDdzt/FzOKQ4HAENnuDUIidI1d7FnhmRhSjiFQkeiEhuq+
         +JZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044056; x=1796648856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MvZQ20qw+/GLj7huIjdmihHi7xPbIofHNUd4A4JjO1g=;
        b=QWRD3QVHJvorp3NgUx8leMRBlRNEBjAHNVlNoBrvqJ9QzIQRclBkF/J3STg9aIGROr
         92sm+/XefiAsFlyYZMBaB4cX0kToutQBPQ8uD1CvWdfDTJBKPG8vnVpZpMYgvPcIqqOh
         UEFrnN+8awSPmpaMEEqwSdaKkyQ7ieBMbW8V4+7I7NrQbmHVFrVXcoihX+pyX1Q+GPit
         K5U1PzztQxDkxJ2xTKUTv0zHJO/50ttZhDuK9vmb46myz0974v2DNwmALeWDHtzuGjCW
         wOv4ZFK9oW2aUWUYctwZ8EZASUiLykmuY96Wx6Y84jo8Y3LAaaoPsi9fRCO5n5i4EqPi
         Pucw==
X-Forwarded-Encrypted: i=1; AL+hErFcm4fg8lMXChq8TCVyKg39mowwYEjdZLFCV4kbQX+q0lVyDOKGl1IYEyIg0kUx1xggbyZoDISXsy8v@lists.infradead.org
X-Gm-Message-State: APuU4Z9+wEr9fjJII4nIoFCjl1DI3PznsEvMmzgezBtIvsIr6O2JIXwP
	KucoBNFugKfKDKkSJCqXlCVO3BcQS3wTyVG1oLzdZurzxSS5waY445l+lpDChWyZYNI=
X-Gm-Gg: AZFdTZd7Yb4SKnZ5QFt1j7avbHK78Q90oZFnhdtJVBijTFtyR98ir2EhYQ+sCNo2tnV
	F43JQ27S6E3mQ/ltLR2PB/INuGdAS9c7854RlMi6ml4YptKLv8EjHoUqfzcs96PxX0UkaL/4yup
	JdDyv6d7qzIZulkKyNOJpruM0QPiCN+NbUTDEpr+UH1bXotMYdGCp+ztK3NBcDcqEOxHczAzvPA
	9KRZSZkr9XCT54sx9uMtr3ALl2Q5qwqQs4h2rwsD6YfCL4hZzr8d9TmWPwmTpIT0lTHUXILA0qZ
	ZYf+8IWuFNNHGClQSQ7DiDvgL5nGMC6s0rp3ODWYUV/TLRkwkhhxOv4yH/qNVvFXXzVwnULWtep
	f/v1AmID/pPL3vVfrIEAS9Qbol+WOx8//Lm5I88Z4j+FtoNr6mzWMIFF4B8IQhfSlN1bT7Cgj4z
	7k97Fqy0xaOy6t2A4/oQdE3BZ9r+49aIdsOF/Pxggg5WXctVc/i+5de1u2LHftTD1py+58N5w6n
	brfEBu1RISFi43vaDTpXMbNnEUHh7mkEbKjxtM/LyKrgqUQu6omw72HDsEuHKusN6T99VfT37xs
	fbTS1dpalvkvFhmGkubmhdugsAQDYz1DmtEuDrdwYXf3wEWIJ/cLJqFHCzu8uYvh+OEreliNuCP
	pnTo=
X-Received: by 2002:a05:6820:55da:20b0:71a:f228:3222 with SMTP id 006d021491bc7-71b3957e687mr21275025eaf.77.1796044055786;
        Mon, 30 Nov 2026 05:07:35 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0189dbcesm1497023085a.13.2026.11.30.05.07.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 05:07:35 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org
Subject: [PATCH v2] nvme-fc: initialize result on transport failure
Date: Mon, 30 Nov 2026 08:07:34 -0500
Message-ID: <20261130130734.23789-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129135253.80729-1-bugs@stellman-greene.com>
References: <20261129135253.80729-1-bugs@stellman-greene.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_050737_617525_BDEDC1E8 
X-CRM114-Status: GOOD (  14.91  )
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

nvme_fc_fcpio_done() declares result without an initializer. When a
command is aborted, it jumps to done without setting result and passes
it to nvme_try_complete_req(). For a passthrough command, the ioctl
then copies that uninitialized value to user space along with the host
aborted status.

Initialize result to zero.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook).

Fixes: 27fa9bc54541 ("nvme: split nvme status from block req->errors")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Christoph, here's a shorter commit log for this one too.
v1: https://lore.kernel.org/linux-nvme/20261129135253.80729-1-bugs@stellman-greene.com/

For testing I used NVMe/FC loopback (fcloop) in an arm64 QEMU guest with
CONFIG_INIT_STACK_NONE=y and KASAN, and had a non-root user with read
access to /dev/nvme0 send Identify Controller while fcloop dropped the
command. Before the patch, the ioctl came back with the host aborted
status and a nonzero result, and after it the result was 0. OpenAI Codex
handled most of the setup, and I can send the reproducer on request.

Quality Playbook, the open-source code review tool I maintain, found
this one with Claude Opus 5.5, and OpenAI GPT-6 (Codex) drafted the
fix. Same caveat as my other patch: I went through all of it, but this
codebase is new to me, so I leaned a lot on AI explanations.

Andrew

 drivers/nvme/host/fc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index 2cbd744ffd22a..978ec029ac950 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1902,7 +1902,7 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
 	struct nvme_completion *cqe = &op->rsp_iu.cqe;
 	struct nvme_command *sqe = &op->cmd_iu.sqe;
 	__le16 status = cpu_to_le16(NVME_SC_SUCCESS << 1);
-	union nvme_result result;
+	union nvme_result result = {};
 	bool terminate_assoc = true;
 	int opstate;
 
-- 
2.53.0


