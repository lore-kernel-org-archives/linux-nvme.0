Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E69606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 19:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o1hw6bWI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUXoZcNw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZZ6FRKNv4hG8zKk1uUGMaI0QptdW1ApCkVBDjfihVsc=; b=o1hw6bWIX+RBUmhvpkDMeKwJsw
	bEE9eAOEL9Wpl2G1AeswSCLBysf9KyWZ274izE5HPCEW8gR0EofOd4Y8PVbkksh5FsFNex6rNRdr8
	0+oI6lwuvVLzXcEZVYqdrF6WD00kYwVk/lyAibtLZVSi81i52JJNHSCUiELVKIhYXszGefZVHn9vz
	mC5itoRSGkjNrnQn5YsuvDBM69auxD5Pk2HMgTC5bCMjHdtrm1VaFr+aINSgH+rOUyPBzkU6gJBtF
	L40XX1D7sxlJSIMz+i3MeRZkeNZQjiLICCjpNEa8bqw0DBje6LhsYQD7BXLy3yc54yqw2jvAAsxvN
	cTzbBTfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXJw-000000007Kh-1fBV;
	Sat, 26 Dec 2026 19:20:48 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXJt-000000007KK-0iug
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 19:20:46 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-38aa42d64daso6944899eec.0
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 11:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312844; x=1798917644; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZZ6FRKNv4hG8zKk1uUGMaI0QptdW1ApCkVBDjfihVsc=;
        b=AUXoZcNwEDmfJWpXwKhpyZLGyh1zeGkhA13+nsdxrfV0Fgm62JSVvO16/zNaclQkyG
         xKPT9MS1kVEI4Fr0V+6/Pi3qo/Sm5myHU3L3yAQgIiMiKGH/2Iu7fbpb8+XmYWb9x4gj
         oP6jhqoWpmKXan0QEMy5/cOovSRG4H9DrhpdtiLKut9aFgQajRySdv0fTYGjJGA97Dky
         24FB5xMajgv6w0IMdrMGpFEY7ZlLei0MEEu70cdBwS036fRykaeNzyX214PJB/nQu0UN
         JFGjmfoTCjPSRmGaWKd3WlcuJnVIUjIRD5GUvWRSPbYeP7KSmt89va+FAOfoOdCfJAxH
         ZPiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312844; x=1798917644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZZ6FRKNv4hG8zKk1uUGMaI0QptdW1ApCkVBDjfihVsc=;
        b=lLQSzT89z/m0m4B84KW3FIy4HpdaSBuvvVAsJwvirdCZfgs83ZcRRR8kT+6zRYI8E0
         wYZIg4wjH557kqe/EaHOM+xw4rz6H8/Hd7zsaIGLEfBN30rLjWIWHThW0PZsDPFT31gC
         g39AzqG3bA6MDVFw6TqleGV63Am1Zxs6w/c72KMWa4l7Yfas0AqZ/LNTUL6xD9zMeAgU
         76nqOQnn9b9eBHla2JSompjRn5Ft9v0jb0QTwtLtx9v6VLE6joGd4ypBbELjW39cx+/b
         E4kKf+5T4o+vHt1JDd8TKPBbSciQnqYjIyn6Vj8f/GbmzxaIwSMgahGJBS9gX6NJk5Sx
         a5hA==
X-Gm-Message-State: AB4q+uEH0ppks8pbSEkjBBmhrhprteqHTbkBSGNagopMexcaVleMHIeG
	yoHEGR3qbHL619Z82Hlio7lvIeSgd4GYmpglUZrQGnXpCC+gGXvHe/Ldb1KPy5pS
