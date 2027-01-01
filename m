Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7C2606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 07:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0bU6isOR;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PB2bXqPy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CsxA+YUCSykery0pDD1wV4jh35GPvhKSt17CgRyK3Q0=; b=0bU6isOR0UdK0+/jlPquvx6Xlz
	p/6fDsCyTJDTd6ckJ2TorPL3sHF0UHc0D2sKsoABI0wQ/J7EsxwyFsIzlMhdrjRzIU5qddCXzsOGK
	CjqVRpF4/Dcpg189tF6YibRQmoS3J/LiqvV5w8sULXC1MFVMcSNEKXBEL+2a4DkPo9U8Pr+TTbXrE
	vfidWPpzWmtzXMAmTnELjC20W54vRMfm+ssIW6q+lfwH5AFPpu65pfbGBxFQKh+4MGJoXcEEHAXqb
	qwY6noPW2LLpf2F8VFBvpTzVJxmRFF7EZR7Itr7k9qC4Nv434CKqrzFzdeAoeKXLHNZN3lMrOG6wF
	fShGumNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjWum-00000000w6k-3mlR;
	Fri, 01 Jan 2027 07:19:04 +0000
Received: from out-235.mta0.migadu.com ([2001:41d0:1004:224b::eb])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjWuj-00000000w6L-0tey
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 07:19:03 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=nkPyQcsRh6LXAS+9Vj21wtp5jGw1bipt5+wEx5vj7/I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798787936; v=1; x=1799392736;
 b=PB2bXqPyl5ruYTO+S5IIm5dHpLvl9xXBMgnMakQE7LUsHYD0PBAGTkjXlqnwVNUtoktTlUC7
 5OX64wjSJ3jN11HxS6JlIf62CibX+BJ0gcMUCEA1JTVr+L+qg8yBt179QPy+X+BwSJA/fBytWBV
 KRfxSLiQIr74k6GOGsGE/7Z0=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 46075e212e173b31;
	Fri, 01 Jan 2027 07:18:56 +0000
X-Mizu-Trace-ID: 46075e212e173b31
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: kbusch@kernel.org,
	hare@kernel.org,
	hch@lst.de,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Sreeraj S Kurup <sreeraj.kurup@linux.dev>
Subject: [PATCH] nvmet: Clear changed namespace list only after successful transfer
Date: Fri,  1 Jan 2027 07:15:52 +0000
Message-ID: <20270101071552.2852-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_231901_392885_143A1F5D 
X-CRM114-Status: GOOD (  11.25  )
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

Currently, the changed namespace list is cleared even if copying
the log data to the host fails.

This can cause the controller to lose pending namespace change
information before the host receives it.

Fix this by clearing the changed namespace list and the associated
asynchronous event notification only when the log data is copied
successfully.

This ensures that pending namespace changes are not lost when the
transfer fails.

Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
 drivers/nvme/target/admin-cmd.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index e0be6eb0fa04..ee5e7924339d 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -485,8 +485,10 @@ static void nvmet_execute_get_log_changed_ns(struct nvmet_req *req)
 	status = nvmet_copy_to_sgl(req, 0, ctrl->changed_ns_list, len);
 	if (!status)
 		status = nvmet_zero_sgl(req, len, req->transfer_len - len);
-	ctrl->nr_changed_ns = 0;
-	nvmet_clear_aen_bit(req, NVME_AEN_BIT_NS_ATTR);
+	if (!status) {
+		ctrl->nr_changed_ns = 0;
+		nvmet_clear_aen_bit(req, NVME_AEN_BIT_NS_ATTR);
+	}
 	mutex_unlock(&ctrl->lock);
 out:
 	nvmet_req_complete(req, status);
-- 
2.55.0


