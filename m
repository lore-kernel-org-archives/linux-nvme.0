Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348EF606A686
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 10:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CyAHIoQq;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jlNLZqfD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oN3gQLCfxQjoqqjVGiHHP01t7LnmzlUEZ/JAv+6BQiM=; b=CyAHIoQqVImxkv8ROy0T8HqTF/
	aa3F7RHRY9Uium4P1YTODrtBGfDbBpGeMC8/CfwxQFqH4v+75PIMfzXn0T4tdflJhZ5tXNGNSm3YF
	j0bzdzBcvL9G2DODYaYbRIc/FkkbMkVM3e90dC9suGGm1+aYyU8jJsodbsLsYBHINW7bhCaIKWdbc
	MzQKjo8dYrKVtwdzPfWsPorD6H2/I/xHUZSyPouIsp2JyaOPEGA7Jc0327Cutqz+YHNCxZGEfXED1
	XoWF/0l7Gj/PmQduEeZZ/8IR3RKbctCpva9V1D1FPui+yOGLVdGPVNfOGkEvR+1OoF4h8Dq76Nc+y
	1hm+o8Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZhQ-000000015Ah-1Lgr;
	Fri, 01 Jan 2027 10:17:28 +0000
Received: from out-121.mta0.migadu.com ([2001:41d0:1004:224b::79])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZhL-000000015AN-43zg
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 10:17:26 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=mNHxUHJEVUFsZmj9j1PnZRIJTtyqPTLNSQ+jgtEiIOg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798798641; v=1; x=1799403441;
 b=jlNLZqfDI1YcTZKFEfcGt36eOrTzxsoxx1QAPw8o7eJmjI7fUItTplHry19aSSVv0JGR6M58
 gqePhWkiN4q6Mh9XxvLH3Bcpuwb4tqpyJnU40HAuL+aQVvqaFjCo+7e2WyXoicpj67tsfNPu32y
 V7/x3EzuvBr0exT//zJnND9k=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id e4a8b7bac9c60f42;
	Fri, 01 Jan 2027 10:17:21 +0000
X-Mizu-Trace-ID: e4a8b7bac9c60f42
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: hare@suse.de,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Sreeraj S Kurup <sreeraj.kurup@linux.dev>
Subject: [PATCH] nvmet-auth: fix authentication failure handling
Date: Fri,  1 Jan 2027 10:15:06 +0000
Message-ID: <20270101101506.2861-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_021724_765502_2E18C569 
X-CRM114-Status: UNSURE (   9.15  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When Success1 fails, the code sends a Failure1 response
but does not update the authentication state.

Because of this, the cleanup code is not executed, and
some authentication data may remain allocated.

Set the authentication state to Failure1 when Success1
fails so that the existing cleanup code can handle the
failure correctly.

Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
 drivers/nvme/target/fabrics-cmd-auth.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index c95f99a7dc0a..558a5a4df78e 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -609,6 +609,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 		status = nvmet_auth_success1(req, d, al);
 		if (status) {
 			req->sq->dhchap_status = status;
+			req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE1;
 			req->sq->authenticated = false;
 			nvmet_auth_failure1(req, d, al);
 			pr_warn("ctrl %d qid %d: success1 status (%x)\n",
-- 
2.55.0


