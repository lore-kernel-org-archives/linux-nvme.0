Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C606B606A320
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 11:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fAuynMe/;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=m+NzfF9e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jfyhbz2KoLtQBHEAq54nkVaY57gAQD6/kFzVAFP2AiI=; b=fAuynMe/yYxWPr
	pY6yrVGSh5PeFxojKTSfExw8jY8UYrM87pYrUzdJNo25rv1qucXZncTG0C/CsimPbwS4cy9iBBl6W
	mrUjVKj3H55Csmqq5WrYCmfjTIJZnAm/cedAyyar4mTIJvRUuRjXviIybnXero2rzNZwU7JEYlczL
	m/EVGzhEDsr3YQV4txS1vuDNnt+ggmUNEGbG4ewdu2NdI5lzgnnjVAznO2pVwDe5XQRXdxAt7Fi6d
	XkGptaYTk+u66gd9w8eQ+DBB9neWMR7ZzA69zRoo0xoZhTEo3aILC0KiPw4WsqO3MNde0vKPdgO1e
	Em+r7PJYgd1kJcsA26Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMQq-00000007fHU-1r7v;
	Tue, 01 Dec 2026 11:54:00 +0000
Received: from out30-97.freemail.mail.aliyun.com ([115.124.30.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMQm-00000007fDu-1bb8
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 11:53:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796126032; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Jfyhbz2KoLtQBHEAq54nkVaY57gAQD6/kFzVAFP2AiI=;
	b=m+NzfF9esjvW+bnCo2DDaPjWSzlTPvreQBkq8onpEq4xe4ZawexN3NAmDqdSdXQerAIfKi4nDkcldOVGg0BTiWctN32qewJhjBRCQvTHRE2hlFsZq5PmgT2AK5j4imGWD6NCBhO1jk5waCmDaGHdZI+NSvMhYz3IEpwI6cFOI5w=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R331e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XG-VYlC_1796126031;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XG-VYlC_1796126031 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 19:53:52 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 2/4] nvme: trace the Set Features Save bit from the right position
Date: Tue,  1 Dec 2026 19:53:43 +0800
Message-ID: <20261201115345.2349875-3-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261201115345.2349875-1-kanie@linux.alibaba.com>
References: <20261201115345.2349875-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_035356_618527_10787E7A 
X-CRM114-Status: GOOD (  11.69  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Save (SV) bit of Set Features is CDW10 bit 31. The trace parser
masks byte 3 of CDW10 with 0x8, which selects the reserved bit 27
instead, so the trace shows sv=0 for commands that save the feature
and a nonzero sv when a reserved bit is set.

Mask with 0x80 instead.

Fixes: a7b5e8d864b3 ("nvme: add set feature tracing support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---

Reproduced in a QEMU/KVM guest with nvmet-tcp loopback: send Set
Features (fid 0x0b) via NVME_IOCTL_ADMIN_CMD with CDW10 0x8000000b,
0x0000000b and 0x0800000b, and read the nvme_setup_cmd tracepoint.
Unpatched: sv=0x0 for the SV-set command and sv=0x8 for the
reserved-bit command. Patched: sv=0x80 and sv=0x0; the plain command
stays sv=0x0. fid 0x07 is rejected unconditionally by
nvme_admin_cmd_allowed(), so the test uses 0x0b.
 drivers/nvme/host/trace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/trace.c b/drivers/nvme/host/trace.c
index ad25ad1e40412..699c577818925 100644
--- a/drivers/nvme/host/trace.c
+++ b/drivers/nvme/host/trace.c
@@ -77,7 +77,7 @@ static const char *nvme_trace_admin_set_features(struct trace_seq *p,
 {
 	const char *ret = trace_seq_buffer_ptr(p);
 	u8 fid = cdw10[0];
-	u8 sv = cdw10[3] & 0x8;
+	u8 sv = cdw10[3] & 0x80;
 	u32 cdw11 = get_unaligned_le32(cdw10 + 4);
 
 	trace_seq_printf(p, "fid=0x%x, sv=0x%x, cdw11=0x%x", fid, sv, cdw11);
-- 
2.43.7


