Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C736B606A324
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 13:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QHSwKgWr;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=F9I4vzDF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:Message-ID:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cGIGyQsMM1ZyDCDwDntwYKH8/M7KiTQ/C8JNmV8DTLc=; b=QHSwKgWrAaNDiboT6TTytBxrAI
	Cj9FhjqyVeUpQnZuv/2vt9WIxNTcYw+0qblKTImkIiA5R0kDTiUSNzxfq2b3ggW/dq1oYnDwJ9Bx9
	PTwlJ7++mDTkA1gVfKhXwTKZDZ5ottd0rfZMAUcqU8fZoONLSDNYfrPBBK1Q5Uv/fbNzJ6F4jpOvO
	AQYma5T0MZ0WRXlzbOq5yMAc2pa4YBbO5GmWeRoM7h4KiVMK7/PfOemnZlhKcm1Thm09QJQG5MV4q
	6tKwmbjySLrYZH6amXmpUbkO8zvJYQJMrMjNnqjM0OCz06CZcIh6lzyaoLL/Z3tYySVDpDBbwdJuV
	anrmZ5HA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgj1c-0000000FDQ8-09lI;
	Thu, 24 Dec 2026 13:38:32 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgj1Z-0000000FDPS-27F0
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 13:38:31 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jw91B4y5Rz5B1Ks;
	Thu, 24 Dec 2026 21:38:22 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798119502;
	bh=Q+J3hGG8JrWc/x0L45MbRojN/hfY+1GdOjEQoYwcYcQ=;
	h=Date:From:To:Cc:Subject;
	b=F9I4vzDFxid3DAII+Auk1qxeW9waWXJTYymaeiyV26Ip/ZfMkKlGPj+b5LKCN1RQT
	 F+V35Ww+uJulLog1N37mIiHYeMrDDQZdmIZIt+rWuX0H5bX6HyeuyOaMAMS4Rl/lST
	 KU+ScoffsbD35qt/V/FJHjzuGk3hs5x1T20B9KdOPd1tajFG+joYDf947tu4alU81Z
	 4BQUHrky8kMuxQB69qVePTW+wXAdM6iT9agSRifMWOGzfduANpMBiyjxpVJKwB37Z0
	 5eBC1+dYQVHurnGVM2cIT78edTSVdELeCRa1fiI0rzvdm5SK21Xpm2SqW+ZKKOR21L
	 O4Mn050j2Z8yg==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BODcDwM026262;
	Thu, 24 Dec 2026 21:38:13 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 24 Dec 2026 21:38:16 +0800 (CST)
X-Zmail-TransId: 2afb6b2d2048d6f-68389
X-Mailer: Zmail v1.0
Message-ID: <202612242138164953SuiYPW1U1chMbOw0THL5@zte.com.cn>
Date: Thu, 24 Dec 2026 21:38:16 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyXSBudm1ldDogY29tcGFyZSB0aGUgZnVsbCBuYW1lIHdoZW4gcmVqZWN0aW5nIGEgZHVwbGljYXRlIGRpc2NvdmVyeSBOUU4=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6BODcDwM026262
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 24 Dec 2026 21:38:22 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2D204E.000/4jw91B4y5Rz5B1Ks
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_053829_886874_6FD4594E 
X-CRM114-Status: GOOD (  13.09  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_root_discovery_nqn_store() refuses a discovery NQN that collides
with an existing subsystem name, but it compares only the first len
characters of the subsystem name.  A subsystem whose NQN extends the
requested discovery NQN - for example "nqn.2026-01.com.example:storage"
when "nqn.2026-01.com.example" is written - is taken for a duplicate and
the write fails with -EINVAL, although the two names differ.

The check also compares against config_item_name(), which keeps the full
configfs name, instead of the subsystem NQN stored in nvmet_subsys.
nvmet_subsys_alloc() keeps at most NVMF_NQN_SIZE bytes while configfs
accepts names up to NAME_MAX, and discovery_nqn accepts up to
NVMF_NQN_FIELD_LEN - 1 bytes.  This allows a discovery NQN to slip past
the duplicate check and still match the same subsystem in
nvmet_find_get_subsys(), which compares NVMF_NQN_SIZE bytes.

Limit the discovery NQN to NVMF_NQN_SIZE - 1 bytes, the same limit the
host enforces, and compare it against subsys->subsysnqn with strcmp().

Fixes: 95409e277d83 ("nvmet: implement unique discovery NQN")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v2:
- Compare the new NQN against the subsystem's stored NQN instead of the
  untruncated configfs item name, and reject discovery NQNs of
  NVMF_NQN_SIZE bytes or more.
- Use strcmp() now that both strings are bounded.

v1: https://lore.kernel.org/all/20261223164257850FhrlfCb2VnEF7xYHWfQuv@zte.com.cn/

Tested on 7.4.0-next-20261221 (QEMU/TCG guest) with nvmet configfs.
Writing nqn.2026-01.com.example to the discovery_nqn attribute while a
nqn.2026-01.com.example:storage subsystem exists is no longer rejected.
The same guest also exercised an existing subsystem NQN, a 240-byte
subsystem name (stored as its 223-byte prefix), and the NQN length limit:

                            unpatched              patched
  prefix of subsystem NQN   -EINVAL (rc=-22)       success (rc=23)
  same subsystem NQN        -EINVAL (rc=-22)       -EINVAL (rc=-22)
  222-byte discovery NQN    success (rc=222)       success (rc=222)
  223-byte discovery NQN    success (rc=223)       -EINVAL (rc=-22)
  224-byte shadow NQN       success (rc=224)       -EINVAL (rc=-22)
  222-byte prefix of long   -EINVAL (rc=-22)       success (rc=222)

Only the configfs discovery_nqn store is exercised; no transport is
involved.

 drivers/nvme/target/configfs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index a276d0b849c7..86adb9f5e147 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -2475,7 +2475,7 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 	size_t len;
 
 	len = strcspn(page, "\n");
-	if (!len || len > NVMF_NQN_FIELD_LEN - 1)
+	if (!len || len >= NVMF_NQN_SIZE)
 		return -EINVAL;
 
 	new_nqn = kstrndup(page, len, GFP_KERNEL);
@@ -2486,9 +2486,10 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 	list_for_each(entry, &nvmet_subsystems_group.cg_children) {
 		struct config_item *item =
 			container_of(entry, struct config_item, ci_entry);
+		struct nvmet_subsys *subsys = to_subsys(item);
 
-		if (!strncmp(config_item_name(item), page, len)) {
-			pr_err("duplicate NQN %s\n", config_item_name(item));
+		if (!strcmp(subsys->subsysnqn, new_nqn)) {
+			pr_err("duplicate NQN %s\n", subsys->subsysnqn);
 			up_write(&nvmet_config_sem);
 			kfree(new_nqn);
 			return -EINVAL;

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.27.0

