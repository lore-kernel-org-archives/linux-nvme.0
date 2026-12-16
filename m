Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D62A9606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y0VEoB5y;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aT8+7vMi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aN9PBLIxRex5cRz0gb79MLqrbRJKBMXY0BESOtbAdmw=; b=y0VEoB5youqPYcm+bMheHx7PJw
	jL47WPDCQh+oS2vmWx8fvjiDwMrNWNchwjA7aSCdnHnid7ncXeq0RNorD+wVJxApWlcBa/7dXW8aG
	z6gaYOmWWlfcNaAjZL/Ad1tEP53hIh77Dn0/C/CKXQm6HsuUBIDC5dROt4etSn2xleLd+a7/vGUJB
	+/29V2Y07jGApUXB9NxzwgcHOhtRPWXYxX64gHME2VfRf423UNasGAEpTEykfsfUfRZrSMAWxxZvA
	bqk29HR7Q0gQ+fo231RaZcACWa/qndIo+rlv+BhpqDquSt1d+H5pySxHtcTm2mHTzOT3YCeCptfA5
	uwU8D61g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrAP-0000000EDVE-1DvM;
	Wed, 16 Dec 2026 15:43:45 +0000
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrAM-0000000EDUt-10ag
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:43:43 +0000
Received: by mail-qv1-xf2f.google.com with SMTP id 6a1803df08f44-91e7fc8265aso20651676d6.0
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797435821; x=1798040621; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aN9PBLIxRex5cRz0gb79MLqrbRJKBMXY0BESOtbAdmw=;
        b=aT8+7vMiMxbjWpx2X3gn9+II3twGDIfsaZnqczVa5MJEgKdfyr+XE6AJgHaZbjrEZL
         kXkwcRwg+iELhK8AK7bPKzzPqHrNybSrFs7vaFNtqkznqfOgNR/y8rJdrCClMbwfYCXI
         ZnD7cjAN2944LFGHkfjHBPd35ZpTWaMPwnHqllXlJL9F7QJDBGYwxcvdEfjEpBJGad3p
         ZR8vc8RxILU4fJ5QOy2hrnfxW9yQ6vBTN5B0FUThlsqgFCI7Z+V2KyFmVR61IVUN3QUT
         pg5rjYCukLf461le5SRUBCwWcN0//ddvVMHdQStc+4Mlr8Hzo8OOuSI7iBFtNF6p1U2y
         VCgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435821; x=1798040621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aN9PBLIxRex5cRz0gb79MLqrbRJKBMXY0BESOtbAdmw=;
        b=VXd9NOUturDLoKVfD+gIDOEGFIE8CpJka9mKzWuL8QCaC4R5wmD07DTF1ynD6CcWTP
         f6Hy9y0oiraMK+UnQjw9qxhq/ZXlr6LgIzewlX5TZXaskhqrkafpQnGJcYugv7u1RxS/
         QHOfmRd6+Wj05fF+2wMnWUZYNr7C6Yb4D6C22G8Mjz2TVIQgoWu+OhdU04FxDls1bRsP
         rovgKZKvIj4zoqxRjYSSHTiPsqu6L/gj/dnFzHmGK/X6jTg8q3I7Ve94U1gFaPLB7Hls
         Tx6e5SAXh3OtyL5DLaldv8/W+qXB07uH5XZgGeY8H/nRua0Q2bgOaUcGuTUAG1M6U8IY
         BXEQ==
X-Forwarded-Encrypted: i=1; AL+hErHcDDCbt8imz3flQSF3UuXFD+StF0uF8GpX1jcuq0NB3PNERDkZfzQ1NBcyrF/T3uM5hRHd6gEbzqbL@lists.infradead.org
X-Gm-Message-State: AB4q+uF+BdopB0sP2WHZSQCK9GyWx70vuR4Rj5501uaORxvqds6UyN6W
	I+XswwwUtj1P3Uhw/G2+3wTjUJC3SRJNxKowlRrEx7tAHdMiDQDVJa/dAYVe46BneUpRwLBYqiQ
	Hn9BFDOs=
