Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EB6606A31F
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 23:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qSvrWJER;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=FFX6fPil
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pVmO8X0No+IJSK2L/mXPd953zuaI1x8GauS7X3keFx4=; b=qSvrWJERqJc70q
	yFTgUYV5nAw7rtE6HG51cMhHFIfyQ7qUNIw7dQL8Pt2qc6M4YiWZ/Mg04vJJQhzaQLFV2pJXGnNpM
	xv41AWVJZU0xhKRQObEvGXDq1Nc+kpZBKMgQXZKaxbLahTgRmw2RKjSWUu+mw7CE6k5pRcG0a0TC0
	8vjEZyzZrXJsFrkfEo2TXWpnMPNoTC3AAsEt9rIUq3O7MYGbvLUVOVihIhYS+hBYvVNiFmwGIhnjs
	she2Bsq3Ao5IrVCl2npcynXD6ASwZvvs/s24YxXjzRD1RYMuqsuKgTkmucWywna/eTuBaER2ZW2oX
	wWvAdTpxbs/6KVWITGOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhEvP-0000000GoYn-3SSk;
	Fri, 25 Dec 2026 23:42:15 +0000
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhEv4-0000000GoVH-3gsr
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 23:42:12 +0000
Received: by mail-qk1-x72b.google.com with SMTP id af79cd13be357-9543c361cb3so450853785a.3
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 15:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798242113; x=1798846913; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVmO8X0No+IJSK2L/mXPd953zuaI1x8GauS7X3keFx4=;
        b=FFX6fPil6t7Fc98Hr7kdncMQWYWp3megi/xqenrQdwDgZ7cbjm1AlQivuH8BByws1i
         /HH5KsW1Vx0sBLlj+bslxoWqUtiYm5wCDt3rHLnRkSGbplslLZYlQnpDv2fG923ml3uH
         mK6Id3ENMMt6x+X2BtMWM+Lzap5mnOkKnLrQNzHx7RoaQD/KZhoEhfJWipoFrrCuExEz
         tQZjU03JqsKalWNVPws0m6P+NbkZWEco28HIa2dvNyr9VDGw2+iVFGlJwW52Umt3/b2P
         tey+QESRWSZyKCyl9mNtIVsE5L3p3rW58MbhVg28aNcN7s8ZCe6mnvvuov3GIORT4p06
         wBsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798242113; x=1798846913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVmO8X0No+IJSK2L/mXPd953zuaI1x8GauS7X3keFx4=;
        b=S0Tqjj6JFMM35yJXtOND5te1ET9de/SqYy3Yx32Q//d/4ZQUZNn5pDnfVdVjom2lKr
         X1mWi86uEShjlis7Jp7i4NK7FDMx0GgqYHiIGXaE0OHjwZMTOIAtFJD3FmQOM74jHhtb
         BNNcxQkq29ue0UeHDowXgyphMj7jREHh7k1oC6rdP2pkduqWBgb1AvrFTnBfGralJopv
         ZC9Cv6J2tLZZOJafQIyjPr0MS+ZJQxJF8HPR61qLcLb1oluCdYye/o9A0EKXoKEFCe+s
         SWGEinAbJVvVhd9JGcv8N+SsqayhGZCx39375RpkXopdjA8hAMLU5yA4YDn/4p1k0Iqz
         tHHQ==
X-Forwarded-Encrypted: i=1; AL+hErEXTX0dOBWgk8+u1nLjZ9zde+pC5u6K85Wh591VF7H3Cje8PEigjXKycC6iCjdN48qdJz4xHi1RHgpp@lists.infradead.org
X-Gm-Message-State: AB4q+uF2ZFyWm/+K3lqmHTrCrCkEGP/5cI6MZJWs/elHNp6Std56OaGW
	3JO/0EzPL6KsVtheieXhZT0Al9WJtqGacw9z13y/Kg+xRjROQ3QMa6JYIeyXvAPNiww=
