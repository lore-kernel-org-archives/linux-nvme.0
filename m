Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3405606A336
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 09:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mwZXjQ6k;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pm74e3Rp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=U7eGzWnXU6DeUz9WElFztWw3fjcQyC1Io0YAij0/uAc=; b=mwZXjQ6kct1Ii/dxWmFjDm8Y+x
	ta/e7rGuTaTZ/q2feji0lzs4ViQTBBB2nI+BY7Csh4L7+TMG91bd1D/iG0xjzNNXsFYuXJLa5ebTQ
	u6OIiXbk9Yw1fXE1Oq3/T9TKsbFEibhJnAHAme5lR3PRgwhllJkDmQizyBanlrvYe/An+UN/Xhw6q
	To4VzlAYaxPvpnu/yyp3mYeywd0u+JG/ZGRjMnXd6oJ6Ad5/ru9Yzh4bLkd0TO7sZnU7kwKf7tx6S
	2Zb5EPsi5M86XF6wKbHP9nffU8bgW8X9bnG6RYbbPXy/BToxRBRXuN9gnDJw68m7IIt6IrS58SdRW
	XTGMdcMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQ2q-0000000HRYI-3XSQ;
	Fri, 04 Dec 2026 09:57:36 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQ2m-0000000HRUb-0qoT
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 09:57:36 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so398294a12.0
        for <linux-nvme@lists.infradead.org>; Fri, 04 Dec 2026 01:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378248; x=1796983048; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U7eGzWnXU6DeUz9WElFztWw3fjcQyC1Io0YAij0/uAc=;
        b=Pm74e3RpVeaLF3RXo14cS6iEM3bKWre5LlE9uFbZ9ub54/pdqmTFOU4ZzqPUoSE/Ju
         3FPD1EnX/M/k1RJHkThTt6HTLBYsHtK6GMF0YG6D2ZXNndXv20dvyLXPYokkTmgmKtUD
         CdPTjqX8ZXuJTtdNkOFo8KMxzv+ei0PWeqqptWMZ8Hn86d/cM+DgRWc9m/Gad/RMh61Y
         WLWL0JLF91l3yjfibtqIK01tfcVipinfQIBb2zIVsCr4SkPZSF4Ij/k4GJm59upOenqG
         6Sc75C9Jq3dA2n4Z32caVyATEl1Fc4NhBj2YhXxCiUNlEOtjnwu0p5RStSTJsuBuBduk
         V9vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378248; x=1796983048;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7eGzWnXU6DeUz9WElFztWw3fjcQyC1Io0YAij0/uAc=;
        b=wGoavKB8ZejZfwvC/Cthk1bT6FS3SKWR64JyNIN/ULObKeoXSY3dG6rkF7G3ZEYWsu
         F98rPOztuYGnXMrgOo6I3Ec2jzMqT/fILAxeDdc/1BMZtvoVKC6Atra73359ahVDTN/5
         DJhJU2CML5eBGdvHRgnTJbvPs54znG4VegNsNZIcEVL2P9c3Y3y2DtbxriCKi5yW02rL
         r8a3H3Bk8RkzWf6Mbf+lJUm42aARyuZtwpyTPW4ItRRyTmdNDHCFlju/4ASBoZeobnrc
         Usdr2Ty3nvOM3QhrNSdlb0C8yrXURqzdvW2OvtMIciWbA/B0T7wdoy7sXIa3u7vbqHQV
         DWMQ==
X-Gm-Message-State: APuU4Z8xrEh89E9pim571DfN3RSZQld+LrrwA83XHdvQSZ3rVY6Nm1Xd
	j2jTfIPJ9CEaGb9V1GwQRsRd9ojLtqsqDSyR7I+7qA5I2T/oximyjUD60g1sEKIBApY=
