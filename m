Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB19606A688
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 10:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OGbZMX8r;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PPP+0zWl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4jnI4+bMCbqxAYLrKI7mwDJbyVkQ1LGrxbHYSzaM7BI=; b=OGbZMX8rDTeNOlRNEwNZ4e+4oR
	FEsNj0z1nn5J31P6BrIY7UFXK0Dq/ddEb3OkYUpdb0cHZj97FC2tdxX9DRuWlK1X97Edw14uUvZGR
	FlkeN0Lz3Kk7tz6fDYXojRU1RKu0/wJ1dZ780kesk4Nm32OnxnqDK0hJrQ+G4vC74ItoOV6qi2jHS
	MrijRQgbnw9nbpp9Kepyb2mYyoF3rN3TriL2ziYBXkMqnnv2LTGCku514mJitPSVTMtSX+bmMeBdN
	vbMpD/Ea8CcBo3kz3if60MOp/Ot35/cfw0bwzlvzS2iq6gXz3tFoo54wVjve1CKl3CvG2sYGUaa8a
	rvPLLYBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xja86-000000016Sl-0C37;
	Fri, 01 Jan 2027 10:45:02 +0000
Received: from out-41.mta1.migadu.com ([2001:41d0:203:375::29])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xja82-000000016RD-3Qi9
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 10:45:00 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=CzkvL+6AzB5SWmYWp/Xt2kQFNgzJ5HKQejp02RTrZdI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798800295; v=1; x=1799405095;
 b=PPP+0zWlp+zGd1Jlyn/HoeqCPEZJJlI5RixTOLLB5uyVCKtzuaK8U7E5swNnG2+Qesz6sLeu
 kzcJpOgxvJOWhbJRoDZGjr1VZAoRSbIenXI850xv4eVFUgjzNxhDPlBaZcqbjQbmcM74WQF3/Ub
 xWTJJ6FjRiE2rH+wD9kHxlpY=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 7224c1fc2c86a701;
	Fri, 01 Jan 2027 10:44:55 +0000
X-Mizu-Trace-ID: 7224c1fc2c86a701
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: hare@suse.de,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: sreeraj.kurup@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: [PATCH v2] nvmet-auth: fix authentication failure handling
Date: Fri,  1 Jan 2027 10:43:14 +0000
Message-ID: <20270101104314.3157-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_024459_342587_B2024C5F 
X-CRM114-Status: UNSURE (   9.55  )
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

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
v2:
 - Add Fixes trailer.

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


