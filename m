Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20639606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 21:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qeQmNBm8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHJZljHx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=d6D7jpzliulRUH+bdjdMHqHtdsrdMr0RNXKEd1Bg4is=; b=qeQmNBm8hjxbn3foO1s4YXiQwv
	GJXRiGHkPJ2O/SnbzftlUy9JzB0Vpqfhk1MQua5qIkDtPDWLgV69won3RBcEkGDjj+FK2xktWbyaZ
	x9FYyYjYW8ZoaA1OPCl8rqwgEnSkLAbrbvNHht+X2zkiwJeybBMnVm3BsVnorkD6/T+BiTHLGVN+/
	1UGqTeoqCQkPK80DuCWfoC9oICsAdm5g6+W9flAhhMaPVzjMbLeqZMb2ivCaXtcqYYgApnLnW+0fL
	f37Y+pI9TXdbjOgXgSboptCSfsQccSE6xHhGSUisUOIxwiDR/drjuWbDcNLmi6y2MOqBafR6w00wT
	rCSOW35Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrG8-00000005lh9-35uL;
	Sun, 13 Dec 2026 21:37:32 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrG6-00000005lgk-2PMp
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 21:37:31 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-ce19ed575a3so122474a12.3
        for <linux-nvme@lists.infradead.org>; Sun, 13 Dec 2026 13:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197849; x=1797802649; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d6D7jpzliulRUH+bdjdMHqHtdsrdMr0RNXKEd1Bg4is=;
        b=AHJZljHxyXQjUu7X8O37iXlSwrcOmEkm4pLJHmcx1OUlqQa5x/6dKRg7UuMkhH/UR3
         9Kuo7XLEFA05i3PzmbhggrQw7VYd2fbWws+ZIqQo1hzON+UsX4M+DNE7iYQkWkDPjYNE
         YPQnrV59J2kP6U/vxMNvAvMRvvj3oSgCiEoKO/rR91heFKCLd+G2TzrpRaT5d2S7ixhs
         +fuPGLHFEc4BoE5ZM4/DRBsj9Y9YHZ8iW3zUNUsEc6oQtRvEfuhZlXTShmIY6E4iSgDB
         32BASpV8MXcZmK38qRMU7LfDCQxHKzKUVW2YMP7daC5z1rxqll9bx4FZdX+uyha+DiXX
         Cteg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197849; x=1797802649;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d6D7jpzliulRUH+bdjdMHqHtdsrdMr0RNXKEd1Bg4is=;
        b=liiuXlg+aDV8SrIIs/LtSqdL2hhkZcEh0zZ/XWWTbICBHK9kpy+f8B9K1wgSg4uyrH
         bIttGvz49RpZc/Krtbg9fkJgD1bD1OO1jXLW//4CH+mJ6RwaZdX7AsvvxZrtjOtMcERS
         VtzoV1X0rFW00bvOi0cf4qHA+Vr0Pc2KV50H6/edRp/5OcDNSxpft6iiADIg3zY/JKJI
         nUFHZWaGKjTXfsDZ1wdlaeu1jh92gAxa0W54YYnZG2rjC90+HQnRugQPB7RGkzqobFx9
         1IUso8pYyLoDIJN0sXysCfVejr+LNlq7z3jzFdxZVYxYonXgbeQkfmu4f4xqNElAW376
         UzKw==
X-Gm-Message-State: AB4q+uEGv+yt+TZYVBNi3Q14Cj9EHaCjNf74hXm2RoNUw3sQWhAAjIsY
	YywBcpbBLV4jMbY+9Ipofoj+eUIRavwxP+Jz3vjtPVM1HKPbkej58jEMqL8Fmjwk
