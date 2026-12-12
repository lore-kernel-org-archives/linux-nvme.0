Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259D8606A32D
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 17:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=32A+6wZb;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mz+neUi2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VVMRIOhFJ+hV3Iif/c5MhVZmRzHY2nWm2Dko+EJ71QU=; b=32A+6wZb4iuBas6VHFljXBt+Cl
	lQCs7RId9D8lNlOVzATO/tW7LwqScMfAlAKdFKDnCmjZUjbQji43dbMEoxxFJcd9KvVzph68JW09X
	DYEhWdL5KXEDUBmVXKVogoW2Ir75eBHraFTiXESIuzOaAvrE88oX3YTmxXO30lN5IX9xQYYA2CWq3
	Iifn3lP7Xk98RzK9o9Z/Rx6NY4Cpv4/A0PGjt5dFq7SXbor1C+2CSYwqgjiU1ReR8abnB5APoOdeD
	qT6bJ71H7OqOZE2vbhfPYSsdeNZKyqq+uKiyt98FCsEkh+fVpMmDwYitul+DtP42lMp5ED1A/N7w7
	FqUafYkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRN4-00000003Ndh-2NKA;
	Sat, 12 Dec 2026 17:58:58 +0000
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRN1-00000003Nd6-2pJ3
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 17:58:57 +0000
Received: by mail-qv1-xf2b.google.com with SMTP id 6a1803df08f44-92123f02faeso19522516d6.1
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 09:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797098334; x=1797703134; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VVMRIOhFJ+hV3Iif/c5MhVZmRzHY2nWm2Dko+EJ71QU=;
        b=mz+neUi2kPbmul+w8f7Uu53nyB3hAgg4xnfxFKATLFMnXLF6+uXm4jOZgCCaOOkglv
         cdgiLmbXGx2TDTAzSE1KC6nJWoIjXpEDG3RaDUtYUqi2QGGzQr1Rez7SslIBIdZ5WMSY
         M2icK77LE3iUk7gw82QkfwxajMJ0W72fhx58XGizSZGCDkRSSrjvGzWK/vuzkfDYqUZn
         Dhj+CsDfDokKPUHDHLEX7wn9eRT8fvph7oAtjny54DFPC3kNOgwgm2VS620K8ekiB9rj
         fPX+kWQ4c6MxfwC81jUI7K+yI2WZ6m1VetlsLZtuAjovRrUTqD2y0cMiLjhhjlahlq76
         5ihg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098334; x=1797703134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVMRIOhFJ+hV3Iif/c5MhVZmRzHY2nWm2Dko+EJ71QU=;
        b=B+s9q8P39RSYje/WI9CYCJGF6ZHDaNOttJ1uVTla7W0TwuLiocAWaE36abAEbFIGjj
         PYknYN6rUE4ZtMcDZvOh/Ghb2mNCq4BqyQ5IlwmRRnfiF7UzYA79IZxwVjb/jyk2Vrrz
         ljsnKiSGr5Op7LBEDx/toGe2xK+jfXgVJzikcl7sexxnB4tRojKcnYC+xpIFWb58F4Lf
         2qtlOcuZ/l+VC+7c+l98+scn2H/nJvBxhQPzDEqPBkhR8bB5Dpvt7nBvftFL5d8zA5C8
         O2IijDQWAyDZUOcz4u3eX+HHPMs8QZnFpssUg11onjGf5JRS91oGu7Kj86CIw+eXxPjZ
         CWrg==
X-Forwarded-Encrypted: i=1; AL+hErHTkhm1b9CmYFWBfMPHFaBa8NMHT4J5fVF/iOGgNGZskCTnGAzHMcLG/fg1CacwDJRlQvqM3vHx12ji@lists.infradead.org
X-Gm-Message-State: APuU4Z/a3Ia3h+4Ky0j9UF4KRAtsdQ3Gv4epgiW526SDgjLEAp35Se2C
	eQX+JY3P21A7mRelvOqITDw3V1HtsAlnkZyZ50LtCETS/Afg6JheVZQZKjtwnkhKz6M0qUKzQBA
	+PSE6L4o=
