Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0163E606A681
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 03:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rLX255EQ;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AHrFdMZu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=63K/MB9udB18d5YHUOccK+ra+YpExoS/eopYqg59Ock=; b=rLX255EQfQJPQpQtK7+AM8eAjK
	73oAjF+PQFCcwEYhcnHe8Qk1xuiFtp6bg3GYfmIHw5ZhLySzM4d4GfTmFrXUn3nwezlv+RObl4NBR
	4QDLDfcb+sYHckEKWIizmUC+jG7+kmYt2Rl4m6hbBunfHWIxWByDmT5aBpmGfVRR8hsCuwWgJiXfv
	CRHM3nlkN2s9PdvaTg/yDYQgSsWRTVRke43jq58HZdnrlrgiXmP5tCrqDlI4OS/OZRqkyPMtY7El6
	IVVIBriZYD+ohGXI/qwjyXKvwaFu/LIqLdOQ1qTDlGG+o94D9YZW1OUZH7cMTuBOBVp5YFoXaOg0Y
	JaMU7+jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDir-00000002OMz-3dYl;
	Sat, 12 Dec 2026 03:24:33 +0000
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDio-00000002OLy-28SA
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 03:24:32 +0000
Received: by mail-qt1-x831.google.com with SMTP id d75a77b69052e-55e0e8bdd43so9345491cf.0
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 19:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797045869; x=1797650669; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=63K/MB9udB18d5YHUOccK+ra+YpExoS/eopYqg59Ock=;
        b=AHrFdMZuY8A6iN40sWoUAoqpXZp4OJjVxRHwBhO0OPIHhQ48b1z3VMFQFXPKDqgsnb
         q3sUKOKEcc2iMqjDag3LOuxRvxi3qlm03BjVis5YZTsjUjC/hFB++ZBqSXRG1eHqfJPy
         fXj4v3BQqzpa7+2RYcxB2LtTNljGwh5vDIt6kzteYbXfVsMmeSuxrenuZnfKNgY3Pf/H
         XGgxLd3ETnvYTF2ma4rdTVYK02HJ7AXTONv1a/2cJA1uPEbwtuIV57yw+kKpL/q9mkeA
         /dgmZvKTkXCoJUv4B+49g6sE0b4hwZPBC+A7DAEnLGGsn/58sR96ATOKE6KYTDxHL/Ho
         t76g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045869; x=1797650669;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=63K/MB9udB18d5YHUOccK+ra+YpExoS/eopYqg59Ock=;
        b=YhFm8JAYGJwuH6Qagy2BT/gIo9kYRzSjLIvDlGkyKLCx3vdv/8conqv9EvtgMvOslI
         n2g0k3WNCwElMAXTcc8nUlJyt2h2kbQjqo7vK/hezBSUrPZYHpEmEzsp6ieNdRFYyGZY
         S3sbLGS4yWQ1dIcShqjiTPw9usQ09C/++aNCaEzaozkvZ11S+JB5XleVwaurpeG8b8hP
         Ekz00499tAk/cR9QP5FbuvSjpPFCSv/2sMoV2fbn53/gp3olmvHKKwBBhgeAobgWoJS5
         vbglFPMXWrS1AJnkvlo7IxVLpBnxixtYdC8p3pJM22x7knXXb4UwfkWw20hOVE76pySZ
         SLSg==
X-Forwarded-Encrypted: i=1; AL+hErE8imagCs9hk2/AR2Hy8STBnuXPiUWBrhw7CHGWyYlJZOobQDtOKMojqPEASIw3Mi96HWrBedTplckg@lists.infradead.org
X-Gm-Message-State: APuU4Z8MncPrsRws6nDttr/RBIq9YRAfes499A6/m8OoECJ65Pud4nzt
	V/mA5QMIcdwhfq2zqEWrOC0O2lKPmIZ7UzgzG7/BJt+A2rYGwL9aPcbXdGR3VRzzpl8=
