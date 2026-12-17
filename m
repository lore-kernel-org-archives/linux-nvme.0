Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75267606A68A
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 08:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nHHPV77Z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdJaDvB9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/CDBdoU4ePvJSZFl4HR+A0oT064UL9GGyxbl/eLpBrw=; b=nHHPV77Ze+kHJt
	culxoTATH1wmuve0QodIBN4p8AWtwELVLs/FX1xEPvjNeLCdVmr7mxsMjWVqYWzVFuhk47if84I8k
	n0AmHZxtkBpaLJkEA4emuCMT50VdUepo0qejMjD4nTESddAewD9MWRl7msap6EF1KOC6OUdXsi+7m
	lcdrkpqM0G72dgbdUfjfVFD1LSiEuGcXDq9/IOnz4Huu74zgnJo4KPvrAne1TF94pg4qlS25lnjF/
	+6omUBhRc87oT7wOxLp9R1aLgzhBsfc3I5JED+vp+9Rv1d7FCLHdFJoHUHs/3L57dbw7Ovu4QdDzk
	ge0z8Mynuowth3GIdQvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe70j-0000000G5NX-0NMT;
	Thu, 17 Dec 2026 08:38:49 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe70e-0000000G5Ld-1zmw
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 08:38:46 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8b2f59de176so358160b3a.2
        for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 00:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496723; x=1798101523; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/CDBdoU4ePvJSZFl4HR+A0oT064UL9GGyxbl/eLpBrw=;
        b=QdJaDvB9yAo8i6QJhkSopTV7nHzxLXhYh+nDH+OQtWa+hAEBxa8YffdW6EBNRZ3j4j
         9gO+zvKa+P3of6jKqYHvZbBq067nj1mtMEODOo9P9me7Zd0UGsmv+EsyMG185ck7+OD+
         M/j/8kquj7qP0PT50x/gKfeT9J+rHDeTFwzAjscv7/gi/mbBnKE7cSZp9eLo4xt5UfTR
         CnMlRauWdxnhD/ddSy6sMZd4KRbRXKZpX185MAeAnnVxqJ74K4a6CkIoLHrXMJTjvhwM
         hEu/NJiYLAk5F8GTgIjJajkGspRqB2iSz7zAuFGSMDPRExhOW61KVBI1RLR4dBd6CqsA
         H1CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496723; x=1798101523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/CDBdoU4ePvJSZFl4HR+A0oT064UL9GGyxbl/eLpBrw=;
        b=b5ypGZx5USaCXcp++FZJz6+uthMs3N+3pXQfeL8V8hudyJv4YxtYCwXbj1zOYdPtWX
         bf7YxSzWF7161PxcciGlZbgGN4LPvt1Wg5tO9fsupGO0zqBMQ1uapZEv1aSdVgn0c0r9
         OeVUFso/IW42UAyw7rxHc0oYPROgJ+DDNCkAnmlg16jWTucQI6y9eVqUAQau/uF2NZ3R
         l6GQgw4T0wt6yaiIKfqeWGAa6Vj5oMryVy5t/th1IP4mWFAza5dYuCDmwpKulsp3uC9o
         ggqD3xXRfDxOEgvMtU/4Bn2ZMHNf6miEWczC1od+Ou1LlPq/UHUCmPyXwLyjiM/cziVX
         N2YA==
X-Gm-Message-State: AB4q+uGjSDWayZy5iCWpgkLlQdSlKankXFADp9G/JXT3deose311SbHl
	s4ztUulZixGwdmSW71l/cATxSI+hrSzWHVj/x01djK/+cu9fztJDhekgKH6VS3FeuXc=
X-Gm-Gg: AZFdTZfK230HTXDfUWj72Ve9FiC93GRh6jsTz+Nn0RY+jcN2g1ppDjQlzi6e68d0pbg
	vWk7A9OIlaPdK/ZPxAx/V25YPtxoHW40oXY1YyGrs4BKkNxGX+9WKQYpNQJVj6nndJ4l26s3APO
	gZVqZ3wjhpWp/KM6RRvZzYBfgXJ4S2LX1kHI3SlaLB39ah3ZTcMJu9k0Wj/zBcp6KlpUD/Sgk/A
	Dr7u0MqyPA4iQ4xGsh4+pDnZZ+cI5KioS9GoVnZpLehaPjgcDpP1KfFLNT3OKgJNKy5e9OD2Ehi
	TUTGn16p6umUwABp5GfBgMcaZipqbefzoGnuQRAnpE6H61vSOU3qRiNHAsqUEgknqVnp0L5SR6C
	g4GOLIGbid3JEd1bE5JUF9yDqWdWM+uJL37gtGN7vgjUxBX5JTxyW/7mezsCUpYbBsJ6gy87rek
	KQxIBE+HCXmzmxntyIll090jPpUW70IlsEi68jmYknMug70Y5kFPnhfylbo/mBDFpnrums7+MH4
	YH+D1LJmujKfo30uZnBQNLRbeuvIIv2tyspNOp0RcZK6sKXXXcWIzwMFgWOeruEfPYoiyRZgyFR
	naZXTzjD4gihzu8nZQCQpTCqkTmDgXgcxdZ4Gq8kk2GFORJP3W34Hf7kKoRzonLqRElen3OP0aL
	p