X-Gm-Gg: AZFdTZc7iI33gKBEXeCKgUTfWIVBhLoI0VzDkVK7VKjXeYSMq7n3vg97pxWfV/IC53U
	saWvUAPdNqxGT1t7O5HeyCs8nLMM1G37ZFrGMFeKADjK5aWA6A4kViVVNr8rdQjy2OU4n6LlNkX
	k4vO1vIgfsJ/JbLhQm+wSjx/twmFpRL6FoOvKERr/WZ5Nh7ztWYuAndundm0Mn77M98B5mdgH5P
	bBenugcw44+cu6ep5QBp55BY3bUfjRVAXiFBIQIFh1oLj2A2i3yuigJBeYY5gacRWICBvi5Jdkj
	oMIeRbfgl1j9pY78g1IfpGtrVp+oxbt+baMU7MijBYJgqC2d6Yl8TJXl+rHMnONSqCLr+5i/5KJ
	oHfUd2mvpcnM4dLsDz0X+K1G3nqcya3I0NKjJEVhV597C5kYr7/62MWAQoE50GE2u4DZJ7gwvWB
	H5QDGbck8MAcLJlCO8ZhSaUXwvAEAqWNtXc2ziBtqrEnntwwlAYmi9GTAVRybO9RhYKn7Vj0ZgV
	3crGw8cjm3PF2HY3s9OCJpP9irIyjDftOO5fKDAjX8iIW78wIGHTcpagt3jqbNhQQBJpNQ7+aRs
	hT/oG+mzcemKbk58oXFlHQagQsvdWd6WqxIXVBTZzbQSOTUJ+EfVsTgPW6zbqFtja+nxQGsysHF
	KXw==
X-Received: by 2002:ac8:5dca:0:b0:55d:1944:a2b9 with SMTP id d75a77b69052e-55eab5c43d1mr26473891cf.51.1797098334000;
        Sat, 12 Dec 2026 09:58:54 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a5638d6sm42446631cf.5.2026.12.12.09.58.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 09:58:53 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvmet-auth: keep PSK inputs until AUTH_Success2
Date: Sat, 12 Dec 2026 12:58:52 -0500
Message-ID: <20261212175852.36779-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_095855_764773_B8FE089E 
X-CRM114-Status: GOOD (  14.72  )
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

nvmet_execute_auth_receive() frees C1, C2 and the session key after
AUTH_Success1. When a host requests secure channel concatenation with
bidirectional authentication, nvmet_auth_insert_psk() fails with -EINVAL
because it no longer has the data it needs to generate the TLS PSK.

If the queue's SC_C requests concatenation, keep C1, C2 and the session
key until AUTH_Success2. Restart the expiry timer so
nvmet_auth_expired_work() frees them if AUTH_Success2 never arrives.
Don't free them if nvmet_execute_auth_send() rejects a command while
waiting for AUTH_Success2.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: fa2e0f8bbc68 ("nvmet-tcp: support secure channel concatenation")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: Use the queue's sc_c instead of ctrl->concat to decide retention.
v2: Keep the inputs when nvmet_execute_auth_send() rejects a command.
v2: Rearm auth_expired_work after AUTH_Success1.
v1: https://lore.kernel.org/all/20261211184452.74067-1-bugs@stellman-greene.com/

Tested on nvme-7.5 in arm64 QEMU with KASAN and a host patched for
bidirectional concat: no -EINVAL, also with a test-only rejected Send
and a forced expiry during AUTH_Success1. No TLS connection completed.

A reproducer is available on request.

 drivers/nvme/target/fabrics-cmd-auth.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 8b60065cbc2d..c9a8db109607 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -29,6 +29,7 @@ static void nvmet_auth_expired_work(struct work_struct *work)
 		 __func__, sq->ctrl->cntlid, sq->qid, sq->dhchap_tid);
 	sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
 	sq->dhchap_tid = -1;
+	nvmet_auth_sq_free(sq);
 out_unlock:
 	mutex_unlock(&sq->auth_lock);
 }
@@ -414,6 +415,8 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 		pr_debug("%s: ctrl %d qid %d nvme status %x error loc %d\n",
 			 __func__, ctrl->cntlid, req->sq->qid,
 			 status, req->error_loc);
+	if (status && req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
+		goto complete;
 	if (req->sq->dhchap_step != NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2 &&
 	    req->sq->dhchap_step != NVME_AUTH_DHCHAP_MESSAGE_FAILURE2) {
 		unsigned long auth_expire = min_t(u64, MAX_JIFFY_OFFSET,
@@ -633,7 +636,17 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 	status = nvmet_copy_to_sgl(req, 0, d, al);
 	kfree(d);
 done:
-	if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
+	if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2 &&
+	    req->sq->sc_c != NVME_AUTH_SECP_NOSC && req->sq->dhchap_s2) {
+		if (!status) {
+			unsigned long auth_expire = min_t(u64, MAX_JIFFY_OFFSET,
+				(u64)(ctrl->kato ? ctrl->kato : 120) * HZ);
+
+			req->sq->auth_expiry_active = true;
+			mod_delayed_work(system_percpu_wq,
+					 &req->sq->auth_expired_work, auth_expire);
+		}
+	} else if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
 		nvmet_auth_sq_free(req->sq);
 	else if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_FAILURE1) {
 		nvmet_auth_sq_free(req->sq);
-- 
2.53.0


