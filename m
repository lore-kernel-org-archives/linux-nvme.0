Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6DD606A32C
	for <linux-nvme@archiver.kernel.org>; Sun, 29 Nov 2026 13:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=II+Flmc4;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pfX5zRaG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=R5nG14+6f2ve1ylb9aa90Is38RsPYCvddeKou6i0xjY=; b=II+Flmc4hDP+dVX+buc/JG/2wO
	lVYf2NiSGqbk+/SxsaskIutSqjQ6lma1/mbMcwpOtciXsTkX5/TjEf6IXXirDMyJp40kkdsjuOjWA
	X1jlbm/k/1PpeTDz6ZVCCqO3aFM+CuIBhnAWFdGYXnC7pp99s7XUj3wSaot3XDgq+QIm8uTtF8WXk
	YO6AJX/0OAgcjbowBPOXVDf9Xoupexgj7TjtbwCjFjr1BDEojpbAmeRu9zdYO8bhuaJep8YHt3GIY
	5qZvk49pJZqW4TuNIbWLvsnjCn3rwHyjZVIFIwLLyGd/G2gXGsW5cPrjb4jMn7YXWLd0VSJl+I1jo
	qQwRiqPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfKz-000000024vf-3fPr;
	Sun, 29 Nov 2026 13:53:05 +0000
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfKo-000000024uu-0Hnj
	for linux-nvme@lists.infradead.org;
	Sun, 29 Nov 2026 13:52:55 +0000
Received: by mail-qk1-x72a.google.com with SMTP id af79cd13be357-94961d90b79so973797685a.3
        for <linux-nvme@lists.infradead.org>; Sun, 29 Nov 2026 05:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795960372; x=1796565172; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R5nG14+6f2ve1ylb9aa90Is38RsPYCvddeKou6i0xjY=;
        b=pfX5zRaGgQeODDgbEtSTJ5ljs5K32qjVjIHFS1HSApwdSJalVW0j8/T0oMGWXLgwgU
         AMcOjQ5XZiM+oeQrRF7YtHZDJ7uSDdc9s1J/NPRtekElx9OB4l3lrVapGvVoJ/zrVDGk
         Hx4movceUvqpaXVS7XfXxLGfbFMoDyZOxEXJ3WcXDt2GCRTamP5cqxx6HXch0Ee+ks56
         gELZBDsFo47P7T/RAmowQarAaY9sQjMKx5pCxt5381fN2LBP/iXoZlEPUFKs9P+cJoXP
         eFYvdnsH9K85FCmiTZUlXCUvRU0Nt8GhZslxlixhYZ1glNkNSa6enyxu4ihFlKY7D5wF
         F8Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960372; x=1796565172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5nG14+6f2ve1ylb9aa90Is38RsPYCvddeKou6i0xjY=;
        b=mtIlrKmo1/oCihQ5whEhGVA9yld7ltB3bqJjSjL2nEwsNL+PKTazZeC6QoPyjQbo6W
         y64WAzv2Gdd2iHpN+duFbLXCs4MdVrAXWxwXCwp21nvrt0Wu9AcLjMLfhEWXvYvBRuyP
         NwADFKZdJXJBM3nMqXr/Th7naLoyLofa2d7lWpitrQiFfAVZ+kqYNUxbKuSD+pneC3Bu
         C5rnXii47Tv0/22vB2wAdY57CjUexSD7ECyNV7ifXMVxNm2U5jCcfmyhjlCIvrD82/wD
         +lSQpjjmYOQdxQAQn/43D0Bc9+gdyS1c2s9zOuRnnznJXc1JwQCdCq2B9ZixP8FVngtO
         /NRg==
X-Forwarded-Encrypted: i=1; AL+hErGtvTEOGfh7ZeR9yoajwmuG+1CRRI/sKuu0JKKnVfKYW7hQz9W6g7OSD4p1itSRSp447wRPq/mtGt0o@lists.infradead.org
X-Gm-Message-State: APuU4Z8nz59sQY/U/zezHnPD3ttuApLLYVBsqKol2kJ/gAT0DMFM/Nxv
	YpI6Io2GtAp3uwMJYyVRKALwdAP7VsrRXujGJmLroH9ux2HMIBEnV0azpv6MU2oXGjo=