X-Gm-Gg: AZFdTZdQXY7I8HgXkdBJs6jHl3Jhwpqba+0lBOeWyLVagymDQEmmKy9pFyxQKOtT/Wn
	9n0Eb/GPTscQeS1NDs7rU8pf0I+Px/tuatKgHCKvoLaxO9hdX0DYe8IPO5o0+ckDKj1T1OBXKNI
	Ybz5dLreYudq71hUYKD+nnP2sSNocYKbXyJS7v9C1ZHdjaN9/01v9AjVzbd1vUEu0MluQsHjkSP
	C5/QmGn1MZbjhDRg/vsGAqzCnWjs6tsX5hzxhfhIMStmFqdzVIrfddKHpemJdy32BmojtC9dMB9
	8SbASGiEWSjg8QaDzvL/x+xTmTSCFZ6H5CLSiV2KVgFSq/dQW9kpMvd6I7UyWANU2KrtuaGirxr
	T1qHQNsMPCyAxyiVWj7Wmh9N4BmRQT95rs6dtiZqUUDb9EFdVKtMZGPKx/XX4mayjbSW+bvWo/t
	PHw2usABstPBwWof9BvAUfjGlIOlJlBooqhzWntynaNkc4jWYZuT+q1OLeOsuAMqBrMk37VMRSM
	ZuCgn0n6HPnqnnay7uwpR7lYt2uyURyRB2TJVSJwAWTEPLiEq35mj8nO2X0lyjYYLuoKBYYLAkT
	bJzIrlZ5RJ2IJwvByg6C84EKMXGIIP+RegJYL7jkVTOmCi2Rx2fH8olIuwc5c2qBvsWYY5XqOyp
	B4NrsJO/ZUdmLm5M=
X-Received: by 2002:a17:90b:1dd1:b0:3ac:a11a:7c88 with SMTP id 98e67ed59e1d1-3b8dd46f2b1mr6713651a91.3.1797197849043;
        Sun, 13 Dec 2026 13:37:29 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4564ac99sm1820368b3a.48.2026.12.13.13.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:37:28 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	John Garry <john.garry@linux.dev>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Gomez <da.gomez@kernel.org>
Subject: [PATCH v2] nvme: log ignored AWUPF once per controller
Date: Mon, 14 Dec 2026 05:36:56 +0800
Message-ID: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_133730_618360_12044E07 
X-CRM114-Status: GOOD (  18.05  )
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

Commit ac30cd304347 ("nvme: stop using AWUPF") added an info message so
that users know AWUPF is ignored. It uses dev_info_once(), so only the
first controller that ignores AWUPF gets the message. Other controllers
that report AWUPF but not NAWUPF get none.

Since AWUPF is a controller field, print the message once per
controller. Add a bool to struct nvme_ctrl and set it with cmpxchg(),
so that other namespaces, rescans and resets of the same controller do
not print it again.

Fixes: ac30cd304347 ("nvme: stop using AWUPF")
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
v2:
- Use a new bool and cmpxchg() instead of a ctrl->flags bit (John Garry)
- Keep the commit message to the problem and the fix (John Garry)
- Drop Nilay's Reviewed-by, since the code changed

v1: https://lore.kernel.org/r/20261212121003.325290-1-zwwe1f@gmail.com

Tested under QEMU 10.2.1 and virtme-ng on arm64, with three
controllers: two report only AWUPF (one of them with two namespaces),
one reports NAWUPF. Before: one message, for nvme1. After: one message
each for nvme0 and nvme1, none for nvme2; a reset and a rescan of nvme0
print nothing new. No new warnings with W=1 on arm64 (gcc) and x86_64
(clang). Not tested on real drives.

Claude Code (Claude Opus 5.5, an AI coding assistant) spotted this
while reading commit ac30cd304347, and wrote the change, the changelog
and the QEMU test; for v2 it applied John's review. I reviewed the
change.

Daniel Gomez's "Support for Multiple Atomicity Mode" series [1] edits
the lines just above this change. Whichever of the two goes in second
fails a plain git am, but applies with git am -3. Both orders give the
same tree.

[1] https://lore.kernel.org/r/20261203-nvme-mam-v1-0-edad0281b1f7@samsung.com

 drivers/nvme/host/core.c | 7 ++++---
 drivers/nvme/host/nvme.h | 1 +
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 1b6ca9fadbca..487f9544b049 100644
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
+		    !cmpxchg(&ns->ctrl->awupf_ignored_logged, false, true))
+			dev_info(ns->ctrl->device,
+				 "AWUPF ignored, only NAWUPF accepted\n");
 		atomic_bs = bs;
 	}
 
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 3d24cd414714..6fb169f9178f 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -518,6 +518,7 @@ struct nvme_ctrl {
 	enum nvme_dctype dctype;
 
 	u16			awupf; /* 0's based value. */
+	bool			awupf_ignored_logged;
 };
 
 static inline enum nvme_ctrl_state nvme_ctrl_state(struct nvme_ctrl *ctrl)

base-commit: 23d20e47c809c0cdacee1f7950edb6f2cbc1591b
-- 
2.53.0


