Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4B4606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 17:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WrJgd3tb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4SiuWwD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EM8n5gmJ5TWokc67aLjlPdUY9gfpFuCYywQc5oXwmO4=; b=WrJgd3tbX7bDYAcAMzH6P4ym0G
	aKjeH8cNBzRF6NIvm/EkNfmOSM8vZ6NvLiZH9SNj3BeAbizWmP77IeWHKiTTI6h8a9P0/e8iwEIiG
	dd52eBUkY0ETSXF0ZmqIH3lQ/Jg4sI3bcH/aA4WzY8MVRFpYD3Xy05wuyZh9KmD+x1+0zKESJZ1qR
	WaH/nHpnui/fl9hgfvqMmlpNiUZk+FzugZ6eZbiY9ts/8KQ/DMILJhkYb4qPQb44fe8W06rVG3H0I
	mIWPADXcXme2JJZQbs6/EP3kKv5rZZu8BGDBQTVm0n002SzA2tibk0RAh70RRHUL0HNM2jwU0PuBf
	iJwLmpDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVUg-000000001vn-0a2a;
	Sat, 26 Dec 2026 17:23:46 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVUc-000000001v4-3sWg
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 17:23:44 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-33fb4680717so6571836eec.1
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 09:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305822; x=1798910622; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EM8n5gmJ5TWokc67aLjlPdUY9gfpFuCYywQc5oXwmO4=;
        b=N4SiuWwDFNv+QY6qQ4zHGyjeOEnhLLy2NxZcD/GKmQl9kOawODCJkt8izWs2D4EiCP
         rbe5/kNPYn+C4gQshs5mOTLupJwuZWvkOu3fgk1Ze1QxAQUjVY2gQVbaxNXZMxkBNLe5
         Qd+MvVJDm1k5ezR18IWAL959e2j3xt8fwT7uAtaN+KnopR+DBnaSWUiBFZ4MNHNLXkG/
         N1GT88Le4Dd8PakwY8vX2vexyfK++I40xaveh2AoZ7KDIdKwZjt7HFm5TFr/i0Nlot8Q
         NRPhD1BA+PJeivotYRtq0CPt2M7Y9FarwtD1SNSAWHNXCCjnLywV/NEUjBBHbA2h5rTt
         LO/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305822; x=1798910622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EM8n5gmJ5TWokc67aLjlPdUY9gfpFuCYywQc5oXwmO4=;
        b=XhExrFMYKppVmECnGjTD+kGtmcsVgthzCcHmlwi9G/GhxrGKy/l1pklpMTxbd56ikn
         ZF+BT9mlN/yaCXtr40Rf+atD8K5uw0LlquHk7MI41JVmQnmqYr7ONszt0fW3G+sTWaqc
         etjFBR7qapymk6pKwoV0drlItyCHw5erc2RvB8lApctcY9L0eVqTOX/uYGXMEsDjDqnb
         eK8ytGXb6VXzW1eZ57OF4Xo8+ZJph71rQs14phRNB/v8I3kKz5RihuIxazZ3aMp6QDeE
         DgljZjHG1Gf4zL7QCQNK22IeRdX4mRtad1eB8vIMRvTad6GzzzY1gGc+a4aPF5iyqP6V
         rwjg==
X-Gm-Message-State: AB4q+uGRMdYiFAsuw6tDb17iJ2WMAhM1qdJmah1haQpvOnequJf421c5
	9XQsZKj3tyywVdW32ZRQOO6XYiV9ZfPD3fphtKbplOwUqaZtKt3NWGH/3Su08UIN
