Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4DA606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 03:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H2+r3e2C;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aSsC9AKa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qD4u5h3HbjS1UbhPBrrHkDZxy9TrlKXIAJjuC52ZE5I=; b=H2+r3e2C/d+Qux
	Z+PI/6r3Bmb+kRugse7VogVv83KLtmxFEn2P1OAcdDp6PS+uUJ3JBSUoq2q405PYhRQkd/fOWOIUo
	H04CRI9/oL415wPBhdvB6Knhd6Ib6da3B22sHwzDMn597vZoq3Kvgrp2Ds2wRmmf0SpbkgpmAodWK
	tiCZFwuJr3o0x2qvWGDyjS0fSCXRcr12qB3eSubZ4hqEUSEf8v1ul0TnpBcoJcbDbiYSBbSnNYP3D
	UGxtK2+LcC4TGyJV1uCmjAaVnv7bXzIo+CKfBNOOAnqxIt0nCtVJx0OjjoRmiX4eB4NcXUVUJkvGd
	C4cPMLqjA6+1fSOwS9qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbJT-0000000A7oO-1tE9;
	Wed, 02 Dec 2026 03:47:23 +0000
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbJP-0000000A7k8-19q4
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 03:47:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796183237; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=qD4u5h3HbjS1UbhPBrrHkDZxy9TrlKXIAJjuC52ZE5I=;
	b=aSsC9AKaij0HdFgs3ciQ5Giaq6FAs/HgbRuWHovIWK3ljUZbq1SHudwLiFHtC2q9VLAH8Ym1/A+dvnVP5JBTr/FhVpZ44NiJMti2+7ggd0dN1+IPeFTo8PT1TWGV+SmkRCOGfcIVC1UJiQYTgcvypLDxE2YUoef6C3WXU8GLIEo=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R251e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XG5ywSC_1796183235;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XG5ywSC_1796183235 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 11:47:16 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 4/4] nvmet-auth: select the configured DH group from the host's list
Date: Wed,  2 Dec 2026 11:47:07 +0800
Message-ID: <20261202034707.3844378-5-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261202034707.3844378-1-kanie@linux.alibaba.com>
References: <20261202034707.3844378-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_194719_498600_2B275BD7 
X-CRM114-Status: GOOD (  17.97  )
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

The DH group negotiation loop adopts the first offered group that
differs from the configured one and never assigns it, so the
configured group is kept even when the host did not offer it, against
the negotiation rule that the controller select from the host's list.
The fallback path is only reached for entries equal to the configured
group, which defeats its purpose.

Mirror the hash negotiation loop: record the first usable offered
group as the fallback, then adopt the configured group when the host
offers it. When falling back, regenerate the DH context with
nvmet_setup_dhgroup(), as the key pair was set up for the configured
group at controller initialization. Treat the NULL DH group as usable
like the configfs dhgroup store does, and guard against unknown group
ids.

Fixes: 7a277c37d3522 ("nvmet-auth: Diffie-Hellman key exchange support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---

Reproduced in a QEMU/KVM guest with nvmet-tcp and DH-HMAC-CHAP
authentication. The target host is configured for ffdhe2048; a
TEST-ONLY injection in the test host (not part of this patch) makes it
offer only ffdhe3072.

Unpatched: the target keeps ffdhe2048, a group the host did not offer
(observed via the selected-DH-group print). Patched: the target falls
back to the offered ffdhe3072, regenerates the DH context, and
authentication succeeds. An intermediate version that changed the
group without regenerating the DH key pair failed authentication
(host response mismatch); regenerating with nvmet_setup_dhgroup()
fixes that.

Regression without the injection (host offers the full group list):
authentication with the configured group succeeds.
 drivers/nvme/target/fabrics-cmd-auth.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 34c2e14d0bd9..96765add5e4d 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -118,17 +118,21 @@ static u8 nvmet_auth_negotiate(struct nvmet_req *req, void *d, u32 tl)
 	fallback_dhgid = -1;
 	for (i = 0; i < data->auth_protocol[0].dhchap.dhlen; i++) {
 		int tmp_dhgid = data->auth_protocol[0].dhchap.idlist[i + 30];
+		const char *kpp;
 
-		if (tmp_dhgid != ctrl->dh_gid) {
-			dhgid = tmp_dhgid;
-			break;
-		}
 		if (fallback_dhgid < 0) {
-			const char *kpp = nvme_auth_dhgroup_kpp(tmp_dhgid);
-
-			if (crypto_has_kpp(kpp, 0, 0))
+			if (tmp_dhgid == NVME_AUTH_DHGROUP_NULL) {
 				fallback_dhgid = tmp_dhgid;
+			} else {
+				kpp = nvme_auth_dhgroup_kpp(tmp_dhgid);
+				if (kpp && crypto_has_kpp(kpp, 0, 0))
+					fallback_dhgid = tmp_dhgid;
+			}
 		}
+		if (tmp_dhgid != ctrl->dh_gid)
+			continue;
+		dhgid = tmp_dhgid;
+		break;
 	}
 	if (dhgid < 0) {
 		if (fallback_dhgid < 0) {
@@ -139,7 +143,8 @@ static u8 nvmet_auth_negotiate(struct nvmet_req *req, void *d, u32 tl)
 		pr_debug("%s: ctrl %d qid %d: configured DH group %s not found\n",
 			 __func__, ctrl->cntlid, req->sq->qid,
 			 nvme_auth_dhgroup_name(fallback_dhgid));
-		ctrl->dh_gid = fallback_dhgid;
+		if (nvmet_setup_dhgroup(ctrl, fallback_dhgid) < 0)
+			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
 	}
 	if (ctrl->dh_gid == NVME_AUTH_DHGROUP_NULL && ctrl->concat) {
 		pr_debug("%s: ctrl %d qid %d: NULL DH group invalid "
-- 
2.43.7


