Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DF2606A685
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 08:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kr86u1gt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb2RJucD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PlILe+6fLmL6ReXTk6e7NHckPBtWxeb5CSHVdaPGjMU=; b=Kr86u1gtf9u4JO
	SirFjyAVi+18M/Lzs3dXM2VBUilFT8+cxPTld1FpXsXHz+vODoGGQHWLDgxtMfvdT/zbSZTYCKou2
	5Bqy6LPTjVfMLXRPIj0wMk4euYWnM8RtjficGqiwwkZ45gUCbSQRanbyIjx0cOpdMSnGtp+LTFNZD
	8iApfD8rV4Ho/ZFG+ghq7V27LdbDdVGQkpduW2WuQGBcxs1tQ+ghl0ZgG0LodHYsmm1cj31LufSv6
	A6SY2SVu07zMjtprObSX/qxYfkQ84GZmsdZMH3vhDI8xRUcuk6OkmFG/EXg0b8cjmD+POjIcqGJNk
	OWnDjhuf/6lKHVUoBRTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe70j-0000000G5Oe-3cWD;
	Thu, 17 Dec 2026 08:38:49 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe70g-0000000G5MF-3gzc
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 08:38:48 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so196107b3a.1
        for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 00:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496726; x=1798101526; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PlILe+6fLmL6ReXTk6e7NHckPBtWxeb5CSHVdaPGjMU=;
        b=Lb2RJucDzmIlnDPwhNfRX1kLqOVhDt0K4rKJKbDTmw8lfQPfWCxj6+Rygn9opocBzT
         C//DluIBHl7qm/cgaM/mD2gNsq0fVUId47vKEiQEsTf9uqZFm7XvxZCgchVAe+TjOYvG
         VpDakGeVrmVFbkhuIdsUDMB/Zr82POQ1GMYrF9aqTym4L3psVdhD1hhS7qnXcgPjlLCp
         /9qkT7SRivU26BR/DRcA1T3giRU2AqZS7SIcf6JFtN7yCDgljiUXHXsm0XiwUe/4fcdx
         1L8CunvF7yH/GdkAeYPghisqxGA+wFYn9FihxXSvOO9UQ5veWBrHSenmp5QKzoJ5YlDT
         PAMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496726; x=1798101526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PlILe+6fLmL6ReXTk6e7NHckPBtWxeb5CSHVdaPGjMU=;
        b=edE6ewVev9LtnIYzYM3oetRjn7RFMXY/1VRRxMFL2oH58bf/ya5YQlffigE+RDzc1n
         XJFWXLrpZtR7y+ekUiUWME4RXyfkPL4JGaxlpk8+mKJBwqJrYQ5VR6dvtIy7PjpvQ83r
         XomFYMCNywvPgrEmhIfx8TCk274XvuRp/4mxyMqqCcDMcoufnmeicSjSkx4VaGNlxtpZ
         Ky34nxRmc6Znc9MB5u+dNbNQ68LFFEBTwxNh3V3lufX1vL4TN+FI9QhAGOQkNKFu/MID
         9KWnqvaLpI0OvxR5euFKVqD31AZVascth+9bNjmfc/v74NPQAvt3Bb6HMsrQ706Llcgi
         qxCg==
X-Gm-Message-State: AB4q+uHhE6mSeT1j6xW/B1n2/DhmBYAz7/r9S8GOuEqX7jCiNO8wo+aS
	I9LMtPXxgJBDmyEScFhtjwd4UDAiBb39CiSInl4uy4BnKoqWoB9SdMkPiboCHwq5bRc=
X-Gm-Gg: AZFdTZdVCwnf90k56tzdLeothKU7Smu563YI0WRrWxRtSZE7XlH9fodfqlcSK8aa5W4
	C/o50sUB9Qqs6kKWC+ArrlzKSTr7v9hLKLkU2NXdyfr3KOxJWVPyf9RIsMaaHfs99+MKVbEn5aM
	zhQ2R+ML3qPeuw5gfCPDHAP/VtHWTsY6T0YWAYb8eMY6d/P+rmvxl4twiGDfqLp4i0Nd6Hrlo04
	TG5ggIcZ8tv9YqAFyBbSuQPr+Ld+/QVzTRPDF7pQYxL0Lxe2qW9iDKqLfdxHaq7GIwfo0e31Dtl
	q7E4ywUqMcFSzoFIWfz2e11OsC/IPcYg9NV3HpGTgUpV+R/bAxX0wqECsv4zFx0prhdsLvqYEwn
	HrVI4y3XEzRriAsehdq3vmE1s/4wmV3WTAh9PCPoCMjM7drw7BmLHVBLzUwXG3pPn+XviORk0CB
	pLD3wa5QS1a4Tjzr0vRvb9COoQ09arrzOCdQ+i25KRCPAeUu1fvAVzSddI2K7jyo4rs1nHDDRAx
	eR72a4bilcZWJk3nIpsYVCBjAhy48JyhLU91cg+rxwi9hwgo8lEa/rciS9P7MNawhaFNDR46QeB
	zgr+eMX/Fsjfchi5QtZ7C0zek+aliIUzAIH5W47ipKSbb+cXMLlEkcLTNTKgP/XTAge99ZLleMn
	8
X-Received: by 2002:a05:6a00:3c85:b0:874:705d:f640 with SMTP id d2e1a72fcca58-8f210f1fb02mr796143b3a.34.1797496725930;
        Thu, 17 Dec 2026 00:38:45 -0800 (PST)
Received: from Ubuntu.netapp.com ([136.226.244.164])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm7459410b3a.11.2026.12.17.00.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:38:45 -0800 (PST)
From: Martin George <martinus.gpy@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Subject: [PATCH 2/2] nvme-sysfs: clarify ctrl_loss_tmo_show() comment
Date: Thu, 17 Dec 2026 14:08:22 +0530
Message-ID: <20261217083822.8174-3-martinus.gpy@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217083822.8174-1-martinus.gpy@gmail.com>
References: <20261217083822.8174-1-martinus.gpy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_003847_028010_C96936DF 
X-CRM114-Status: GOOD (  13.99  )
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

The comment in nvme_ctrl_loss_tmo_show() justifies the clamp by the
store-time round-up, but that case is now rejected on the store side.
Reword it to describe the case the clamp still handles: a reconnect_delay
raised after ctrl_loss_tmo was set, which recomputes the reported product
without going through the store-time bound.

No functional change.

Signed-off-by: Martin George <marting@netapp.com>
---
 drivers/nvme/host/sysfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 34ce2e55341d..4043b7e0ef6d 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -590,9 +590,9 @@ static ssize_t nvme_ctrl_loss_tmo_show(struct device *dev,
 	if (ctrl->opts->max_reconnects == -1)
 		return sysfs_emit(buf, "off\n");
 	/*
-	 * The reconnect count is rounded up to a multiple of the reconnect
-	 * delay, so their product can exceed the range accepted by the
-	 * store side.
+	 * ctrl_loss_tmo is stored rounded up to a multiple of
+	 * reconnect_delay, and reconnect_delay may be raised afterwards,
+	 * so the reported product can exceed INT_MAX.
 	 */
 	ctrl_loss_tmo = min_t(s64, (s64)opts->max_reconnects *
 			      opts->reconnect_delay, INT_MAX);
-- 
2.53.0