X-Gm-Gg: AZFdTZfBR6MNYWvoDRUigbnREz6bhiZE9QghHJO9fgI5FuPGXoQ6UayR0ueXXcd20ur
	Wk6EWGPgbxkkjJ5BMjsBJPVHIsE1C/LLjLI/ascXPsncULxjDibsPeWoeKaWa47baulkQJOiG5g
	n12cNcqxOCy6606fUx5DnadGK7TT0xPNbpqEa09wkZSnuMQa2XvlnNlJxPpGmy6JAJo6rAkbdz8
	8uS3obixg9s8V7DPORrGYnGehpsO+V1gewXmduOCWrxJuSx50BgJ9nngBp0icRJx7mvF6IUEUmP
	VI9pQQ72kQu+IAVkIgnxk/Z7XhwNPBeMfJ0fYwmen7gKiXLUBEK+dncz+hrpec87diZvIs1GGbU
	odkfDQP8JyaAWbM04WR1cazyWD/PjsmUKSJOVhLt0Mq/pBmoyyJ+YcxiYJI9zHurRBwsIF6dvot
	F3zkyM/Vn5Ang3GXf9n3h4FbMugQe8/aDPYHM3qyQZvF4/xIMiNisK2fUqxGmm+KK5wGlUdsSsD
	ZNnTbJPcpGD28Yaf5zu+sdameIn7vu1ZXVdUm447nZ764biHZgiOeUbEyczhVJ7GsoZYbbY3nNh
	ApbCnrQzIJO3yNhguh0zJTGQ2uNe6wxcY+cpeTVE13TXLjgawChFdkPFWm8x8ewVc/ZK+BtxFvi
	QkPMXHajcj63zfZwDW+Rkm2Y=
X-Received: by 2002:a05:622a:304:b0:536:458d:525e with SMTP id d75a77b69052e-55ea9de17damr3571741cf.37.1797045869139;
        Fri, 11 Dec 2026 19:24:29 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eefe0csm36049516d6.35.2026.12.11.19.24.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 19:24:28 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Guixin Liu <kanie@linux.alibaba.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: check Flush data length before skipping write-through flush
Date: Fri, 11 Dec 2026 22:24:27 -0500
Message-ID: <20261212032427.8896-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_192430_660542_6F6F613B 
X-CRM114-Status: GOOD (  12.31  )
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

nvmet_bdev_execute_flush() returns success if the bdev doesn't have a
write cache, skipping the call to nvmet_check_transfer_len(). In
testing, the target returned 4 KiB of unexpected data to the host. Move
the length check before the write cache check so the target rejects an
invalid Flush regardless of whether the bdev has a write cache.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: d416800776b5 ("nvmet: avoid unnecessary flush bio")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 03b7d7c0643b (arm64 QEMU, KASAN, write-through
bdev): 16 of 16 malformed Flushes succeeded before and failed after.

A reproducer is available on request.

 drivers/nvme/target/io-cmd-bdev.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/io-cmd-bdev.c b/drivers/nvme/target/io-cmd-bdev.c
index 72618dced191..704df727dd57 100644
--- a/drivers/nvme/target/io-cmd-bdev.c
+++ b/drivers/nvme/target/io-cmd-bdev.c
@@ -349,14 +349,14 @@ static void nvmet_bdev_execute_flush(struct nvmet_req *req)
 {
 	struct bio *bio = &req->b.inline_bio;
 
+	if (!nvmet_check_transfer_len(req, 0))
+		return;
+
 	if (!bdev_write_cache(req->ns->bdev)) {
 		nvmet_req_complete(req, NVME_SC_SUCCESS);
 		return;
 	}
 
-	if (!nvmet_check_transfer_len(req, 0))
-		return;
-
 	bio_init(bio, req->ns->bdev, req->inline_bvec,
 		 ARRAY_SIZE(req->inline_bvec), REQ_OP_WRITE | REQ_PREFLUSH);
 	bio->bi_private = req;
-- 
2.53.0


