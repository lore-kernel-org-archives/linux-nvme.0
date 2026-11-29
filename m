Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A69606A323
	for <linux-nvme@archiver.kernel.org>; Sun, 29 Nov 2026 13:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WOCZOCs6;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bm+zl3OW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0W+OvVOKEhUHjueP6Mt040TjrB1EmUQ3/muG+vk7Jzo=; b=WOCZOCs6g8NRIgq2/M7ZWBKuK0
	hlm9pmCciGhqK8FgD9UqJQY1MCREEu7eBlWhz/thJboLZfKexy0oROT+D5lFsucT6Itdkr6ECHm8+
	9Ilgbo87BUCZU8JKURMFe9wIRIpmD85bdN9HIkjFVJljCrqx5d+6jbb2UI8SP10uG8jdtkN7FVauT
	/rM+1Ll8QMXflOkgPQBGZejoS2ZNPDxhLvfRMxaZ4I9lHxRgpWK1tBc+k23jIipbRmdzDaNkpHodF
	N89vNOSrH8qSLvkus7IIWMtChR0E+9w1vjpM2qE3WnXUwucEP7gixmR3fpA7HOROBxmyk/gRD4FRA
	CLINFbbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfL0-000000024wL-0D0G;
	Sun, 29 Nov 2026 13:53:06 +0000
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfKr-000000024vT-0pRs
	for linux-nvme@lists.infradead.org;
	Sun, 29 Nov 2026 13:52:58 +0000
Received: by mail-qk1-x730.google.com with SMTP id af79cd13be357-94961d90b79so973799385a.3
        for <linux-nvme@lists.infradead.org>; Sun, 29 Nov 2026 05:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795960376; x=1796565176; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0W+OvVOKEhUHjueP6Mt040TjrB1EmUQ3/muG+vk7Jzo=;
        b=bm+zl3OWegmXIBwu0jLedPtKNuzzXXpXC8mRm0QVhpLvSBpyiCzyf/OPDzqSZATl90
         RIFsl9v3yUsWQgmTiQbso3xmc6CZ6Fjm/XR+Eifqm81Ln8XptZcG/xvuiRH5H6YMh/j5
         qq+Y9wekywlklRB959gjXn7kuHeDaT0D0oiGsorWmiJvKOaLqFtvBPJbLAtdeQypfruV
         /sF0BxUYrovspdt96Ka1zqNlziBCNTjPJ+Y9ELw0BqgYWEU/E7Jig2xyGqF/FCIy3iaB
         zTyoa357ULg9AsyJxOjkzF2Cgpsrg4mmm1FbtwbaL7/ZkvDPHCP3IQbeB6rdBan5IkeO
         x7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960376; x=1796565176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0W+OvVOKEhUHjueP6Mt040TjrB1EmUQ3/muG+vk7Jzo=;
        b=Vsm+FZ6sUxRv5XWaUcbC4Z8u6wbRJUF8leuZqRgXoSMRL/eEKktvg1kWFtHPF90X7k
         eArxQ8vWQnpHvQn7y8rNTNt44LjJnhTdhhaZDh5BdiFK4/CpXjA/KLHOWiM3Yh5ZA9zz
         F+VkCIZLJir50xvYiXD9V47QHzRMIiHb3DQnikLtrvR2g7ao2iS1GETuB07XRdSV6EwZ
         hPalWs71CQDn8yIX0X58qd/Z44R33EjHoZ3csdjxbFT/YXMuyOsku1p9kTMtyaKXHxrJ
         Vs9u7d2frW/y5I52zg+utY7EboXX0ncqDj+VwfLikzA6EHFOyMo2ufD9rCsl8B81HgqO
         1LGQ==
X-Forwarded-Encrypted: i=1; AL+hErEQYHIVHi9xyyylFPa/dyS/CGpNH6eUMjExWuiqR+gQH03BtRKr74XSgC0M+zCf2OWi7KK1IvEqyqrI@lists.infradead.org
X-Gm-Message-State: APuU4Z96zxE3Cn47AbYyOv3Hsv7uPO7nOP9yPx7pPegzsMzbMo5/L9si
	0fOkZjTys59j1gj29+CUVGIY+WBcyhJZl/ygByRuMvzsBaUWTyFvawlG9vNS9ITjEDw=
X-Gm-Gg: AZFdTZerThyrxCEPZSZn5owuIWT7d8f3LBBxwsfsJ4IVQknTO6oADlYR5lXkS9jYdEI
	v3ot4O3UsuR+mKu7PXFIkjI2FkRz2Wi02mlj6X0KxDKkGxmgG51S1hzYqUMd3MlN90G21JjkeYo
	atfS6tvYihCJ/lkb6ybU2OMq8iuT2mPzLtC83TdByQ+QaZYiw6xzf8DQLEGt2fwtgGRWqtevfRr
	6UqygYQJt3sOpt1tfyQgTUlVD/WtTwf48EOD1yP0cOhhEvsAdfnOhQJOgIKiqIErJwCnkP80iG9
	4Wl8USrNk3+qplOqcyA9lRJ0M/vweKG/EZ+Tfc1JgPqNtxV6gYdGdCbDF1SG+9ae/+r0QEeGWLu
	PG+xUFdeswlMFETRQelCtknuRgIER47KzEnKFu7sLs6t6R0bzeydMLpslViTwvPYsjwXOoEo9nF
	l3/hRceJW+va1ccQBZBg3hgiymaLgN8ncY1o2NGsduOUO0RLicmoW0MzR36jRrxWD9/J08LlmST
	bFLWF3bKFEAOAQoc76r9fOdteAeL5kiyAN26K2En0De0VvnsylCjCO3VDd7C54e7P1fJz/iVG/u
	sW3GaSRnVS6OCRKnTvTF2XPHsLbe9BGHA3fIs40zx24+xC6gNgVWnExye3OdTnqNS1l7USk+l7u
	lwQ==
X-Received: by 2002:a05:620a:4403:b0:949:7750:6bd1 with SMTP id af79cd13be357-949ba9c26cemr5549125385a.47.1795960375736;
        Sun, 29 Nov 2026 05:52:55 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ac1esm2298369485a.15.2026.11.29.05.52.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 05:52:55 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org
Subject: [PATCH] nvme-fc: initialize result on transport failure
Date: Sun, 29 Nov 2026 08:52:53 -0500
Message-ID: <20261129135253.80729-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_055257_244565_B623B87D 
X-CRM114-Status: GOOD (  13.73  )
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
command is aborted, it jumps to done without assigning result and
passes it to nvme_try_complete_req(). For a passthrough command, the
ioctl then copies that value to user space along with the host aborted
status.

Initialize result to zero. The success paths still assign it.

Tested on a mainline 7.4.0-rc4 snapshot in an arm64 QEMU guest with
CONFIG_INIT_STACK_NONE=y, CONFIG_KASAN=y and NVMe/FC loopback (fcloop).
Root gave other users read access to /dev/nvme0, and a non-root user
then sent Identify Controller with a 1500 ms timeout while fcloop
dropped the command. Without the patch the ioctl returned status 0x371
(host aborted) and a nonzero result, in two boots. With the patch the
result was 0 in one boot. Identify without a drop returned status 0 and
result 0 in every boot.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: 27fa9bc54541 ("nvme: split nvme status from block req->errors")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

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