X-Gm-Gg: AZFdTZfZ2Mb7et69Ek8S42ogVWgWF5whUbNq5zyqADJPg0rO6BOMgXsdMQggJAI8o4X
	PbzVufF3j+WgAHIirg4pUBbrkZwTuH3Qmr6yTXGfbdCDezFvXUlfAcNK6HTiAsbzl+b9xgyU0Z+
	9tbsG7tsbsDZP+ozvWb38IUY5Y7KmUOStC67NpI1I5CxhYPakuvtk9tJG+AkSlsvfsFff1g21Hd
	/IuZGoVuWLSoxuR6CXZohrVxbukD1Q930vlm8eTx68enYeTLL5our8NTC/VGydcJSmcMlAKD4Zs
	ReHH2bqDU05wGvniCEVZm1FpQgBVEulYKk64OpQCvYWoz3Xn0qSTUKY9JzRR8mG7PFvJ2IjPtAk
	UbpL2+2rSyRCLdOiF0zLXBrkqVUHdI4WFlMWU1aHuqdemjQXDs5UlvSZI0uhFghYTsAdDmkBfOk
	AT2yAxlXI77l4LP9hQLfTUHWfuGRCTVkzSyiojG7Hi5eajHZikNAW7Twb1TfJZNTtZifNtCvnqX
	+KidC5WW5p0JRM/S7Gr3aCi4CAH6539fbqrkjOZROTVseCcsvdHaCbIF0lruOsY0Ducx+0Blu2f
	RNTLW+rZb+86nBV9MQ8XzzVR6ju5rv8sJSxd7HDLH/R/HA2qTP68totqNragKPasMc0Sl+UAuPE
	0kZWJPxi3dlbCdxKcHTsjRHEJ7R8WrDOXsJLvc89k6xTJg3z5d6jA8ggJeBijVXJlGLvefA2Tn3
	ZjhBVIoVsfrjqLveRkVTmA/dqQDanyvYhYwiU=
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38b278d06afmr22638648eec.8.1798305821875;
        Sat, 26 Dec 2026 09:23:41 -0800 (PST)
Received: from greatness.localdomain ([117.196.249.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm50123368eec.15.2026.12.26.09.23.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:23:41 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: nareshgottumukkala83@gmail.com,
	paul.ely@broadcom.com,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	wagi@kernel.org,
	shinichiro.kawasaki@wdc.com,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: [PATCH] nvmet-fcloop: fix request leak when an abort beats the receive work
Date: Sat, 26 Dec 2026 17:23:22 +0000
Message-ID: <20261226172322.19991-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_092343_165635_90CE1F07 
X-CRM114-Status: GOOD (  13.12  )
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

fcloop_fcp_req() creates a request with one reference and queues
fcp_rcv_work. If the host aborts the request before that work runs,
fcloop_fcp_abort() takes a second reference and queues abort_rcv_work.

fcloop_fcp_abort_recv_work() drops one reference through
fcloop_call_host_done(). fcloop_fcp_recv_work() sees INI_IO_ABORTED and
returns without dropping the other one. The target never saw the
request, so nothing else releases it and the request is leaked:

  unreferenced object 0xffff8880096ca000 (size 512):
    comm "dd", pid 257, jiffies 4294692550
    backtrace (crc d511346b):
      __kmalloc_cache_noprof+0x4b2/0x570
      fcloop_fcp_req+0xbc/0x620
      nvme_fc_start_fcp_op+0x7d0/0x1a10

Drop the original reference in fcloop_fcp_recv_work() before returning.
The last of the two works to finish then frees the request.

Fixes: 47a827cd7929 ("nvmet-fcloop: access fcpreq only when holding reqlock")
Reported-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Closes: https://lore.kernel.org/linux-nvme/avBz7uOGYo2y426_@shinmob/
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
---
This is the kmemleak reported for blktests nvme/059 with the fc
transport. I have not run nvme/059 itself. I reproduced a leak with the
same allocation site, object size and NULL fcpreq pointer by resetting an
nvme-fcloop controller under direct reads, in a VM with KASAN, lockdep
and kmemleak enabled, based on nvme-7.5.

To hit the window reliably I added an msleep(20) at the start of
fcloop_fcp_recv_work() (test only, not part of this patch). With 10
resets and 16 readers:

  before: 90 leaked requests
  after:   0 leaked requests, no KASAN or lockdep reports

Shin'ichiro, could you please check whether this fixes nvme/059 on your
setup?

An AI assistant (Claude) helped me find the cause and prepare the patch
and the test script. I ran all the tests myself.

 drivers/nvme/target/fcloop.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index b63af3b643a..a9cbcd88b72 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -683,7 +683,11 @@ fcloop_fcp_recv_work(struct work_struct *work)
 	spin_unlock_irqrestore(&tfcp_req->reqlock, flags);
 
 	if (unlikely(aborted)) {
-		/* the abort handler will call fcloop_call_host_done */
+		/*
+		 * The abort handler calls fcloop_call_host_done(), which only
+		 * drops the abort reference. Drop the original one here.
+		 */
+		fcloop_tfcp_req_put(tfcp_req);
 		return;
 	}
 
-- 
2.53.0