X-Gm-Gg: AZFdTZckiKauuIwA1OgGLxSC7OS9lVUdUeFxqb7zl/02toJ8qO9f+TJqoSKfYGRvI7z
	cygf3hEXmMZCBs2SDFrBBfNLRP3WvbD09u3MdBrfMqFHKCddBemc+IMWfe3yayFlDv/D5WYi5yk
	iN5X8DbZIYCyb0oeDIGDRxg3sxcbc+DPeBNE52WFyXylWwIJ3TOLftg2Qkcng56ULA9j5W6kod5
	5JVMpLPDbSILpKxIA6C7DRboxTAk3h5P+wqaEqdgyuMJWSBEbc0cJZuUVT2n1NyG2sahjdOx/Hn
	Do30EnIHQd3c3N4qHbigyAEEpLMhSNnhN1JjEMMecRe+89fBut2RLJZ8zYHQeb0atRIP2Q1chhJ
	Ap4ibr7HQhIlf3OEyOU7egvj4MAdWxWgk7Mn0YalLLOqD6Y+ZA74/8EEKiPtcLO4QwrincFY3mq
	0rU3R6Cxwq69IgbJqxPjUeLPUluY8Yt7ywvzXB0aDrNo3appJ9qifTPwMII9AMNauTJE3URD7tD
	yoqkAFmRpSDa15qaIB1mW1ezkuxGcsTM9U9qgcWUhuYQIIYt/lRt6Iaeaj8YDe3TDTCXoHWw/Mi
	BpLtL1QITCbm1nuH8T14ckdK6Jh0/BfXe5ggI0G5FQ0JPhCOIw==
X-Received: by 2002:a17:90b:2784:b0:3b0:9882:9e5e with SMTP id 98e67ed59e1d1-3b5e061cd28mr1217517a91.18.1796378248255;
        Fri, 04 Dec 2026 01:57:28 -0800 (PST)
Received: from Ubuntu.netapp.com ([136.226.242.165])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm8679349a91.6.2026.12.04.01.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:57:27 -0800 (PST)
From: Martin George <martinus.gpy@gmail.com>
X-Google-Original-From: Martin George <marting@netapp.com>
To: linux-nvme@lists.infradead.org
Cc: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Subject: [PATCH] nvme: use kvzalloc for the resv report in nvme_pr_read_reservation()
Date: Fri,  4 Dec 2026 15:27:11 +0530
Message-ID: <20261204095711.11971-1-marting@netapp.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_015732_277983_E6B65D39 
X-CRM114-Status: GOOD (  13.21  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme_pr_read_reservation() sizes the reservation report buffer from
num_regs, which is read from the controller's report and can be up to
65535. With the extended data structure that is struct_size() of about
4 MiB, an order-10 allocation. kzalloc() needs physically contiguous
pages for that, so it can fail with -ENOMEM on a fragmented system even
when enough memory is free.

Use kvzalloc()/kvfree() instead so the allocation falls back to vmalloc(),
like nvme_pr_read_keys() already does for the same report.

Signed-off-by: Martin George <marting@netapp.com>
---
 drivers/nvme/host/pr.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/pr.c b/drivers/nvme/host/pr.c
index f5711702b16a..d5aa0479a4f2 100644
--- a/drivers/nvme/host/pr.c
+++ b/drivers/nvme/host/pr.c
@@ -299,7 +299,7 @@ static int nvme_pr_read_reservation(struct block_device *bdev,
 	}
 
 	rse_len = struct_size(rse, regctl_eds, num_regs);
-	rse = kzalloc(rse_len, GFP_KERNEL);
+	rse = kvzalloc(rse_len, GFP_KERNEL);
 	if (!rse)
 		return -ENOMEM;
 
@@ -308,7 +308,7 @@ static int nvme_pr_read_reservation(struct block_device *bdev,
 		goto free_rse;
 
 	if (num_regs != get_unaligned_le16(&rse->regctl)) {
-		kfree(rse);
+		kvfree(rse);
 		if (++retries >= 3)
 			return -EAGAIN;
 		goto get_num_regs;
@@ -335,7 +335,7 @@ static int nvme_pr_read_reservation(struct block_device *bdev,
 	}
 
 free_rse:
-	kfree(rse);
+	kvfree(rse);
 	return ret;
 }
 
-- 
2.53.0


