Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C33606A31D
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 03:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mnmy2fcd;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aQVN20lW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LlXmGihwcgW9Dgq7L/ZOWDJ0bYA4Yk0d4S84gciAQCw=; b=Mnmy2fcdL8s/q2X0qN5Urh5UvR
	CNFnG63NzzqdE8NjN9NlwJJkdLead2vAvLuPWIvs4PwhKsk3FsyzV6ifnCNVtg6D1r4pCbxcjAota
	ivI3GB7RbRTZIAz1lnZqHrp5CiQZj2ltdmHpkhGj7eQf8zf4I3tWHE1jCpe5VQGhHO0EpM2aZaCoe
	XNhxmrxkY4W17CzL81YYMoZCZeGh54Bn1dbOzItRj8UmVn1KqGQ8aFgOmMEXWSnp5B2FT6Eo/CGXg
	Vl4ss0cs8KTqPw5t/Zlo/F5sjA6oAaCCwX414X83R69ERsjQSFfwsmHU8nh3iMjQL8UBZm+EfCosq
	BpKEkljw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDj0-00000002OSt-2AZQ;
	Sat, 12 Dec 2026 03:24:42 +0000
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDiw-00000002OOo-0Qa5
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 03:24:40 +0000
Received: by mail-qk1-x72a.google.com with SMTP id af79cd13be357-94961b68685so125615585a.3
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 19:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797045877; x=1797650677; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlXmGihwcgW9Dgq7L/ZOWDJ0bYA4Yk0d4S84gciAQCw=;
        b=aQVN20lWLuh9t7XGfJ+YfjiCpCifGSnZ7Sgts1DIhu8hiFQFzJSAFIw48J5ZM8Dsm6
         m9TXO/LAEDZQAD2YyIANRexVml1qkYIAF1AX9sZjQMT9Elz+9XXzDkL44PpzkX0gFb/f
         BknfUIu3Jlfy3kk0FYz3o4cV7mWPvLUaSbfovSkzhptLzTXyZwODYwIRnU+RSJRqMTgQ
         zvAuvrYrP99eadyNwjTVso9Cbu6T2+W/LpiDLFfK2V4i1mlpTj+vmoMraXXC/5TrWqlV
         uXnZn5eyxQ8bslfFCrICbcqqwfGWeRbvFNY03+mBxcjG2UTYJ3+d2KhyQXVAVpb9bqZS
         ZlJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045877; x=1797650677;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlXmGihwcgW9Dgq7L/ZOWDJ0bYA4Yk0d4S84gciAQCw=;
        b=p73lCRNHJobYBpCcmqPwJC/6TKv5WViOGP+s0pXXwSb5f4NTCu1Vb9vPMQiIzKyvPm
         Cm86wP4JbDPvVn0PwKq7LqasdD+T8CgZrpde3j9UIDyKYtTeCQKG0/AO41DARCPmj3H6
         2pamLG1roJMKAJvpsYZ5nD14yHMjC8/QGqU2yNGzUT6Bhu+jdcREM0hrt4mP230tN02c
         sVFsdzaVfEa5O1/9ZwXMaTM1o0t7ySE5VwXe9JBf1Y3GpJlPLwVEPTI0/DwcQsade2W8
         lRnEjhMHbJnYr79yl6PN4TsQiVv+hSql438jqb6fuDD8w8eTSxCNDagwsCqJkvnoG4lQ
         jk9g==
X-Forwarded-Encrypted: i=1; AL+hErHtL/zUFa7VtPiQfqQvOpok/ZLKkOj6VirAU4E0uSpQ6+hORqMvdNC0E5O0cFb4vG9xXaWdNzDIpXra@lists.infradead.org
X-Gm-Message-State: APuU4Z8ZusjKouoZ9pik4+zTWXlYLxit1Fhvlelgt23CkGsm0dtOxRRO
	tFo+VGvKVr+zYBa80GQUXfC0cdpgMlC1jwYDNiZEbshB88VMyQZrvH1q5IP6niKfYQ4=
X-Gm-Gg: AZFdTZeeJedUW0gtiToOWPC//rxRf2igmsOyoSaDCFiTN4rsU5cWht6dFyROnnU4nx5
	+tFbm2pVoxmi2ePjjNh1DqZ1d2stWBpHbMs8hyRVWj3wBECaOuNpaDddd+8j3EutDqfy2eWgGU2
	iLnCACJoxXLZtgTltL21pHaz8SP+sPKZ85g8Moty8J24sTT3kYXODosO+UD+bGzS7+dSnQPRWn6
	jLOhlx21SYJUnwA9MQiAfzoXO/kS4jyU/sNox1/pKAWndJIJkCuVMqX9BVjA+Bd1WU0w6ZetUc/
	Gqoc8kCVzs/zHGuGIbrJiiuJjWo21zYh/kToEnqWn6PvbFq0gmwT9x3+gDuQcC+B7I1TcPJsVNn
	RSqkineQs8iiaxAV8ZMFWRPrKuC/QoxfpjcTm/seOTp9XPeR6FZxFPaqJn/c6rvFKh4gYLQOt5B
	0vqv444Ql10ZnG2v5xSMQmRpdwfuWxXOKSBJWqym5MzScTGRfPuIJUia3ufIxixwuQ76xv/qqIl
	UEcVMvGeMHcfGFo6vJYv22nveqrL9fWWRkhhzB1BdATMvCQQiGf0wklNaIFbaFkz+OqeE3W+5OB
	TrIfS65yjNeE+mYN0rjslBV4v/Nchy72BzZ7ZEO4ZcrAYSI2OvB5rvHZnwi1ds+Eabt4OjB27Nx
	XiQ==
