Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683AE606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 12:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S9F5oDvD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8YuGk0x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=712AtSkS9yWfCFHgfWM9xFEv3k2zp+Ntdi1xnQMqV3Q=; b=S9F5oDvDxj1/lmRCaULvhLd++w
	2PwMBbGYsvFQYw4s9mRZNz6cZqtnFpiA0mChiFnB6VknKZVmie7dchoRTbXgfVCCNi8iQ88AJCPjH
	ucRHaQB9jVzRWBmbRLgbMoI86P997kkoij3ayz/nzbF/kDbf9DgqdJ+S2Oj0+hsmmpC1lWpIWtqhf
	yJJtOihruc8gyqcMwkcdLTA3K/4cddbv0s1cREjETtUxZ3nPvYuP8IJpG1m5KBC4fVl8J3Rxs6nKE
	vPj567ENsICxzV609E26VBW19CqtdzSW0wlsU8unxbUNJm3ZBMswGjgWb+i4wSvkSCY6FK2jzY6Cl
	fJPqR43g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLw0-000000030Mf-2axO;
	Sat, 12 Dec 2026 12:10:40 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLvq-000000030ME-2cQD
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 12:10:32 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f02ec4e3c1so2378715ad.0
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 04:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077429; x=1797682229; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=712AtSkS9yWfCFHgfWM9xFEv3k2zp+Ntdi1xnQMqV3Q=;
        b=e8YuGk0xbDjIjAI2K72IerzEw2JTnjovvNAKjlR2+S4JMUJ9DVabVQzPO+6/kwNpj1
         yQ10QjN9gdqHcCUftyNwoH0/7dsHoKfvu3RTenBRE+yDJkLg/yl0xwWQI7tGtxnHgaEd
         Mw1xDinS4oS73lPW7jrxR8+5qiuSQgGsYxlOjHalpfFhLLZqnvAFs4h56Zbgb/Gm3Kg6
         N0aDtdufg3AB5u8S2X+/mCYKfqeEqTCL+knzFcHIcORGV4FplZxiyp3LNTQHmKH5qdvs
         8SrsOCjqjZj46jaHLeWdM8sBfSoyrhEVtKNpuyO3bQPvgQ+BKm9Ee4TT2Ps1K2TIhCDH
         P72g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077429; x=1797682229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=712AtSkS9yWfCFHgfWM9xFEv3k2zp+Ntdi1xnQMqV3Q=;
        b=XtXodOLR7G/tphTqDAWSMRtJtQPIAWGFm/Qmgmiag7mYhd2/jBFhvjXy18E0YsOUrU
         zg8ysa5HVlpXq4UMIzbbN3D2ah48rkFhWt3f9YQgeadFfRbiuhnYaGhoBWLdaj6S7moA
         iwR5erERD1+lxfQD70DEpF4WiSDoTrsejY9RmyDjubeZqX2GnElWKd7NBcS6vAPbTeHC
         KUMYQJ/SjTccDRV7n1TxdW6pyQQ9c/vI+FDZ2yJaOd/o7rR9yhPsT3KkKBrye39RF2dh
         nQHqwvV3QmWpqCRAWl8/+TEEASvAQe2TM+jrAc8Y/QJ5kT3ZAEB0ml8XURjWlak8WgDk
         3IRw==
X-Gm-Message-State: AB4q+uEOkw/WEemoZG6mPUpxbg/fPejfDwVBxt2VW1UJS+L7+i5omLh8
	KeFN9E2Uv4Oi44y7k6JtK889tB0zcda8Rm7G6doJ73j1kmat2RbIJKY1eH7otl1B
X-Gm-Gg: AZFdTZcPm73nD54pKxkfz83OeRZsQ7fIy6eqBKhYoDBpH3v4UcHnPPyKB1gN7UUOG4B
	KdHS++bmJTUpxo4CpuotDZTadw1Oo+ivI9S/17GFu7vZ62xKVwo1/PqjI5Hish9cg1fpFydjwTj
	iJ9y7v7gbcNf2ElLFeuXEo7zOZquvvcD5gtIcdGcUzHmlSHWIarcF9RiEZSc27Qr8hGzz4AhsDm
	QOWrhlHBfqYGhdHTKF4r/UPLf0wSTOwSdL9Q1HuKae5Sl1EFNyjLeG50oDjuBKWyUooWjiy1smL
	IrXaRsUXVx3DKkyyJQIEiKnNGqHDws/l2yhTp5HUgC7kbtr87qv39aVzNHmsGtIkwmXSirJ2QQK
	xiSKi8fHTcEO0MSskUv8wFDOWrKBNhPpt5mBZ8fD+PQgV8mThvKf669JKT0iqyiWuEwmy5FwHCl
	aSWx96STU3BcJu7Ejfs9ZDnm6Fh/6SRW8X1/bg+QdA/qgwCSruCm2EdBdHU4Eh4qbUwesmaK7/m
	8Hrh5tX157RlM2QlepbhL0bSUh0tnhlQIDuYdxSdY3QBm2UJWUK4j41tyOxLQmLpgsooGnYz9BP
	wIMuuS0idZ7QdZy7loSebxKXIU7PkzBGKubQUqAL03GWQpagebNdIweUOJgNxt22I3GMM61CJLd
	9YyJ8UZIKjRQvxHeCVHRa/ebKEEp7Q0Y+oksk