X-Received: by 2002:a05:6a00:997:b0:8e3:8df6:2d82 with SMTP id d2e1a72fcca58-8f21279c9b1mr921053b3a.27.1797496723405;
        Thu, 17 Dec 2026 00:38:43 -0800 (PST)
Received: from Ubuntu.netapp.com ([136.226.244.164])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm7459410b3a.11.2026.12.17.00.38.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:38:43 -0800 (PST)
From: Martin George <martinus.gpy@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Subject: [PATCH 1/2] nvme-fabrics: bound ctrl_loss_tmo
Date: Thu, 17 Dec 2026 14:08:21 +0530
Message-ID: <20261217083822.8174-2-martinus.gpy@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217083822.8174-1-martinus.gpy@gmail.com>
References: <20261217083822.8174-1-martinus.gpy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_003844_517329_24645A31 
X-CRM114-Status: GOOD (  15.69  )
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

From: Martin George <marting@netapp.com>

ctrl_loss_tmo is accepted up to INT_MAX in both the connect option
parser and the sysfs store, and is converted to max_reconnects via
DIV_ROUND_UP(ctrl_loss_tmo, reconnect_delay). nvme_ctrl_loss_tmo_show()
reports it back as max_reconnects * reconnect_delay, a product that can
exceed the int it returns.

Reject a ctrl_loss_tmo whose max_reconnects * reconnect_delay does not
fit in an int, in both the parser and the sysfs store, returning -EINVAL
as reconnect_delay and fast_io_fail_tmo already do. This completes the
bounding of the fabrics timeout options and keeps ctrl_loss_tmo within
the range nvme_ctrl_loss_tmo_show() can represent.

The show-side clamp is retained, since reconnect_delay can be changed
after ctrl_loss_tmo is set.

No functional change for in-range values.

Signed-off-by: Martin George <marting@netapp.com>
---
 drivers/nvme/host/fabrics.c |  5 +++++
 drivers/nvme/host/sysfs.c   | 16 +++++++++++++---
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index c1a23757f642..d89db7302ab0 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -1097,6 +1097,11 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 	} else {
 		opts->max_reconnects = DIV_ROUND_UP(ctrl_loss_tmo,
 						opts->reconnect_delay);
+		if (opts->max_reconnects > INT_MAX / opts->reconnect_delay) {
+			pr_err("Invalid ctrl_loss_tmo %d\n", ctrl_loss_tmo);
+			ret = -EINVAL;
+			goto out;
+		}
 		if (ctrl_loss_tmo < opts->fast_io_fail_tmo)
 			pr_warn("failfast tmo (%d) larger than controller loss tmo (%d)\n",
 				opts->fast_io_fail_tmo, ctrl_loss_tmo);
diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 65850d38337a..34ce2e55341d 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -612,9 +612,19 @@ static ssize_t nvme_ctrl_loss_tmo_store(struct device *dev,
 
 	if (ctrl_loss_tmo < 0)
 		opts->max_reconnects = -1;
-	else
-		opts->max_reconnects = DIV_ROUND_UP(ctrl_loss_tmo,
-						opts->reconnect_delay);
+	else {
+		int max_reconnects = DIV_ROUND_UP(ctrl_loss_tmo,
+						  opts->reconnect_delay);
+
+		/*
+		 * nvme_ctrl_loss_tmo_show() returns ctrl_loss_tmo as the
+		 * product of max_reconnects and reconnect_delay in an int.
+		 * Reject values that would cause this product to overflow.
+		 */
+		if (max_reconnects > INT_MAX / opts->reconnect_delay)
+			return -EINVAL;
+		opts->max_reconnects = max_reconnects;
+	}
 	return count;
 }
 static DEVICE_ATTR(ctrl_loss_tmo, S_IRUGO | S_IWUSR,
-- 
2.53.0


