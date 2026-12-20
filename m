Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9091C606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 14:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SkX2cWyI;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nRg0xW4U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SVzdb5h4iQG2E6ITgnBniSNLa/gvmeFUhTyUOu+IInU=; b=SkX2cWyIIFGIKfs1m5K0yQZGx3
	KXHSnLC0ERvPWcwYuOGNQNM1GhYUgRv1w/eaVIzN1yrmUrCtoKvpd2QZ8RdYlw4UO2ssFdVqK4DfV
	l8v8zTGQamJlTIQnmmuW8JBkHlrnNK54/ZIhCqxCPtALb1WslXGJi8J6c89M9Arv5tUbUXmiYXLCR
	80hUrQhoVw62i2OiXbHyD9u6gjj5Xp0tM7rDj0on/giO1UVZBndY/X3wVUbZr9e9MY0fXX/UMCM2t
	twdGjrg181aNCQdQenQzdi9LXEICMK4EreJPMQJDPqTpE0WPSXMrhbHjrlv98KKCzUa02x46KOLTr
	o4P1xxyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHnt-00000006JbC-179I;
	Sun, 20 Dec 2026 14:22:25 +0000
Received: from mail-qk1-f170.google.com ([209.85.222.170])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHnq-00000006JXT-1d9N
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 14:22:23 +0000
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-952863b7614so130506185a.2
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 06:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797776541; x=1798381341; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SVzdb5h4iQG2E6ITgnBniSNLa/gvmeFUhTyUOu+IInU=;
        b=nRg0xW4UH4M5xx3LAmUsgBGKZBkMdMTrVLuxCLVIorEP631ZTJjrkmfY748rhCmJpb
         fUUgi1ISMDJHrggW11MTNBBshBMLjDJtbsQmlT6pdbYNUB2eaVKoQUXB34lfwiwymJWR
         0hBStydDFwzOpcYLouxBkBAuJLt0lmkwKaKFfBPUj/83SwZMg2j8O/OVN5Bs8SWK5LyS
         i/kaN4DbBLjpXblKCRwjYWQu8r2jXx82q/Y2YzWhQFJiqbHeimAYLE9K/ciLQutZnagQ
         jUpnNZJ2vXqvYLMEjXJGo66p/OolkLx2+a/rS2P2Lp8kDY4KEYpQQEQZsOmXrqdOfcO4
         XRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776541; x=1798381341;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVzdb5h4iQG2E6ITgnBniSNLa/gvmeFUhTyUOu+IInU=;
        b=sdMaYGnNFDewmIT9LrcuEFYCflJ2TLU38BUs4OjQw5wB/PBWTNgE3yL6AOEGS5PMTI
         53nZHNzR8iYm+fkIAkLE5LtArE0ntL5Z7xEcGxI3ur+1C0VBEvJemFTFNzmMlhQ6g1T9
         5MlxtH1xjLt8CHSGG0MFJosjxeJdxNg7IXzcs3sOR1sPyzsqzoS/mmm+SlIthEZmxdH4
         ufyIPrzkt86EbrXO8iaMr+ls1lI8s7VGed7DIyjQf6CUpn2oitzuoWI617qoUz0b8PZu
         OPYXKQlFm25FkyOIcaxxdDt6nWh4HkbjQh8TbSEIt+iOEaiiegrM+JAtUF7higVEmLbb
         eq9Q==
X-Forwarded-Encrypted: i=1; AL+hErGHHAGK/YzlqXkrSjezErWCL1xUHQxs07KbkXcNMSADuTWnwcQyEhUwv/CsQyOhHDBR7YY7M4AFzOx9@lists.infradead.org
X-Gm-Message-State: AB4q+uEzI6Mpdats4tPKRu1dDhjsdFdP7Bj2W1n2d/1AKtYvJ/gN+q9v
	NyYYhfz+DkTxngnaiCBbMBCUpiebpUtV4H3tz4LEVMLm2XXFq2rQv+qDesg9nYrVjtdjTgeDZVf
	fecDbwuk=
X-Gm-Gg: AZFdTZeXNb1t3IBUJ6NqZWC21VpSQNyqw5QR+nUCYcE0jP0LJd6P6VAuERaVNeQP3SZ
	LVm2zvISPQ8V7ZjiLLjUaDdoVF2FERMLR1smOPlPU1WI5c7H3+NuF0OsJ0+YUw7SJa7hIvr9fVs
	y1xo53boDjz/zxLjdalc3hcPhgsn2PJaWr96gggf7VHOsTJUA2Kj5LpHveNRmKItCyEJAuKvSfe
	Or1AvZu51XBb/MWAlOLzauUMVtPOjgYNYfhZ3qPscDvseZoQeapaBgdHqeN3+E/Br9UtzzvWN+F
	8ERX8UERTjLwtzJ05du85zCL0dk5+bNq2f1YfNGZ4dKQnaIYEIqmjB+6c6idCnIu7GxY2H9JuFT
	vdYB9fooSdWckXb77gn+FPqF8qoCPTT+vI+ahTEAW56DCOK9Srqzk4p1kbafBC5hBuHuWm0OleJ
	ycCaSj8dQXJXRVTGRGmm2dvKkNQC4FebSgiXpoc0P7Qxa2eymGv8alzPp0B2JfWN9x/udQOCEzS
	FIMN+nIG4RifcFW9AubTVFHSt+mTE0PGQOjPXu2Iwv0UbhBhjyVCjiUy7sSxHoAQBUuo+1urCgi
	q+MoDS3FLKnExRMcUQA9STQ2i+1S68NCPjMPa+pdOVHWvUxCDScdLdxCGc5Cz8cFzkpgwrEiZWA
	BRBgXHnMYHJSmnBYAADvdEy1or4jCpmu8v2415dQgn+bh
X-Received: by 2002:a05:620a:284b:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-9520c323784mr731331385a.75.1797776540863;
        Sun, 20 Dec 2026 06:22:20 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:ec24:7c0c:7828:2fe9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5bc8sm33804436d6.6.2026.12.20.06.22.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:22:20 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-fabrics: don't let nqn= clear the discovery option
Date: Sun, 20 Dec 2026 09:22:19 -0500
Message-ID: <20261220142219.17800-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_062222_444144_74702F43 
X-CRM114-Status: GOOD (  11.70  )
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

nvmf_parse_options() clears discovery_nqn when it parses an nqn= option
that doesn't specify the well-known discovery NQN. This makes the order
of the options significant: specifying discovery before a unique
discovery NQN fails with -EINVAL, while specifying it afterward works.
Set discovery_nqn when nqn= specifies the well-known discovery NQN
without clearing it for other NQNs.

The issue was found by OpenAI GPT-6 (Codex) running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with Claude Sonnet 5.5; I wrote this changelog.

Fixes: 20e8b689c908 ("nvme: Add connect option 'discovery'")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 741be8d29b7e in arm64 QEMU with KASAN over nvmet-tcp
loopback: "discovery,nqn=<unique NQN>" failed with -EINVAL before the
patch and connected after.
A reproducer is available on request.

 drivers/nvme/host/fabrics.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 5aaf8fd13d8f..d533c6450a67 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -778,9 +778,8 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 				ret = -EINVAL;
 				goto out;
 			}
-			opts->discovery_nqn =
-				!(strcmp(opts->subsysnqn,
-					 NVME_DISC_SUBSYS_NAME));
+			if (!strcmp(opts->subsysnqn, NVME_DISC_SUBSYS_NAME))
+				opts->discovery_nqn = true;
 			break;
 		case NVMF_OPT_TRADDR:
 			p = match_strdup(args);
-- 
2.53.0