X-Gm-Gg: AZFdTZdi4MS3TGdHhfImj/zxL8rHRna8s8WzjOC739cYPmXLLlg6DGydVUbBna2NyHo
	MJOBVzmXK10J6bJfqBADYblgWJaKroGHgkHbX9xFHSgZV5lluK2izKcIjxtu/R34z/x2Mlzc/EL
	vZ2N7AMcexZ1oFaWSCqRet0WRulxlu4uPaCXVU0WedRWqfMnQttJRFm67UF9mFA8HvpCSuVm9tA
	ahCvnOx5CaplZwpUSqQyaQp9Tp0YcCZbvCE7OtkGiESQqR/LMNpkQXbtrKo+I25pwXhZeFNgBky
	AySV3tdVNyBt2kGFOQMZY4cr4G1cn1rf/vlyXKSWqDa8h8GX5uYY3Qv/EdNgfRXuhB+WZWe13hP
	hGP/nU0VsH6i69bFsvHdUYk83/x928lC+fw55QBUzF9uEjPtsX6DEP2K8bqpmiqxWmc4sv6X6dx
	qQenwR4TBn0g0IA0gQNm/+/DXqKLiujOASovJ/ltIjBgOQU5zKMvxM8CpydKnT98RY0eXxgfa4+
	6zwi4u0DqC/E4EsnzO1ACfz4DJ4lzjGT56PTpjWR8YogDDQpiw4/c/qP6plFCtpr91BBIAUkyzx
	AGWyh1d4fvpQFNzLt0ODx34edabOgIP/K/phg2adwlW6IN/F0LCqFHH6Lmfb3qurbacZVZ7Y/Xi
	zwYju25QsHqCqxrDTVqi6D0akMwa98lQyFy9uGDODmfU=
X-Received: by 2002:a05:6214:5681:b0:924:18b9:c903 with SMTP id 6a1803df08f44-924358bac7bmr54431416d6.52.1797435820895;
        Wed, 16 Dec 2026 07:43:40 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa368sm21376356d6.17.2026.12.16.07.43.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:43:40 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: reject nonzero controller log offsets
Date: Wed, 16 Dec 2026 10:43:39 -0500
Message-ID: <20261216154339.96508-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_074342_283592_320B96C3 
X-CRM114-Status: GOOD (  12.02  )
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

nvmet_execute_get_log_page() accepts nonzero LPO values, but the log
page handlers read from offset zero. In testing, a Supported Log Pages
request at LPO 16 returned duplicate data, and a SMART request at LPO
4096 succeeded.

Reject nonzero LPO before calling the log page handlers and stop
advertising log page offset support.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nvme-7.5 c39d0347ad6e in arm64 QEMU with KASAN over NVMe/TCP
loopback.

A reproducer is available on request.

 drivers/nvme/target/admin-cmd.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index f12d83098644..febf1b7407e9 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -620,6 +620,11 @@ static void nvmet_execute_get_log_page(struct nvmet_req *req)
 {
 	if (!nvmet_check_transfer_len(req, nvmet_get_log_page_len(req->cmd)))
 		return;
+	if (nvmet_get_log_page_offset(req->cmd)) {
+		req->error_loc = offsetof(struct nvme_get_log_page_command, lpo);
+		nvmet_req_complete(req, NVME_SC_INVALID_FIELD | NVME_STATUS_DNR);
+		return;
+	}
 
 	switch (req->cmd->get_log_page.lid) {
 	case NVME_LOG_SUPPORTED:
@@ -725,7 +730,7 @@ static void nvmet_execute_identify_ctrl(struct nvmet_req *req)
 
 	/* first slot is read-only, only one slot supported */
 	id->frmw = (1 << 0) | (1 << 1);
-	id->lpa = (1 << 0) | (1 << 1) | (1 << 2);
+	id->lpa = (1 << 0) | (1 << 1);
 	id->elpe = NVMET_ERROR_LOG_SLOTS - 1;
 	id->npss = 0;
 
-- 
2.53.0