X-Gm-Gg: AZFdTZdyi718MEdNvL15X5ONpiZFs95safoSd+MnFQDqHC72JhPblgkqjymCqm3iVyL
	pjagcvQyZb6QsJg9VUMCDAy41561E/Cu1dB+oKeeEZpnPiuSy/erIWkEdg0q98X7T/oPNzj/7ZO
	QPiSZtDA/kAcMUH9jywMSU9BP2IbMzwbVwzXNuFG6AbGn5VQ2Qaxu9s6ESUQAIZntYlOZuef0kw
	ngA0rfq/HZ6OubUa9lAH6ESyp+lPXnK8P3Re5t6Aub+RXSXBOxqSE5Z5edGZbsaQU0zkAwxy2oO
	73M5e8iEd7MQofq5RAvar0CxpaRAoWub1JwS3hmhOk2UuJN48sgbpaQXu5WvY6wWLwSus557ZsT
	1SRb3HuOCGFq++XPWgiTCciLd9I/XEB4PwLJPWkRhuaOpBVW0orvkMtsbvGkXAhn+8PpnMdmSOw
	1aARoPkP0lfTGfhL9yT3cEjHiip5hkwkxWXpITT77Ar3JzYStpfHrhK3onRxIWVQlaGbOJGaZO/
	z3mKOoo8rkYN6MgBQ8drq6j6AiBsH9JsIJvgo8WrGsVkxZoeQrpMmCZubPWySQBStCk4K6IW/6Y
	EAWYqaIlDrgM6eehEGV5c7O1YPDgadZwbS2i7/pf4l4DOuJpiQTW2xRCabuxthv/C6da4/9z0fx
	mb9RI0tNqjsmsNEizb/gAL08=
X-Received: by 2002:a05:620a:4623:b0:94a:4944:dbfd with SMTP id af79cd13be357-9562c5d205emr2655523885a.43.1798242113597;
        Fri, 25 Dec 2026 15:41:53 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm1595326585a.20.2026.12.25.15.41.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 15:41:53 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] nvmet: support offsets in the Changed NS log page
Date: Fri, 25 Dec 2026 18:41:50 -0500
Message-ID: <20261225234150.77636-4-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225234150.77636-1-bugs@stellman-greene.com>
References: <20261225234150.77636-1-bugs@stellman-greene.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_154155_013706_5685A1ED 
X-CRM114-Status: GOOD (  15.82  )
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
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Stellman <astellman@stellman-greene.com>

nvmet_execute_get_log_changed_ns() ignores the log page offset, rejects
short reads and clears the list even when RAE is set. Return the
requested portion of the list and retain it while RAE is set. A read
without RAE clears the entire list, even if the host reads only part of
it.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: c16734ea98f5 ("nvmet: implement the changed namespaces log")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with all three patches on nvme-7.5-staging 51eeae9c13d6 in arm64
QEMU with KASAN: chunked and short reads failed before and passed after.
A reproducer is available on request.
---
 drivers/nvme/target/admin-cmd.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index 515ad98f39a7..b5a3d5d8f533 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -501,21 +501,24 @@ static void nvmet_execute_get_log_changed_ns(struct nvmet_req *req)
 	u16 status = NVME_SC_INTERNAL;
 	size_t len;
 
-	if (req->transfer_len != NVME_MAX_CHANGED_NAMESPACES * sizeof(__le32))
-		goto out;
-
 	mutex_lock(&ctrl->lock);
 	if (ctrl->nr_changed_ns == U32_MAX)
 		len = sizeof(__le32);
 	else
 		len = ctrl->nr_changed_ns * sizeof(__le32);
-	status = nvmet_copy_to_sgl(req, 0, ctrl->changed_ns_list, len);
+	status = nvmet_check_log_page_offset(req,
+					     NVME_MAX_CHANGED_NAMESPACES * sizeof(__le32));
+	if (!status)
+		status = nvmet_zero_sgl(req, 0, req->transfer_len);
 	if (!status)
-		status = nvmet_zero_sgl(req, len, req->transfer_len - len);
-	ctrl->nr_changed_ns = 0;
-	nvmet_clear_aen_bit(req, NVME_AEN_BIT_NS_ATTR);
+		status = nvmet_copy_log_segment(req, ctrl->changed_ns_list,
+						0, len);
+	if (!status) {
+		if (!(le32_to_cpu(req->cmd->common.cdw10) & BIT(15)))
+			ctrl->nr_changed_ns = 0;
+		nvmet_clear_aen_bit(req, NVME_AEN_BIT_NS_ATTR);
+	}
 	mutex_unlock(&ctrl->lock);
-out:
 	nvmet_req_complete(req, status);
 }
 
-- 
2.53.0


