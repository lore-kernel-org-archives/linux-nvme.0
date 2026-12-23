Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B87606A333
	for <linux-nvme@archiver.kernel.org>; Wed, 23 Dec 2026 09:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ht+nekwW;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=xRjmv1W/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:Message-ID:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NAOcMEVoG5Ef1Pbl0OgbI9vjVmzTEm4d4wpZ1mxwY2E=; b=Ht+nekwW+s4l72eR9JmdQNNPf9
	h+hOfRYXWWxReh1oKELycnqyStAzEg17sa7+84SjaEFW8LzQOO+s74l4GuLQx3lYeoBKhzw5GGWVm
	/i5XIIX0/G2120x4by8chNdVMYpwshhXEr0MZggEQPVLUi6dxjZ1XtlmRGIIqVJW3m7/+0KWWSrgi
	1Dv0kqN1HGmQwPm/zefFu4c2BGfjKiS9KKoYaRfiMozeRGDfsckudQlX2FR11n84IY85YoUSlLPi9
	8K5O86D60rsX3s8D+AD2jsBqUossEC0h0Idea5CwRtdrKcNQTwjxaJF+caXpeVcNAmLqd3+H6diNT
	G8O+Fr7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIGd-0000000CrrT-3MlG;
	Wed, 23 Dec 2026 09:04:15 +0000
Received: from mxhk.zte.com.cn ([160.30.148.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIGb-0000000Crr0-0qLE
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 09:04:14 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jvQzD0Q1nz4yjjC;
	Wed, 23 Dec 2026 17:04:08 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798016648;
	bh=WLFf2fGz+IOq7Gal2CPvsfzW+BCNog1zFkROjvlz5qc=;
	h=Date:From:To:Cc:Subject;
	b=xRjmv1W/SZvCQtdw1vCWw40VAUZBb1Lp+XXASfVYE0e8paK8Uh1Y1cQofMWb65biI
	 OFEObTKURApDlbDqhHyyipvJDaQ8QrRyFAwaD9qccSdB0qzY1lIybKHZkyNznCg6t/
	 5LfiZHQyrOnYBzRRqpYZpI7449V/Bcb//zfmL38Qi3PoD0n+JCyx/7Cfc796Fa+GJF
	 h9D/e8QlL6EEXdhuvbbSG8eWfivBKn6t/PNsdT25u9WgEXRXmlcmuYQHF1OWoB087Q
	 esrs1y6Nq/W/Fqb5K2mwwIEew/Uh1qd2LluHwHvJy4eHKC2Ot1n8UvBZGpJY2ZBX5U
	 VIr8iFo9uxy3g==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BN943w1029150;
	Wed, 23 Dec 2026 17:04:03 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 17:04:05 +0800 (CST)
X-Zmail-TransId: 2afb6b2b8e851d8-781d8
X-Mailer: Zmail v1.0
Message-ID: <20261223170405526JBAtQF92mnuubDyYQneIN@zte.com.cn>
Date: Wed, 23 Dec 2026 17:04:05 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBudm1ldDogcHJlc2VydmUgdGhlIHBhc3N0aHJ1IGRldmljZSBwYXRoIG9uIGFsbG9jYXRpb24gZmFpbHVyZQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6BN943w1029150
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 23 Dec 2026 17:04:08 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2B8E88.000/4jvQzD0Q1nz4yjjC
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_010413_585610_D8CCB297 
X-CRM114-Status: GOOD (  11.59  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_passthru_device_path_store() frees the current device path before
allocating the replacement.  When the allocation fails, the store returns
-ENOMEM but the previous path is gone: the attribute reads back empty and
a later write to passthru/enable fails with -EINVAL because ctrl_path is
NULL, so the administrator has to set the path again.

Allocate the new string before freeing the old one, as in commit
2f271b812170 ("nvmet: preserve device path on allocation failure") for
nvmet_ns_device_path_store().

Fixes: cae5b01a2afc ("nvmet: introduce the passthru configfs interface")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with nvmet passthru
configfs and failslab fail-nth injection.

The kstrndup() of the write is made to fail with fail-nth while
device_path holds /dev/nvme9.  On the attempt that reaches kstrndup():

  unpatched                            patched
  device_path reads back empty         device_path still /dev/nvme9

failslab must have ignore-gfp-wait cleared for GFP_KERNEL allocations to
be injected; the injection point depends on the allocation order in the
configfs write path.

 drivers/nvme/target/configfs.c |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index a276d0b849c7..5246657293e9 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -976,6 +976,7 @@ static ssize_t nvmet_passthru_device_path_store(struct config_item *item,
 	struct nvmet_subsys *subsys = to_subsys(item->ci_parent);
 	struct nvmet_passthru *passthru;
 	size_t len;
+	char *new_path;
 	int ret;
 
 	mutex_lock(&subsys->lock);
@@ -995,12 +996,14 @@ static ssize_t nvmet_passthru_device_path_store(struct config_item *item,
 	if (!len)
 		goto out_unlock;
 
-	kfree(passthru->ctrl_path);
 	ret = -ENOMEM;
-	passthru->ctrl_path = kstrndup(page, len, GFP_KERNEL);
-	if (!passthru->ctrl_path)
+	new_path = kstrndup(page, len, GFP_KERNEL);
+	if (!new_path)
 		goto out_unlock;
 
+	kfree(passthru->ctrl_path);
+	passthru->ctrl_path = new_path;
+
 	mutex_unlock(&subsys->lock);
 
 	return count;

-- 
2.27.0

