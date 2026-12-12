Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CBDF606A33B
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 03:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xvvg23wn;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bkb7uB12
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=I1Rz8s3YF64jDeRlhQWXu7BRCHZ7PhmFeax3qQ3ZQXM=; b=xvvg23wnqseny3E9Z19+7mGbMs
	DfAauI2VZnFcXWw9c87Kz8aODjlhOWZLayiwQE6KLfsC6+ZbOV8TVE3tFBXk3cMZCanF6HFfsvtZJ
	MvB5qolq5pmACwlt9wdOR0TFs2yrlXRBUqlo2WrhpFWsTHkoEvZ+WCkyjLZyBPavo+XyXbZD87Tez
	ujN2J+V4RiIfxAR2t5QV8el7SnCOGVpB6NOjXwXbDtEc/qdi+WTY/vwG05KYOS3ldMdgBPO9eNjPb
	D7ExubzPQz+Qxj3Urs+cZJMrK54Hc8f+K3suJSOyloZOot+bE4FewlDwRYqv03Gj9GO0d0XSxxkpM
	S9y5ZQqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDiu-00000002ONx-08nn;
	Sat, 12 Dec 2026 03:24:36 +0000
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDiq-00000002OML-2Zoo
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 03:24:34 +0000
Received: by mail-qt1-x830.google.com with SMTP id d75a77b69052e-5365f9a04c5so18986381cf.1
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 19:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797045871; x=1797650671; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I1Rz8s3YF64jDeRlhQWXu7BRCHZ7PhmFeax3qQ3ZQXM=;
        b=Bkb7uB12LSf1DZfr+Q8UDfzxW50dYIJm0J5FcLXaQj6EL1x3BdsEInH2aAnPjrs4U2
         wkAZTOIfOZNiMm4NHqy1OKiw5Lx0LRL3saCfXkdXNNjh81XjXMwOS3+1FRv4EqPc4Eav
         ItDxyBl8UWvZI2WDa4H6zUjEfIB428pDTlhBb7qi07ENpLRKd4iHqUgDkWL3BGEJyTHO
         g4IXkC2IxOhg/HkV/c36OqHwWyEZ8sOo4yIv76brI/iXtnKsWq/9mKsA4fLR9exu++na
         v5v3IfMiVZVVhdruCZ1lglspdgIclQFuiABwqXO7PKeZgXwa7KWUhadBaJ5EXt2NEHC9
         l2NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045871; x=1797650671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I1Rz8s3YF64jDeRlhQWXu7BRCHZ7PhmFeax3qQ3ZQXM=;
        b=s7/16j47FqiqrD4sFeKIaWrooMVhqV4Phs53eiIbW6WpcvVlCgfX7CZXnQlsddoo8w
         pbc3iqp7DV2nkxeDAI+1IygynHOVq4ZqFA+On0ro1N/+UK7H2+ydRsoKyarkSMD0AR2i
         IIsxCmuVnbBZzhX/gari+NNBXJeN8wKeNPQteGU+xhlvBaissTy+rGVCaC3qxroar+zu
         hWLpWblau2TsqFQeaiaTY/HqeqIMuHhwMZbwqdSXNOsRZ5qZBLQ8bnuLuXMXG+FC4j0q
         BxrWaRpRnRzdKxQch7Uuqf62yDiVnhEKIhgpGBcMzuByh1Oso6BPs2UauwxRgIMqvI3X
         2qug==
X-Forwarded-Encrypted: i=1; AL+hErE8HUjMqnPWYwRG+4fBFgv3WYeuyZ9tefvSr3xt7yfLW5C7hTVwpyjljL+OPjWMopLTseAhfYsAx7zA@lists.infradead.org
X-Gm-Message-State: APuU4Z86LaAjLsV86NFWB2iv3+yaUde1mz8OE1D9DEspGBa/MUoXsYBh
	AGdNlxEdl6QV4QjE+5giT0a/kcDKbk+7JwDEwJwGOe/4vIIjKkdJCfZaHPpiY/CL7+o=
X-Gm-Gg: AZFdTZe7JLAFmPx20VbeJMW5F/mp4J6c5WyX8T6rtMFAyJDS1qJ5trxPdl0kPMT+RoM
	Rlo+8SS7FtpQrKqXywrtfsFekrSmNH8dkDJG4MNDdtlRWbZQPU3Jv3PHCmAJJmCMOFuP9F3OxVE
	yyT1Elh8WKQleXb/F6O77SnURTs9gt3lGNQJ6Im63a6lB8GrKsWUALbOuVmFKaHAFNnrM0NF0TA
	xsGcQm/0kGoDCOYrJTuV9UFTmkiNpFtFh4PGn/xAcvChr0hph8X2VQkzTPvqGD4P9FYdQdhX8eU
	UrETGDUhPis50OH5XFEVkpczYL6YdrEokoXWjgPeatLvcpEaPQrjUpb8xIILg9XYU4gnNWG99F4
	mRk3m041noZJOROJTBoYTMhs+IyhrpaUCxzpD++EWJ7NfaJwkSLbN6HoP1SVEDw/Q4z1f81pv1M
	UI5XeJlQhX9aP1NU1QaoRGZsxiHSeJVtUuTBKgEX1BYSi4yTv++6UGXmq+/cklw5LGRErE9blRZ
	x2iSEJRI5/CQa8i2dzaOCkoJ+9sMefmaBItHmwUyb4bbnSChEHwrl7YfGKbQ4IL/5BhYbygQ/RC
	kyzrS5hywo6EDmgVcov6tio54BejLYCseAVZkJSHwsB+M9BcUz/LsBz1xuFcvv3b1S1B9diJBIy
	35A==
X-Received: by 2002:ac8:5fc3:0:b0:55d:2caf:ae85 with SMTP id d75a77b69052e-55e990e1409mr77959551cf.18.1797045871213;
        Fri, 11 Dec 2026 19:24:31 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761db9sm30146141cf.11.2026.12.11.19.24.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 19:24:30 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet-auth: reject a reply whose C2 equals C1
Date: Fri, 11 Dec 2026 22:24:30 -0500
Message-ID: <20261212032430.8917-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_192432_685510_2A87068C 
X-CRM114-Status: GOOD (  10.60  )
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

The DH-HMAC-CHAP spec requires the controller to fail authentication if
the host sends back the same challenge it received from the controller.
nvmet_auth_reply() doesn't check for this. Compare C2 with C1 and return
NVME_AUTH_DHCHAP_FAILURE_FAILED if they match.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN: a test-only
host change sent C2 equal to C1, accepted before and rejected after.

A reproducer is available on request.

 drivers/nvme/target/fabrics-cmd-auth.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 34c2e14d0bd9..7f9f42592788 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -216,6 +216,10 @@ static u8 nvmet_auth_reply(struct nvmet_req *req, void *d, u32 tl)
 			 __func__, ctrl->cntlid, req->sq->qid);
 		return NVME_AUTH_DHCHAP_FAILURE_FAILED;
 	}
+	if (data->cvalid && req->sq->dhchap_c1 &&
+	    !crypto_memneq(data->rval + data->hl, req->sq->dhchap_c1,
+			   data->hl))
+		return NVME_AUTH_DHCHAP_FAILURE_FAILED;
 	req->sq->dhchap_s2 = le32_to_cpu(data->seqnum);
 	if (data->cvalid) {
 		req->sq->dhchap_c2 = kmemdup(data->rval + data->hl, data->hl,
-- 
2.53.0


