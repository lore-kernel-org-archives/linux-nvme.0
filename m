Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DD1606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 11:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qX08LA4e;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hGZjigpz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=emp06BN6ePO9QP02N+u0/UxZv3jNTjWA1PS7IeNDf/w=; b=qX08LA4esQkfIg
	amEWzCZST59yhE53rdfcs1dolM1M9yV+A93vFiMXwjXl66E2bZkv54pAka+BHUtSQrAHNyKAMP+AT
	zn2hIP5/OR2pAiG6LYADECzLr1fCtSZ7fKEn6elKr0ANBz13mfKJCNKoIII5uScYdfQJZJRyPxfIo
	mzv3z8EfzKnJsm1S5PdgSF8WD0doCDfi0/l5kPNe8jIgrWr10vxRymimxyXdXlAuH0Pqo292ODYZi
	a69ege1aaCOAek31XzhtgO0+iefhXB+gAFLLVDvmaaE73NX52n4U6geNQgwpE9gobTQQoaGE11zGM
	vkEoJDQKAxm50OEfr8Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYizR-0000000BOZ5-2cnf;
	Wed, 02 Dec 2026 11:59:13 +0000
Received: from out30-101.freemail.mail.aliyun.com ([115.124.30.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYizN-0000000BOU3-0ZXT
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 11:59:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796212747; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=emp06BN6ePO9QP02N+u0/UxZv3jNTjWA1PS7IeNDf/w=;
	b=hGZjigpzTQEWUkBAc4P3QdfFoP0Qil1HjsfqadreMS745AEzUXEoE6sM1WWub6WaiPHC261LcCGkfED2XsEFKutPTanQabFrT5lk+BWA3LL///uVPi5vRq5RFOxeDJ9tw3WpWHWBYJb2XcAUUNfDOLnLhVZ+fTVEYsf20nPVWoY=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R621e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGAWaz-_1796212746;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGAWaz-_1796212746 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 19:59:06 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v2 5/5] nvmet-auth: require a DH value when a DH group was negotiated
Date: Wed,  2 Dec 2026 19:58:56 +0800
Message-ID: <20261202115856.2235187-6-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261202115856.2235187-1-kanie@linux.alibaba.com>
References: <20261202115856.2235187-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035909_374484_9722D2C9 
X-CRM114-Status: GOOD (  11.79  )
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

nvmet_auth_reply() only processes the host's DH value when dhvlen is
non-zero. If a non-null DH group was negotiated (ctrl->dh_tfm is set)
but the host sends a reply with dhvlen == 0, the session key derivation
is skipped and req->sq->dhchap_skey stays NULL. nvmet_auth_host_hash()
then builds the augmented challenge from an empty session key, so the
response no longer depends on the DH shared secret, and with secure
channel concatenation the TLS PSK is derived without any DH entropy.

Reject a reply that carries no DH value when a DH group was negotiated,
mirroring the existing check that rejects a DH value when no group was
negotiated.

Fixes: 7a277c37d3522 ("nvmet-auth: Diffie-Hellman key exchange support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---

Reproduced in a QEMU/KVM guest with nvmet-tcp and DH-HMAC-CHAP. The
target host is configured for ffdhe2048, so a non-null DH group is
negotiated and ctrl->dh_tfm is set. A TEST-ONLY injection in the test
host (not part of this patch) emulates a malicious host: it computes
the reply response with an empty session key and sends the reply with
dhvlen == 0, omitting the DH value entirely.

Unpatched: nvmet_auth_reply() skips nvmet_auth_ctrl_sesskey() because
dhvlen is 0, leaving dhchap_skey NULL; the augmented challenge is built
from an empty session key and matches the host's response, so
authentication succeeds even though the negotiated DH exchange was
never performed (controller reaches live, "authenticated ... dhgroup
ffdhe2048"). Patched: the reply is rejected with INCORRECT_PAYLOAD
(failure1) and authentication fails.

Regression without the injection (host performs the real DH exchange):
authentication succeeds.
 drivers/nvme/target/fabrics-cmd-auth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index cfd6cdeab3c3..8b60065cbc2d 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -163,6 +163,8 @@ static u8 nvmet_auth_reply(struct nvmet_req *req, void *d, u32 tl)
 		if (nvmet_auth_ctrl_sesskey(req, data->rval + 2 * data->hl,
 					    dhvlen) < 0)
 			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
+	} else if (ctrl->dh_tfm) {
+		return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 	}
 
 	response = kmalloc(data->hl, GFP_KERNEL);
-- 
2.43.7