X-Received: by 2002:a17:902:f601:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f49a81ae9fmr30823585ad.1.1797077429020;
        Sat, 12 Dec 2026 04:10:29 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078d61sm1989755ad.26.2026.12.12.04.10.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:10:28 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	John Garry <john.garry@linux.dev>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme: log ignored AWUPF once per controller
Date: Sat, 12 Dec 2026 20:10:03 +0800
Message-ID: <20261212121003.325290-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_041030_727965_25AE658D 
X-CRM114-Status: GOOD (  16.69  )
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

Commit ac30cd304347 ("nvme: stop using AWUPF") stopped using the
controller AWUPF, and said it would "log an info message per NS" to
help users. The message uses dev_info_once(), so it is printed once
per boot, for whichever controller is probed first.

On a host with several AWUPF-only controllers, only one of them shows
up in the log. Under QEMU, with two such controllers, the message
named nvme1. nvme0 had the same 4 KiB atomic write limit and left no
trace.

Print the message once per controller instead. A new bit in
ctrl->flags records that it was printed, so more namespaces, rescans
and controller resets do not repeat it. Once per namespace would
repeat for every namespace on every rescan, and AWUPF is a controller
field.

Tested under QEMU 10.2.1 and virtme-ng on arm64, with three
controllers: two report only AWUPF (one of them has two namespaces),
one reports NAWUPF.

  Before: one message, for nvme1.
  After:  one message each for nvme0 and nvme1, none for nvme2.
          A reset and a rescan of nvme0 print nothing new.

Not tested on real drives.

Claude Code (Claude Opus 5.5, an AI coding assistant) found the
mismatch between the commit message and the code, and wrote this
change, this changelog and the QEMU test. I reviewed the change, ran
the test and checked the results.

Fixes: ac30cd304347 ("nvme: stop using AWUPF")
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Applies to nvme-7.5.

Daniel Gomez's "Support for Multiple Atomicity Mode" series [1] edits
the lines just above this change. Whichever of the two goes in second
fails a plain git am, but applies with git am -3. Both orders give the
same tree.

[1] https://lore.kernel.org/r/20261203-nvme-mam-v1-0-edad0281b1f7@samsung.com

 drivers/nvme/host/core.c | 7 ++++---
 drivers/nvme/host/nvme.h | 1 +
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 1b6ca9fadbca..53a29f3db5b5 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2077,9 +2077,10 @@ static u32 nvme_configure_atomic_write(struct nvme_ns *ns,
 		if (id->nabspf)
 			boundary = (le16_to_cpu(id->nabspf) + 1) * bs;
 	} else {
-		if (ns->ctrl->awupf)
-			dev_info_once(ns->ctrl->device,
-				"AWUPF ignored, only NAWUPF accepted\n");
+		if (ns->ctrl->awupf &&
+		    !test_and_set_bit(NVME_CTRL_AWUPF_IGNORED, &ns->ctrl->flags))
+			dev_info(ns->ctrl->device,
+				 "AWUPF ignored, only NAWUPF accepted\n");
 		atomic_bs = bs;
 	}
 
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 3d24cd414714..131553226afe 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -345,6 +345,7 @@ enum nvme_ctrl_flags {
 	NVME_CTRL_SKIP_ID_CNS_CS	= 4,
 	NVME_CTRL_DIRTY_CAPABILITY	= 5,
 	NVME_CTRL_FROZEN		= 6,
+	NVME_CTRL_AWUPF_IGNORED		= 7,
 };
 
 /* event bits in nvme_ctrl::events */

base-commit: 23d20e47c809c0cdacee1f7950edb6f2cbc1591b
-- 
2.53.0