X-Received: by 2002:a05:620a:7004:b0:94a:d8ed:ad7f with SMTP id af79cd13be357-94afdf3cd4dmr38877685a.70.1797045876711;
        Fri, 11 Dec 2026 19:24:36 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be0fb8sm380722485a.11.2026.12.11.19.24.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 19:24:36 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet-rdma: reject inline data on admin queues
Date: Fri, 11 Dec 2026 22:24:35 -0500
Message-ID: <20261212032435.8982-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_192438_630805_48EE9047 
X-CRM114-Status: GOOD (  12.20  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Stellman <astellman@stellman-greene.com>

Admin queues don't have inline pages, but nvmet_rdma_map_sgl_inline()
doesn't check whether the command is on an admin queue before mapping
inline data. In testing, this caused a kernel Oops in
nvmet_copy_from_sgl():

[   37.875755] Unable to handle kernel paging request at virtual address ffff700200000000
[   37.875758] KASAN: probably wild-memory-access in range [0xffff801000000000-0xffff801000000007]
[   37.875760] Mem abort info:
[   37.875760]   ESR = 0x0000000096000005
[   37.875761]   EC = 0x25: DABT (current EL), IL = 32 bits
[   37.875763]   SET = 0, FnV = 0
[   37.875763]   EA = 0, S1PTW = 0
[   37.875764]   FSC = 0x05: level 1 translation fault
[   37.875765] Data abort info:
[   37.875766]   ISV = 0, ISS = 0x00000005, ISS2 = 0x00000000
[   37.875766]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
[   37.875767]   GCS = 0, Overlay = 0, DirtyBit = 0
[   37.875768] swapper pgtable: 4k pages, 48-bit VAs, pgdp=0000000044d58000
[   37.875770] [ffff700200000000] pgd=0000000000000000, p4d=10000001000b6403, pud=0000000000000000
[   37.875774] Internal error: Oops: 0000000096000005 [#1]  SMP
[   37.884829] Modules linked in:
[   37.885258] CPU: 4 UID: 0 PID: 119 Comm: kworker/4:1H Not tainted 7.4.0-rc6 #1 PREEMPT(full)
[   37.886350] Hardware name: linux,dummy-virt (DT)
[   37.886723] Workqueue: ib-comp-wq ib_cq_poll_work
[   37.887293] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[   37.888171] pc : kasan_check_range+0x98/0x1a8
[   37.888711] lr : __asan_memcpy+0x3c/0xa0
[   37.889124] sp : ffff800080eb7710
[   37.889537] x29: ffff800080eb7710 x28: dfff800000000000 x27: ffff0000ecc2b230
[   37.890260] x26: 1ffff000101d6ee8 x25: 0000000000000001 x24: ffff0000ed244800
[   37.890897] x23: 0000000000000400 x22: ffff0000ed244800 x21: ffff801000000000
[   37.891690] x20: ffffde780dbc7320 x19: 0000000000000400 x18: 1fffe0001c096d48
[   37.892199] x17: ffffde780e8cb6a8 x16: ffffde780e8c926c x15: ffffde780e8b53c8
[   37.892702] x14: ffffde780d432dbc x13: 0000000000000000 x12: ffff700200000080
[   37.893130] x11: 1ffff0020000007f x10: ffff70020000007f x9 : dfff800000000000
[   37.893560] x8 : ffff8010000003ff x7 : 0000000000000080 x6 : ffff700200000000
[   37.893990] x5 : ffff801000000000 x4 : ffff700200000000 x3 : ffffde780dbc7320
[   37.894426] x2 : 0000000000000000 x1 : 0000000000000400 x0 : ffff700200000080
[   37.894883] Call trace:
[   37.895045]  kasan_check_range+0x98/0x1a8 (P)
[   37.895315]  sg_copy_buffer+0xf0/0x1b8
[   37.895548]  sg_pcopy_to_buffer+0x14/0x20
[   37.895791]  nvmet_copy_from_sgl+0x70/0x104
[   37.896052]  nvmet_execute_admin_connect+0x204/0x544
[   37.896350]  nvmet_rdma_execute_command+0x1e0/0x334
[   37.896647]  nvmet_rdma_handle_command+0x378/0x9e0
[   37.896937]  nvmet_rdma_recv_done+0x288/0x794
[   37.897201]  __ib_process_cq+0xc8/0x1a0
[   37.897434]  ib_cq_poll_work+0x48/0x148
[   37.897667]  process_one_work+0x5f0/0xcb8
[   37.897912]  worker_thread+0x3ac/0xaa0
[   37.898147]  kthread+0x36c/0x41c
[   37.898345]  ret_from_fork+0x10/0x20
[   37.898566] Code: 14000004 91002084 eb04001f 540006e0 (f9400086)
[   37.898930] ---[ end trace 0000000000000000 ]---

Reject inline data on admin queues by returning SGL Invalid Offset.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 8f000cac6e7a ("nvmet-rdma: add a NVMe over Fabrics RDMA target driver")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN, sending the
Connect from a modified host: Oops before, SGL Invalid Offset after.

A reproducer is available on request.

 drivers/nvme/target/rdma.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index f386c388da18..42d0dda0e589 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -877,6 +877,8 @@ static u16 nvmet_rdma_map_sgl_inline(struct nvmet_rdma_rsp *rsp)
 	/* no data command? */
 	if (!len)
 		return 0;
+	if (!rsp->queue->host_qid)
+		return NVME_SC_SGL_INVALID_OFFSET | NVME_STATUS_DNR;
 
 	nvmet_rdma_use_inline_sg(rsp, len, off);
 	rsp->flags |= NVMET_RDMA_REQ_INLINE_DATA;
-- 
2.53.0


