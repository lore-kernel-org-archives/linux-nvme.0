Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D265606A31D
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 14:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=czoDvzX7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hJiGeXXu;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=aXiHPNV7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:References:In-Reply-To:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0FyPe8UGpr0Y9tJGUzp36QzG1SvZ5mHTE8Pyy4N/ses=; b=czoDvzX7o7jxN9JYzfngni5hOr
	kz1zg/dRemiVkWoCRzBBjGWDUyhFYQ2TrijZUP/OKxFuA5Eqh1reNHX56bdU0k0zRu81zIgzvr6nI
	VOaGePmTnxYPUIWv08YUvU/qN4zMVjbUgWAyCoLDDEzRoSyWol6Ap7sG7ogtpdGX2VEjQ8QR5TXJR
	R/FsweiorSBy9VSkCH5TZ/7cZ+jD28dOsO+vXCyBJbMMEcMglyzNqS2TrAvF2D2aL69cz6HrqwWUq
	6UNn9jojc5hgwvi7B57HdQf1eszj6qzR/V19Kpq1UrAkxlJPREjq7tkclus34aPZSXcR13Hg/BZbv
	dw8XtfWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIXq-0000000CFN6-0K79;
	Wed, 09 Dec 2026 14:21:22 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEso-0000000BYOh-3hmv
	for linux-nvme@bombadil.infradead.org;
	Wed, 09 Dec 2026 10:27:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Subject:Cc:To:From:
	Mime-Version:Date:References:In-Reply-To:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=0FyPe8UGpr0Y9tJGUzp36QzG1SvZ5mHTE8Pyy4N/ses=; b=hJiGeXXuOhZoLX5rLNHfu4A9tj
	nBQGQi6+hR1NG3SvQ0rMAPeGt5T5b+/n920wc6yQuhNYuYQZFvNi58zPVrszElh2ODxN7wveQox6Z
	iqjbrgcVEmW5VL/BCtgUL7DDs0qouzM7D785H7Gng+P2azDFJMFmnpj7USRYX96Qt47bCrAlVGQ6B
	wa/9ex0ZutnTxwKJ0XwKgNzecjmaHGvIutpeKXzwlmv3c8Rn5yCIc4nQNXxlAsgE4LZxXXJ1VQ5EP
	N9AGZBElPumk+OBfzdup04HidU95a7+BQGL1yLcxcsRiWTFIdMHj5EEV6mlor+5zT8VWxKowXKVsH
	OsMdMoqw==;
Received: from mxct.zte.com.cn ([183.62.165.209])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEsj-00000000bDi-2gkL
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 10:26:44 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jksSh2nVjz5B7RV;
	Wed, 09 Dec 2026 18:26:28 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796811988;
	bh=wSMoQizdtTJ7aufLs492kETgToYwGxaR+zUR33UUbtg=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=aXiHPNV7cAPtKTjDEE3hyuu1A1uFd53k+1nD2JlJQrDQ7zkqF4rGkQnAHPPeiQKXD
	 5IaGJTBxaKd9wP2G5WFEl4BtA1Dfkg8cj21rMczCtUoPwnxm05vn2my4z1AhrWNCgU
	 UFTk/oLwOWA6GbQf3uynqWRnpQ01cVTnD8hx1gWUUoI35Tlh5DaIxpcZmniQw8zpkX
	 02HjJc0gbJR6uBRTIhIxuhpdqbhpipVSLuv4gJAb8sJk/HWiO2+ERQo/aWP0PN2xZS
	 OWgscdF5XjqIqspoM5Ea7bsnkkzwt0vUQo4Hy2kFsY6UVjhPB1+S6E6mst1Q8i7FOe
	 Odter4c5nm3+w==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6B9AQMiP000695;
	Wed, 9 Dec 2026 18:26:22 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 9 Dec 2026 18:26:25 +0800 (CST)
X-Zmail-TransId: 2af96b192cd1cf5-a5368
X-Mailer: Zmail v1.0
Message-ID: <20261209182625362SRTsczUoqeY1BSdPUbyYY@zte.com.cn>
In-Reply-To: <20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn>
References: 20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn
Date: Wed, 9 Dec 2026 18:26:25 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDIvMl0gbnZtZXQ6IGJvdW5kIHRoZSByZXNlcnZhdGlvbiByZXBvcnQgdG8gdGhlIGhvc3QgdHJhbnNmZXIgbGVuZ3Ro?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6B9AQMiP000695
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 09 Dec 2026 18:26:28 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B192CD4.001/4jksSh2nVjz5B7RV
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_102643_254277_B9B08EED 
X-CRM114-Status: GOOD (  11.87  )
X-Spam-Score: -2.5 (--)
X-Mailman-Approved-At: Wed, 09 Dec 2026 06:21:19 -0800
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
allocation then either fails after the page allocator warns about the
allocation size and the command completes with NVME_SC_INTERNAL, or it
succeeds and nvmet_copy_to_sgl() fails with
NVME_SC_SGL_INVALID_DATA.  Either way a malformed request is reported
as a target problem, which the host may retry, and every attempt costs
a huge allocation.

Reject the command when the computed report size exceeds the host
transfer length, and report the bad dword.  The host has to size its
buffer for the report it asks for.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with a 4 KiB null_blk
namespace exported over nvmet-loop with resv_enable=1.

The guest sends a Reservation Report (I/O opcode 0x0e) with NUMD
0x3ffffffe, i.e. 4 GiB - 4 bytes, and a 64-byte buffer:

  unpatched                            patched
  resv_report status=0x6               resv_report status=0x6002

NVME_SC_INTERNAL comes from the failed 4 GiB allocation; the patched
target rejects the command before allocating.

A NUMD whose 32-bit byte count wraps may still pass this check; when it
does, its computed size is within the transfer length, so the allocation
bound still holds.

 drivers/nvme/target/pr.c |    6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index 8c818f24815b..9be050a76dfe 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -861,6 +861,12 @@ static void nvmet_execute_pr_report(struct nvmet_req *req)
 		goto out;
 	}
 
+	if (num_bytes > req->transfer_len) {
+		req->error_loc = offsetof(struct nvme_common_command, cdw10);
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+		goto out;
+	}
+
 	data = kzalloc(num_bytes, GFP_KERNEL);
 	if (!data) {
 		status = NVME_SC_INTERNAL;
-- 
2.27.0

