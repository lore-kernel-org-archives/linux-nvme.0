Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CC0606A31A
	for <linux-nvme@archiver.kernel.org>; Wed, 23 Dec 2026 08:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zJc6A1cB;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=4hozkOt9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:Message-ID:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=t6FmO0cPePzy9iATQ9IQnJZATBH9VcIn3u3fT2txgLc=; b=zJc6A1cB871fknMCjHKayJi0WW
	WYhY9rLWdAMwPWfDsZiJyySw561oUnlaNGaOz/aZBCiKM5rASzzBDdPq03tsQ9PTkewRGoAIlHDi4
	pJoOGtBvuQFgzrFwEzz2dGFze0JghYfWwtN0Yq7T/Yl4I+J+pk7H1o5leqp4kop/u2GFajJFD/9cJ
	bmVBDCbro+r4/122SLdR2OLyoFu5u8VZtr1KilKNzmo4/S0KR5EueBBGXSrlwN64TpXa4cTTvWYWe
	1Yw6ogmj6Gtf8whxnGrNh+l879TbyXuFNBSUT45fYv8brJS6zCY0db9WU183saBvxWFI68XieVZEO
	R2ryTsqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHwM-0000000CpTX-1NiR;
	Wed, 23 Dec 2026 08:43:18 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHwJ-0000000CpSz-0RAS
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 08:43:16 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jvQVv5vyGz5B7RV;
	Wed, 23 Dec 2026 16:43:03 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798015383;
	bh=mB2eofARhv0ay86jbvFUiMu9GMj5PB1fM7qacwnxuOo=;
	h=Date:From:To:Cc:Subject;
	b=4hozkOt9JvmGfiDOhULOpJ2iFHWxfjEAa1AtGCHqfTLydrysheMfSA4SiYSMLLQNs
	 4KZHbv9ZFSfRcXf+Kbfwm4BtFwyS4IxYsaxGphtoUNYjX5FsJ7Qpx/Tr1wQcGdL8iL
	 FaopsqaY4v2RP33Y9KNVv1Uvb8L0+xqgARyDZiJ9fe1dWxPtZwn73D8nHuN0903Jv9
	 Wd57C4hOJdHf65JlMo3f4zp6FnrM065SDl5K4nFcIdaeYYbNLJbhYKKMt0DR1WSDvu
	 uauMDAz8l5+JesW6mlljfOWkwPNJrZRkQTz4nYGiGQv2syv9PocIsmarsolQYNxv39
	 8u1L0Z1zJmGVw==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6BN8gtbp069408;
	Wed, 23 Dec 2026 16:42:55 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 16:42:57 +0800 (CST)
X-Zmail-TransId: 2af96b2b8991bea-65bfd
X-Mailer: Zmail v1.0
Message-ID: <20261223164257850FhrlfCb2VnEF7xYHWfQuv@zte.com.cn>
Date: Wed, 23 Dec 2026 16:42:57 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBudm1ldDogY29tcGFyZSB0aGUgZnVsbCBuYW1lIHdoZW4gcmVqZWN0aW5nIGEgZHVwbGljYXRlIGRpc2NvdmVyeSBOUU4=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl2.zte.com.cn 6BN8gtbp069408
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 23 Dec 2026 16:43:03 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2B8997.002/4jvQVv5vyGz5B7RV
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_004315_480121_45E06802 
X-CRM114-Status: GOOD (  10.42  )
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

Compare the length as well so that only an identical NQN is rejected.

Fixes: 95409e277d83 ("nvmet: implement unique discovery NQN")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with nvmet configfs
and a subsystem NQN that has the new discovery NQN as a prefix.

Writing nqn.2026-01.com.example to the discovery_nqn attribute while
nqn.2026-01.com.example:storage exists:

  unpatched                            patched
  write returns -EINVAL                write succeeds, value set

Only the configfs duplicate check is exercised; no transport is involved.

 drivers/nvme/target/configfs.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index a276d0b849c7..474f260d48a3 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -2486,9 +2486,10 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 	list_for_each(entry, &nvmet_subsystems_group.cg_children) {
 		struct config_item *item =
 			container_of(entry, struct config_item, ci_entry);
+		const char *name = config_item_name(item);
 
-		if (!strncmp(config_item_name(item), page, len)) {
-			pr_err("duplicate NQN %s\n", config_item_name(item));
+		if (strlen(name) == len && !strncmp(name, page, len)) {
+			pr_err("duplicate NQN %s\n", name);
 			up_write(&nvmet_config_sem);
 			kfree(new_nqn);
 			return -EINVAL;

-- 
2.27.0

