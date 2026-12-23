Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA280606A31A
	for <linux-nvme@archiver.kernel.org>; Wed, 23 Dec 2026 09:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BKg0EG0S;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=1HpwoCBG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:Message-ID:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=AvAtJdaRL93INStRgk7o1d1MiNwneNUoNeMOYIgokno=; b=BKg0EG0SV+vUW3Ws3TIpGUpMnX
	+ycIghzdES5cZXlKcrnakEPGcedTsvOsnefuXyRz97hpDs6k7b7CfiFbSJxSB+m+6Jq019uGSexzI
	5iv7sY4kJWlDliZFV2ONCAqvqtIjtZ9EaSxmkJZHrPAwlsuw4Z01XjOH/ZB1BeN869VELP2YRDD8N
	NnIB0ORFWZ5N5QD5BSjiZg1/Ku9P8qFEYi0UCKpOKD/r8XP8T+TWxAbqDcYw+xbXUyhwp29Ztgsq9
	jXpEKpIckPJ0+Kn0j2Fty5NBgjt/c20kHSHcqWfzZ9UKW+XIAjNCEnI7H4YnrwJmbMrj0w9WfRgOZ
	BiKuIM4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIGl-0000000Crtm-1aI7;
	Wed, 23 Dec 2026 09:04:23 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIGj-0000000Crss-3joC
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 09:04:23 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jvQzF47Nlz4xNtR;
	Wed, 23 Dec 2026 17:04:09 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798016649;
	bh=Z8YDcudUKjnSDO8XUmFLlENWjO/S3N5yEdbSdpv0SV8=;
	h=Date:From:To:Cc:Subject;
	b=1HpwoCBGMXNsWzWA2EUMgo/kKRH3fYaqRLMISMDCP9wYMctvV9BvGPrjw5b3oxW3T
	 S3BmJNGOKLfiXjChERLnCCr21w32TO5smWxBnAgdNC+NkG5Zt7hWYGZJbT4/7S4PdM
	 PcuFdCooXI+wdw5K9sjIuvNeKamvBhO/YVIiFp6/xPwcgA4+qUTuUtUDOYmz8sjYvT
	 6KGO4soe4Hk36LOVF2VjpeeKVWe6uyjXnw4vBamWCe3NhOr4ABGuhvR/LJ4VUk7FH9
	 dFULturoCeI57MHM5xX/GPSW9AN0gcuPuF9uQ9IF7BwDOHt4b4n6CvIznLuQ/7TtL1
	 /XiX++1Ov2HSA==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BN947rn029214;
	Wed, 23 Dec 2026 17:04:07 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 17:04:09 +0800 (CST)
X-Zmail-TransId: 2afc6b2b8e897d9-747dd
X-Mailer: Zmail v1.0
Message-ID: <20261223170409914RGKb6BdVwpLfnSn8Ld5P4@zte.com.cn>
Date: Wed, 23 Dec 2026 17:04:09 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBudm1lOiByZWplY3QgYW4gaW52YWxpZCBOU0lEIGluIHRoZSBhY3RpdmUgbmFtZXNwYWNlIGxpc3Q=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6BN947rn029214
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 23 Dec 2026 17:04:09 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2B8E89.000/4jvQzF47Nlz4xNtR
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_010422_136351_53596BF1 
X-CRM114-Status: GOOD (  12.96  )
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

nvme_scan_ns_list() trusts the NSID list returned by the target.  The
list is only required to be ascending, and the driver assumes it while
using each entry as the cursor for the next Identify:

	if (prev + 1 < nsid)
		nvme_remove_nsid_range(ctrl, prev, nsid);
	prev = max(prev + 1, nsid);

A target that reports 0xffffffff pins prev at 0xffffffff: prev + 1
wraps to 0, the range removal is skipped and the next Identify is
issued with the same NSID, so the loop never ends.  The first entry
also removes every namespace, and the scan holds ctrl->scan_lock for as
long as the loop runs, which blocks commands that need the lock and
makes controller teardown hang in flush_work(&ctrl->scan_work).

Reject the list as soon as an entry is not strictly greater than the
previous one, and never accept the broadcast NSID.  A conforming target
returns an ascending list of real NSIDs, so nothing changes for it.
Rejecting the list still runs the trailing stale-namespace removal, so
namespaces above the last valid NSID are not left behind.

Fixes: 4ed7f3d7d435 ("nvme: remove stale namespaces by NSID range during scan")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with an nvmet-loop
target whose Identify Namespace List handler returns NVME_NSID_ALL for
every entry.

The guest connects and counts the Identify commands issued within 3
seconds and the number of invalid NSIDs it reported:

  unpatched                            patched
  identify_calls=2 invalid_nsid=0      identify_calls=1 invalid_nsid=1

The unpatched host never rejects the list and keeps issuing Identify
with min_nsid=0xffffffff; the patched host stops at the first entry.
The invalid list is injected by a test-only hook; a controller returning
it is not expected in practice, but the list is not validated today.
---
 drivers/nvme/host/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index cb2773773398..549be0d880d3 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4684,6 +4684,12 @@ static int nvme_scan_ns_list(struct nvme_ctrl *ctrl)
 
 			if (!nsid)	/* end of the list? */
 				goto out;
+			if (nsid == NVME_NSID_ALL || nsid <= prev) {
+				dev_err(ctrl->device,
+					"invalid NSID %#x in NS list\n", nsid);
+				ret = -EINVAL;
+				goto out;
+			}
 			async_schedule_domain(nvme_scan_ns_async, &scan_info,
 						&domain);
 			if (prev + 1 < nsid)

-- 
2.34.1

