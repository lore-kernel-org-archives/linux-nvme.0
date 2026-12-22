Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9264606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 06:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RrrXwXm7;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OkFjm/3W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dn22sabBg+T5VUBxrjKXO4HFNM2Enfwm6Bg8AxB4hEA=; b=RrrXwXm7O0SmAopVe9Zg2IvBXX
	KXUUhe4RVe2QkNOFxagZ18nqjMxRCcs/rYueaUCFsrhPu8BqfwOJocCoxy5xL8MPBTYSLta0T2yhm
	S8hlhrspYvY7IEUCarcyEHHiWFbZ3ITu4N3KBZJi3tYNQCTV6IHtZaYG1vCCVn0qTYPMjZUwkwOfi
	lIaHyJZdcxTT+jHzgIUWkXXCSEPHdLJa2n/mgfBLTP6ne999WIvyjA0r5rqwliYT+Ji/ASYyAwwJh
	AA1aiH4VKSKMBefpyIP9XOf5RMrnJyF2TsmQs4SGWJgkVjpohXYYdFaXotQ5NLLy5+G9b+Ly3yf7D
	Cy7/Unew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftOL-00000009q1k-3ZYK;
	Tue, 22 Dec 2026 06:30:33 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftOI-00000009q19-0QAJ
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 06:30:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=dn
	22sabBg+T5VUBxrjKXO4HFNM2Enfwm6Bg8AxB4hEA=; b=OkFjm/3WrrdztcPZQ8
	WI1hetMMKRLRiK1diJsnKZ0BWBHGUx5oKN9rHCOxW2ABLQLnJfQ83QNBWxkBSLO7
	Lws3xa/Ny00Tklz1dzqdEBYYFaiPN8pXyJuvr0cOmB15lvBuYeyv8Iv1lA3nNMUG
	7o1rRo6IL7I/p1EjrrnF662vE=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAHIhnwGCpr8SDvMQ--.9297S2;
	Tue, 22 Dec 2026 14:30:08 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux-nvme@lists.infradead.org
Cc: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com
Subject: [PATCH] nvmet: reject DSM commands with too many ranges
Date: Tue, 22 Dec 2026 06:30:07 +0000
Message-Id: <20261222063007.1681655-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgAHIhnwGCpr8SDvMQ--.9297S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyDJw18XF1UAr45ZrW8JFb_yoW8WF17pa
	n09a4YyrWxWFWvyr48A3yUZas5JwsYk3y0qa4Sqwn5ZFsxG3yrZrs8K3WavF4YyFZ0g34j
	vF47Zas7Z3yUXFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jnF4iUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RCntWsqGPDkkAAA3u
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_223030_566646_55F5D151 
X-CRM114-Status: GOOD (  10.68  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet: reject DSM commands with too many ranges

The NVMe DSM range count is zero-based, but the target accepts values above
the 256-range limit. A 4 MiB request can therefore make the file backend
iterate 262,144 discard entries for one command.

Reject an `nr` value of 256 or greater while parsing the command, before
mapping or processing the range list. Keep the full 256-range request valid.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: Current-HEAD x86-64 QEMU NVMe/TCP target test: 256 ranges accepted;
        262,144 ranges rejected with INVALID_FIELD|DNR; git apply --check;
        strict checkpatch.pl.
Reproducer: The deterministic NVMe/TCP test source, config, and QEMU logs
        are available to maintainers on request.
Patch summary:
https://gist.github.com/shaos26/beca88e965e7e49e48c30d137b20d5ac

 drivers/nvme/target/core.c |    5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index e31d65228c119..509dea46cd814 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1134,6 +1134,11 @@ static u16 nvmet_parse_io_cmd(struct nvmet_req *req)
 	ret = nvmet_req_find_ns(req);
 	if (unlikely(ret))
 		return ret;
+	if (unlikely(cmd->common.opcode == nvme_cmd_dsm &&
+		     le32_to_cpu(cmd->dsm.nr) >= NVME_DSM_MAX_RANGES)) {
+		req->error_loc = offsetof(struct nvme_dsm_cmd, nr);
+		return NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+	}
 
 	ret = nvmet_check_ana_state(req->port, req->ns);
 	if (unlikely(ret)) {


