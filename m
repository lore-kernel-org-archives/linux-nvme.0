Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6FA606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 05:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BK27Oind;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=cqZkJ5VV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:References:In-Reply-To:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m7PMuLLbPGjTuaSkMn0kHcrpon5cOnr7k3YKExnwCaM=; b=BK27OindhKPsd9R0Bn1TvkNyz9
	gKjsw26/fsETb4tN7rXwh2JhdcXWrLtReUU5lMbEfVWIPW97DInWsB6T/QTN9mRL7W5IwlEy+y56s
	Odw9GP9qNkcQG9DQIiUUvwNPdSuHarmV6GwjzgYYRzVtUQxhGHR/Bmj4JAoRlLsq91A7L4j4S0UDq
	elIeM6mDt1Rp3xuKYQvCac/FlKwc6C+cvaA3lFRQ6vtLnH6/e640kZB3mpQ+S4/pNyOKe5n0s5T50
	g/lQX5s8Tz+56/2THpwQBNO9E/+WK8h08oREJqGpujxBwmk7rmj47SaWRrLDR2slO47Ngda6Nqga/
	Sd+xg8Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xccGc-00000003z6B-49No;
	Sun, 13 Dec 2026 05:37:03 +0000
Received: from mxhk.zte.com.cn ([160.30.148.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctZ-0000000Ev0k-0c8M
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 12:05:10 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jlWbv2PCfz5B0sp;
	Thu, 10 Dec 2026 20:04:59 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796904299;
	bh=TVsV0SIC6+yPUcYj5yjIn7i2evQCOGVI1U2WDdf8YGI=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=cqZkJ5VVixXKAOkDIC5aXtXQp1S9+hyZ7HZWGAHdVJtCfy4KWnMgskoNDyTTpVq8W
	 ZCYPyzEWbXLWyYUJki6+A8jw9oMjJqcgS+Kb57EkxpNz1C0OwLkaMK1qeK3hmRJtwD
	 pj3nSOfuuyW9eQsIJGMiPMjDuyLMcUOjhwN0rXVjdEL6MkMDr8ehNnQodOA5SH0o4a
	 aO35ZrrLcrHtuNKTNrGeDhWUR6EAoVxUV6yypUIcx28gntsFVrXpbotiH1ufYaN1CQ
	 YnTVsZUbDRotnMx0YnowWZ/nc277YYRLUy/vGPZjb9IfJm60WYfDPwwhgYZaIP0kWn
	 yoVvn5V6VLbnA==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl2.zte.com.cn with SMTP id 6BAC4pIH084479;
	Thu, 10 Dec 2026 20:04:51 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 20:04:53 +0800 (CST)
X-Zmail-TransId: 2af96b1a9565897-3e679
X-Mailer: Zmail v1.0
Message-ID: <20261210200453902y8qtWwzwhuGZMgJhLgjdl@zte.com.cn>
In-Reply-To: <2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn>
References: 2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn
Date: Thu, 10 Dec 2026 20:04:53 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyIDIvMl0gbnZtZXQ6IGJvdW5kIHRoZSByZXNlcnZhdGlvbiByZXBvcnQgdG8gdGhlIGhvc3QgdHJhbnNmZXIgbGVuZ3Ro?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl2.zte.com.cn 6BAC4pIH084479
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 10 Dec 2026 20:04:59 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A956B.000/4jlWbv2PCfz5B0sp
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_040509_522834_77663810 
X-CRM114-Status: GOOD (  10.83  )
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Sat, 12 Dec 2026 21:37:00 -0800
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_execute_pr_report() takes the number of dwords from the command
(cdw10) and allocates that many bytes without comparing it to the
length of the buffer the host provided:

	data = kzalloc(num_bytes, GFP_KERNEL);

A host can ask for 0xFFFFFFFC bytes with a 64-byte buffer.  The
allocation either fails after the page allocator warns about the
allocation size and the command completes with NVME_SC_INTERNAL, or it
succeeds and nvmet_copy_to_sgl() fails with
NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR.  Either way the command
fails only after the allocation is attempted.

Use nvmet_check_data_len_lte() so the computed report size must not
exceed the host transfer length.  The helper returns SGL_INVALID_DATA
for SGL commands and INVALID_FIELD for PRP commands, with error_loc at
dptr.  A host buffer larger than the report remains valid: 781066
("nvmet: zero the reservation report tail beyond NUMD") handles that
case and zeroes the tail, so only a report larger than the buffer must
be rejected.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---

Tested on 7.4.0-rc5-next-20261204 (QEMU/TCG guest on ubuntu01,
10.57.165.8, gcc 10.5.0) with a 4 KiB file-backed namespace exported
over nvmet-loop with resv_enable=1.

The guest sends a Reservation Report (I/O opcode 0x0e) with a 64-byte
buffer and NUMD 0x3ffffffe (4 GiB - 4 bytes), with a 4096-byte buffer
and NUMD 15 (64-byte report), and with a 64-byte buffer and NUMD 15:

  unpatched                            patched
  4GiB NUMD: status=0x6;               4GiB NUMD: status=0x600f
  WARNING at ___kmalloc_large_node
  4096B buffer: 0x0, tail zero         4096B buffer: 0x0, tail zero
  64B buffer: 0x0                      64B buffer: 0x0

The 4096-byte case exercises the tail zeroing added by 781066
("nvmet: zero the reservation report tail beyond NUMD"); this series
keeps that behavior.  A NUMD whose 32-bit byte count wraps may still
match the transfer length; when it does, the wrapped size is allocated
and copied, so the allocation bound still holds.

 drivers/nvme/target/pr.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index 0dd9d7e3ba7c..fb0b9dc77037 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -864,6 +864,9 @@ static void nvmet_execute_pr_report(struct nvmet_req *req)
 		goto out;
 	}
 
+	if (!nvmet_check_data_len_lte(req, num_bytes))
+		return;
+
 	data = kzalloc(num_bytes, GFP_KERNEL);
 	if (!data) {
 		status = NVME_SC_INTERNAL;
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.27.0

