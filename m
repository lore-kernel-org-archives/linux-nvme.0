Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0D7606A32E
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 11:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ts9M4Y/I;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NLdDeIzU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OA3GDvtuU2JfoCd8+rXHyjiWJX0B7R4bh1JjwwTqrms=; b=ts9M4Y/Iq/GCgD
	0C+WPytGidkeuc+QzQ1uUNOBeXXDCV1x7J0NZo6Gyq3beDwhXsWIp5O4QxrcWBcdXzRGA/Too2v6s
	Krwn9ZGHk479PdHST2McEHldPi2If2FuS2B9gMEwOj2jLUU/okFHoW1wG0W0Cz9YTy5FONz6FXDgq
	wrC2oJVMKjKnvtcfPpSP8q5xRUBX6+T6aC7ubKvKyo/THqZmN3zxKymSG+4Nd9bX3tw8wbTCNTTih
	JO1hNVPKSzWNKCOKHPbhStIXrkMeUdevIayXJQ+Oqy0ado4nfyJc3rQ+QksnK5GXDaKVq16BGS+oi
	On/m/ugFSYjet5R9rpwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYizR-0000000BOYk-2CXU;
	Wed, 02 Dec 2026 11:59:13 +0000
Received: from out30-124.freemail.mail.aliyun.com ([115.124.30.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYizM-0000000BOU1-2Sad
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 11:59:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796212746; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=OA3GDvtuU2JfoCd8+rXHyjiWJX0B7R4bh1JjwwTqrms=;
	b=NLdDeIzUgWt6jwsQ++H9bXG9w64zHjli+27lSBS6kDVrbxBEkny1YMVISU3eyVjENdwk8UPjZUpa2X5XZxbUC+wn1wGlcVwjbJQ9YPAVPfzvcrtTcXI5n16n7Kl8K/7FHKlBOX7VDdIMw8z/hiJQBbzPHAYILoX4hEbY5zF9xok=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R981e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGAePUK_1796212745;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGAePUK_1796212745 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 19:59:05 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v2 4/5] nvmet-auth: reject negotiation when the configured DH group is not offered
Date: Wed,  2 Dec 2026 19:58:55 +0800
Message-ID: <20261202115856.2235187-5-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261202115856.2235187-1-kanie@linux.alibaba.com>
References: <20261202115856.2235187-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035908_795819_5DF7904F 
X-CRM114-Status: GOOD (  18.41  )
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

The DH group negotiation loop stores the first offered group that
differs from the configured one in a local variable that is never
used, so the controller keeps the configured group even when the host
did not offer it and advertises a group outside the host's list. The
fallback path is only reached for entries equal to the configured
group, which defeats its purpose.

The DH key pair is set up for the configured group at controller
initialization and is shared across all queues, so switching to a
different group during per-queue negotiation would require regenerating
controller-wide DH state. Instead, check that the host offers the
configured group and fail negotiation if it does not, leaving the
configured DH context intact.

Fixes: 7a277c37d3522 ("nvmet-auth: Diffie-Hellman key exchange support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---

Reproduced in a QEMU/KVM guest with nvmet-tcp and DH-HMAC-CHAP
authentication. The target host is configured for ffdhe2048; a
TEST-ONLY injection in the test host (not part of this patch) makes it
offer only ffdhe3072.

Unpatched: the negotiation loop keeps the configured ffdhe2048 and
advertises it in the challenge even though the host did not offer it.
Patched: negotiation fails with DHGROUP_UNUSABLE because the configured
group is not in the host's list.

Regression without the injection (host offers the full group list,
including the configured ffdhe2048): authentication succeeds.

Changes since v1:
- Drop the fallback to another offered group entirely. Regenerating the
  controller-wide DH key pair from per-queue negotiation races with
  other queues using it, and falling back to the NULL group downgrades
  the configured FFDHE security. Instead just require the configured
  group to be offered and fail otherwise (Sashiko).
 drivers/nvme/target/fabrics-cmd-auth.c | 30 ++++++--------------------
 1 file changed, 7 insertions(+), 23 deletions(-)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 34c2e14d0bd9..cfd6cdeab3c3 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -47,7 +47,7 @@ static u8 nvmet_auth_negotiate(struct nvmet_req *req, void *d, u32 tl)
 {
 	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	struct nvmf_auth_dhchap_negotiate_data *data = d;
-	int i, hash_id = 0, fallback_hash_id = 0, dhgid, fallback_dhgid;
+	int i, hash_id = 0, fallback_hash_id = 0;
 
 	if (tl < sizeof(*data) +
 			sizeof(struct nvmf_auth_dhchap_protocol_descriptor))
@@ -114,32 +114,16 @@ static u8 nvmet_auth_negotiate(struct nvmet_req *req, void *d, u32 tl)
 		ctrl->shash_id = fallback_hash_id;
 	}
 
-	dhgid = -1;
-	fallback_dhgid = -1;
 	for (i = 0; i < data->auth_protocol[0].dhchap.dhlen; i++) {
-		int tmp_dhgid = data->auth_protocol[0].dhchap.idlist[i + 30];
-
-		if (tmp_dhgid != ctrl->dh_gid) {
-			dhgid = tmp_dhgid;
+		if (data->auth_protocol[0].dhchap.idlist[i + 30] ==
+		    ctrl->dh_gid)
 			break;
-		}
-		if (fallback_dhgid < 0) {
-			const char *kpp = nvme_auth_dhgroup_kpp(tmp_dhgid);
-
-			if (crypto_has_kpp(kpp, 0, 0))
-				fallback_dhgid = tmp_dhgid;
-		}
 	}
-	if (dhgid < 0) {
-		if (fallback_dhgid < 0) {
-			pr_debug("%s: ctrl %d qid %d: no usable DH group found\n",
-				 __func__, ctrl->cntlid, req->sq->qid);
-			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
-		}
-		pr_debug("%s: ctrl %d qid %d: configured DH group %s not found\n",
+	if (i == data->auth_protocol[0].dhchap.dhlen) {
+		pr_debug("%s: ctrl %d qid %d: configured DH group %s not offered\n",
 			 __func__, ctrl->cntlid, req->sq->qid,
-			 nvme_auth_dhgroup_name(fallback_dhgid));
-		ctrl->dh_gid = fallback_dhgid;
+			 nvme_auth_dhgroup_name(ctrl->dh_gid));
+		return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
 	}
 	if (ctrl->dh_gid == NVME_AUTH_DHGROUP_NULL && ctrl->concat) {
 		pr_debug("%s: ctrl %d qid %d: NULL DH group invalid "
-- 
2.43.7