X-Gm-Gg: AZFdTZfgQi4e1lP/1U3Wjt9USQmMjglqc3St6io5z2TWf504evgtTaGwymLFOlv9Csp
	bc3icdxj/c/JudaasgdooUTjE+0GnVYsKVaA2mUcMCkPSkLRIpR42Lt05+22SYpKSt7OsV6vKK5
	AeBOSZWpJcX0nMp6CsWvpEO5hW5cJ+hVBS01yBGgvpRMtVga3Wa5f+JtaRdCF7Vo04fduUIZKVN
	ummxkzEeE9BJxYzaU3v2Uq+xpKllqoSYxER7u8jS4ljqL816t7usx7JM0hzoj970KEll+0O3Gw7
	IcrsH7O0qbzeQ009/HHoFn1YUMxcFsYhALeIdpkhfmmSNPhIugDZVq7xwwkxnsav8dZ4ICVJ3hB
	mBrO9YFTdqypU3oA8wRJ7Jk8D8z9C86qap7Dro5fT7PN63IUt2Lsf/Z7JbdxiT2mDSO3XBRWSwl
	V/QKugWJPxmM+rWs2+Dai0Ua3gmDHpNA2PUMMVb821m1AS2zMVR4jse/mp0KcoNuiVyc65v9yuQ
	AJKpqPw7AJMhQfvbgW/pMWaTnPic7SDTmXTopdBBvMhbND31J2Z5OnovQvf0tbLAsaiby18KaJr
	aIHYChN94YjqmBoSxwcVGqSJ27+OsS7wgOsfuwdnN7EO3qexl89XO5LGxFLGx2g6OD0f2zTrY8f
	qpK2Wrfj2knuMNKhPGTJkeb9XAVSsq7fKM34SQArD1LEd9qgW52OYuAwZaY9oMu8xpEk6FygGDP
	M1T1WyvLBt3q/lWbSforiKXnpU2NYFLFlTMh0=
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21d1 with SMTP id 5a478bee46e88-38d013b2501mr20588656eec.17.1798312843832;
        Sat, 26 Dec 2026 11:20:43 -0800 (PST)
Received: from greatness.localdomain ([117.196.249.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm41524505eec.1.2026.12.26.11.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:20:43 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: nareshgottumukkala83@gmail.com,
	paul.ely@broadcom.com,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	wagi@kernel.org,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: [PATCH] nvmet-fcloop: do not complete an aborted request twice
Date: Sat, 26 Dec 2026 19:20:19 +0000
Message-ID: <20261226192019.47418-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_112045_217460_EC6AD811 
X-CRM114-Status: GOOD (  15.30  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If nvmet_fc_rcv_fcp_req() fails, fcloop_fcp_recv_work() completes the
request to the host. It does not check whether the host has aborted the
request in the meantime. In that case fcloop_fcp_abort_recv_work()
completes it as well, and the host sees two completions:

  Oops: general protection fault, probably for non-canonical address
  KASAN: null-ptr-deref in range [0x0000000000000188-0x000000000000018f]
  Workqueue: nvmet-wq fcloop_fcp_recv_work
  RIP: 0010:blk_mq_complete_request_remote+0xd0/0x8f0
  Call Trace:
   nvme_fc_fcpio_done+0x3fa/0xd30
   fcloop_fcp_recv_work+0x279/0x390
   process_one_work+0x8e6/0x1640

Check the state under reqlock. If the request was aborted, leave the
completion to the abort handler and only drop the reference. Otherwise
move it to INI_IO_COMPLETED, so that a later abort does nothing.

Fixes: 24431d60d3fb ("nvme_fcloop: rework to remove xxx_IN_ISR feature flags")
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
---
Found by reading the code while working on two other nvme-fcloop fixes.
The patches are independent, but I tested this one on nvme-7.5 with both
applied, in a VM with KASAN and lockdep:
https://lore.kernel.org/linux-nvme/20261226172322.19991-1-soumyadipsaha1990@gmail.com/
https://lore.kernel.org/linux-nvme/20261226181229.28775-1-soumyadipsaha1990@gmail.com/

The test unlinks the subsystem from the port while the host reads from
it. To hit the window reliably I added an msleep(20) before
nvmet_fc_rcv_fcp_req() and counted how often its error raced with an
abort (test only, not part of this patch). In 15 rounds each:

  before: 262 races, the kernel oopsed many times
  after:  338 races, no oops and no KASAN or lockdep reports

15 rounds without the msleep() are also clean.

An AI assistant (Claude) helped me find the bug and prepare the patch
and the test script. I ran all the tests myself.

 drivers/nvme/target/fcloop.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index 7ad2e947318..0250c99751c 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -700,7 +700,19 @@ fcloop_fcp_recv_work(struct work_struct *work)
 	ret = nvmet_fc_rcv_fcp_req(tfcp_req->tport->targetport,
 				   &tfcp_req->tgt_fcp_req,
 				   fcpreq->cmdaddr, fcpreq->cmdlen);
-	if (ret)
+	if (!ret)
+		return;
+
+	/* If the host aborted the request, the abort handler completes it. */
+	spin_lock_irqsave(&tfcp_req->reqlock, flags);
+	aborted = tfcp_req->inistate == INI_IO_ABORTED;
+	if (!aborted)
+		tfcp_req->inistate = INI_IO_COMPLETED;
+	spin_unlock_irqrestore(&tfcp_req->reqlock, flags);
+
+	if (aborted)
+		fcloop_tfcp_req_put(tfcp_req);
+	else
 		fcloop_call_host_done(fcpreq, tfcp_req, ret);
 }
 
-- 
2.53.0


