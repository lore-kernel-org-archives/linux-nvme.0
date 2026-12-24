Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8BA606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 13:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eV8KDc8j;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=OFXB3YvS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:Message-ID:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0G557Npxb2lT+z0qLT7wvdEtSma3S/sTdON/EQW2O8g=; b=eV8KDc8jEr5xz5fWLvusv1DPEq
	nIqdnj/hyHXLyM2BMEHuy4dPmDwP0q8BjAcjy5+x54qMgx34oJPpuaGhlrwFcGa7Yh2q9Sp5PGvD8
	hrh3mzF6I+YNAgBY1NKlY5RyyNRU2QCP4uus0C2pMyWKzag03ho5p8XgZlAO+EGThhO/BgouNMe3z
	CpxYkL5nvERk87D9z5e5vzFQVbrtSuuX4GaBYU1It8LwxkmH2fhtj1KI9PbKPstYzJTLmxv5AOI4f
	W40/NAc43uhQcOOdp7iiP+SkLf1EuomJ+m1eO83xZRyTOJ0nZlJ3+HKvw6KsP3kfJpV/h+nRRf4TN
	X74zfUsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjHN-0000000FEUj-02Zy;
	Thu, 24 Dec 2026 13:54:49 +0000
Received: from mxhk.zte.com.cn ([160.30.148.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjHK-0000000FEUN-1fM4
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 13:54:48 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jw9N36vLgz5BNRx;
	Thu, 24 Dec 2026 21:54:43 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798120484;
	bh=NZplT1mx4hRszQkl3YV7Y+HTfHOb0H7BTnW65lc3ClA=;
	h=Date:From:To:Cc:Subject;
	b=OFXB3YvShC5rtxsd4SgOpC1o0zRQTc7aBiMo/6LCYwrPR7kOyqUJg06aWykXdD1z4
	 CKsqK7xY4uhWnv51cMPVopLR4v09tISYHPYu5LD2VoaZuP05X/xB9gYSh2BIS3fILf
	 8G3PQxjkD+92ouiMk4Pb+7z7HXE/DYz/jEIJH4HcAYWvkThhhZaqumW5drxcDb/yfc
	 Jg6PUBtCZEsFFy/bs21wXhfLgxpsWsJE5CudFy9xiS+g5NnJy/BAnbvJqv2fHcbE+u
	 Y4IRf1779o/RYEfikMkjPep2xjoahFVxU5ey6hB7GXoYijqIzfRIMVNITMaDvcoOYp
	 6SX9venOFBRYg==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BODsc1P032895;
	Thu, 24 Dec 2026 21:54:38 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 24 Dec 2026 21:54:40 +0800 (CST)
X-Zmail-TransId: 2af96b2d2420916-9cefb
X-Mailer: Zmail v1.0
Message-ID: <20261224215440323UBkiMM4_j79ZNq-ZtpVxN@zte.com.cn>
Date: Thu, 24 Dec 2026 21:54:40 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyXSBudm1lOiByZWplY3QgYW4gaW52YWxpZCBOU0lEIGluIHRoZSBhY3RpdmUgbmFtZXNwYWNlIGxpc3Q=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6BODsc1P032895
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 24 Dec 2026 21:54:44 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2D2423.000/4jw9N36vLgz5BNRx
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_055446_816010_1487209D 
X-CRM114-Status: GOOD (  15.82  )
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

nvme_scan_ns_list() trusts the NSID list returned by the target.  The
list must be ascending and zero-terminated, with no broadcast NSID, and
the driver assumes the entries are valid while using each entry as the
cursor for the next Identify:

	if (prev + 1 < nsid)
		nvme_remove_nsid_range(ctrl, prev, nsid);
	prev = max(prev + 1, nsid);

If the target reports 0xffffffff and the 1024-entry page has no zero
terminator, prev stays at 0xffffffff: prev + 1 wraps to 0 and max()
leaves prev at 0xffffffff again, so the next Identify is issued with the
same NSID.  A target that keeps returning such a full list therefore
makes the loop never end.  If 0xffffffff is the first entry, the range
removal also deletes every namespace.  The scan holds ctrl->scan_lock
for as long as the loop runs, which blocks commands that need the lock
and makes controller teardown hang in flush_work(&ctrl->scan_work).

Reject the list as soon as an entry is not strictly greater than the
previous one, and never accept the broadcast NSID.  A conforming target
returns an ascending list of real NSIDs, so nothing changes for it.
Stop the scan at the free label instead of out, the same way the
Identify failure path does, because an invalid list cannot be trusted
to describe which namespaces are stale.  This skips the trailing
stale-namespace removal based on the invalid list; entries before the
invalid one have already been processed.

Fixes: 4005f28d25cb ("nvme: avoid an Identify Controller command for each namespace scan")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v2:
- Stop the scan at the free label instead of out, so the trailing
  stale-namespace removal is skipped for an invalid NSID list.
- Fix the Fixes tag and clarify the wraparound and full-page conditions
  in the commit message.

v1: https://lore.kernel.org/all/20261223170409914RGKb6BdVwpLfnSn8Ld5P4@zte.com.cn/

Tested on 7.4.0-rc6-next-20261221 (QEMU/TCG guest) with an nvmet-tcp
target whose Identify Namespace List handler returns NVME_NSID_ALL for
every entry (test-only hook).

The guest connects and counts the Identify commands and invalid NSIDs
reported within 3 seconds:

                            unpatched              patched
  identify_calls            12                     1
  invalid_nsid              0                      1

The unpatched host never rejects the list and keeps issuing Identify
with min_nsid=0xffffffff; the patched host stops at the first entry.
The invalid list is injected by a test-only hook; a controller returning
it is not expected in practice, but the list is not validated today.

 drivers/nvme/host/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index cb2773773398..fc0be9c03af5 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4684,6 +4684,12 @@ static int nvme_scan_ns_list(struct nvme_ctrl *ctrl)
 
 			if (!nsid)	/* end of the list? */
 				goto out;
+			if (nsid == NVME_NSID_ALL || nsid <= prev) {
+				dev_err(ctrl->device,
+					"invalid NSID %#x in NS list\n", nsid);
+				ret = -EINVAL;
+				goto free;
+			}
 			async_schedule_domain(nvme_scan_ns_async, &scan_info,
 						&domain);
 			if (prev + 1 < nsid)

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.27.0