X-Gm-Gg: AZFdTZfsX01gD+eJVCYCliY6pYV/ZNdOPePcklToAa+fWzVtKP6PDQakpAzExDpoUGO
	0TeIp7Wyy0McJ1nc+Hv6p++FiZlESF9R3pFRoUNlEJB5XHUSwkomwaEwFQlmGVcc3MYnWdBP/l/
	qC1GJraKZ6yQoRa/hMnHfYywdPyNJbtvAlcKS/M1tYZ2jC0Yoy8ojHfuDaSJKowCP9M+qnVqVv5
	p9nM9dTOCwMIDgUKMf7tnm82l9/Yccl0Q1E8q23T4IKSJW7gc5Y0VgRUXFTd45mjPCcCOSladdI
	BN84WJyuo0rQdAmWxhEXXJP6UhDhLreRFJYEEIRFrqwyKNhrXUDszkgt1y0Z/yp9TGkV2AOuD9i
	vaKNi4LpUdkfQNd8uw/1+c5DcBR6tLYSD64gyNUx3fSSx79MsvNX8h2xqagKrpO//+FYYy/MDbx
	7DnsVhieXLtg0P2nXxo9SqguyC6TYiDYz/FankVEW1YDl1v6akMaqxSjV2mAz6Mc4T09pTNH5sZ
	qYXN3OygNOOhvhFx1qV8K7cpdD60Yhbaoa/1hBC5N3AjaN3S1YkiOksQSJb2CtDXIEQBcxHZNH4
	Xlj4IDpR4eQhLzL9h2VgOlWtqp83DFQc0VP1GPjs9hY/0p5DhCCQ6CzP3JbskC4p4Cj2pimlZye
	4VA==
X-Received: by 2002:a05:620a:1996:b0:944:9cb:d41c with SMTP id af79cd13be357-949ba95e8d7mr5692491285a.19.1795960372086;
        Sun, 29 Nov 2026 05:52:52 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb397b4bsm2308952185a.21.2026.11.29.05.52.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 05:52:51 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Hannes Reinecke <hare@suse.de>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org
Subject: [PATCH] nvme-auth: validate DH value length when reusing a group
Date: Sun, 29 Nov 2026 08:52:47 -0500
Message-ID: <20261129135247.80697-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_055254_175853_7FAA6CEB 
X-CRM114-Status: GOOD (  14.51  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Stellman <astellman@stellman-greene.com>

When a DH-HMAC-CHAP challenge names the DH group already in use,
nvme_auth_process_dhchap_challenge() jumps to skip_kpp before the DH
value length checks. A challenge with an empty DH value for a non-NULL
group, or with a DH value for the NULL group, then returns 0. The
fresh-group path rejects both.

Apply the same two checks, with the same error and status codes, on
the reuse path before the jump. These challenges are now rejected with
-EPROTO.

Tested on mainline 7.4.0-rc4-g4f069ab1ec24 in an arm64 QEMU guest,
using a test-only debugfs hook that calls the function with synthetic
challenges: both malformed reuse cases returned 0 without the patch and
-EPROTO with it, and the three control cases (an empty DH value for a
fresh group, and valid challenges for a reused NULL and non-NULL group)
gave the same results either way. Not tested over a live NVMe/TCP
connection.

The issue was found by Claude Opus 5.5, Claude Opus 4.8, OpenAI GPT-6
Sol and Claude Sonnet 5.5 running Quality Playbook, an LLM-driven code
review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: b61775d185a3 ("nvme-auth: Diffie-Hellman key exchange support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/nvme/host/auth.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
index 9a3da74dec5aa..c45f88ca5db34 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -219,6 +219,19 @@ static int nvme_auth_process_dhchap_challenge(struct nvme_ctrl *ctrl,
 
 	if (chap->dhgroup_id == data->dhgid &&
 	    (data->dhgid == NVME_AUTH_DHGROUP_NULL || chap->dh_tfm)) {
+		if (data->dhgid != NVME_AUTH_DHGROUP_NULL && !dhvlen) {
+			dev_warn(ctrl->device, "qid %d: empty DH value\n",
+				 chap->qid);
+			chap->status = NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
+			return -EPROTO;
+		}
+		if (data->dhgid == NVME_AUTH_DHGROUP_NULL && dhvlen) {
+			dev_warn(ctrl->device,
+				 "qid %d: invalid DH value for NULL DH\n",
+				 chap->qid);
+			chap->status = NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
+			return -EPROTO;
+		}
 		dev_dbg(ctrl->device,
 			"qid %d: reuse existing DH group %s\n",
 			chap->qid, gid_name);

