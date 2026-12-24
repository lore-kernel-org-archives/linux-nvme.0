Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04095606A686
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IrNtCpnv;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BStdju4I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wD1vC8CwzUuOHwRX85rSqqt8BuHVsZk43p9WOQAO4Ok=; b=IrNtCpnv/K57Ng
	rbZ6YoWDnJ5wZdpUBSGw1bh4OVhpdGiI8GThD11sfFPHR8NUGmMHHNALjUGTh3qpKLJl9gFInCewH
	/6Ob98LhQStMbGEIm/S5/LG0JDh4FC+cOjPccqB6y4KJ6E1iQXB11DOyDQU8BWjP1ga29/MY/cMH3
	9F56j4fqPyUqQUismSEMa1xu7PWDwmtu18pGzfjYrLdtLgJj8p+hlgcpI8JuDv0+nrQkS97cOgSyL
	RlsiFnkHkMZQX2wOli79E4gQbWN7TNBrVEOAp17v5hSh2+JYF4PUbHsZ++JTJndCZSP0E5sf3or3o
	ze8uoevGcd8VU+btGswg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDc-0000000EPS2-2EGZ;
	Thu, 24 Dec 2026 04:14:20 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDX-0000000EPPN-2zn1
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:17 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38ab58f2d41so5780675eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085655; x=1798690455; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wD1vC8CwzUuOHwRX85rSqqt8BuHVsZk43p9WOQAO4Ok=;
        b=BStdju4IcY2WC7O+bA8om+PTGykVvXtReWLUx14UcnaRNHjCCrMof+kS71pazQdfVA
         9BavaUMffRdbv6zIwoUbkoDklVzOaib3EcvkHyiV0q1Yecms0rO+BG4Hi80oU7SuDVrG
         ngH//34AA3BBlfTm1DftSdZ1Lze1+urIvcBgB8N4+0BH//+sElYFM6yC8CF0J0Zgnbk8
         cuTc9O+BjsFSl3kKoz6M/yGCfONxQh+AqIULBn1ZGk4Auin6yl2xB3gX+A7tqT3v7eI3
         wmeAI/4aD/RAVayJsTyBI/M9emGg5ZTif+r04EaaTEgD38K5m2Nnd3xcp3idKGsZD3t1
         h0tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085655; x=1798690455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wD1vC8CwzUuOHwRX85rSqqt8BuHVsZk43p9WOQAO4Ok=;
        b=Mb5Ez7geXjqwAh1mYzZhM+1W8kNzNfiIOAW4I+iJbRtDG4MAHgi69PeEaSdai2d8wR
         4v+DEm4x/EJhuM2clAzvjvCbVhkoD9YsIoxGLxyGWE2PXjfuYkDAYx5BUofZM1jRWjCV
         Obs4KpqTvc4HRBcHimTd+QZ9x+Tqzdy5AxAfdVZem4m7jrOYvxZU97gisu9ObLSUtv8A
         /PpHxxG/OgAziUKSggyWPrKZBAexpmXRBzHLW820t0XLOxIT+YL80mGJp0KrUb193RVQ
         Dm9JJEYCrDMqilu5OP8aizPf4AEj+o6xdkgK8YkCdgCkZQb6rKc0GUac3oDHKBchJ+36
         hdhg==
X-Forwarded-Encrypted: i=1; AL+hErH1KIsac3MMigUF5XUfEXmGhaTX1nxjqsKP8NGuc8us8metXLwXQTQRn1tv31ghgs3JEZ2Nus+B7WM+@lists.infradead.org
X-Gm-Message-State: AB4q+uGOF10cw7HgGV4jET15oJ2offWhEoe2G2SDchvS+foYQv3NVevO
	EvCj6WiveEpjvk+Ie3Wbb0d3/GdW9t2XVFcYp5G3F/qP938EIHi7f7eYhxxUvsohbT0=
X-Gm-Gg: AZFdTZfknY1QLDy0CmynMCm4+tfkF5DaUyidLC8QKnPQO2e4O2SRk6aEn1bf+vHsW80
	lolFGISb0emiZoAzNQrVAl4WEdJlr0HSWb50gCi7Q/89l/FK13veEG/zPA7L315+x1zkOMsQ/ku
	2fCE9XtQeCJKtIvqmoESpv60lcDI7IRjjvFfxwXMwmvJ3KWMRhz6wU7qhs1nLXx+nMrAevkBZx/
	43/v0xkRH+7Hm+kXmE+zaCXS6HmYpdolf8FmEhdxpUZj6+MSFCUUue6ptEDDQpT9UQfTQmUY72b
	rT3sKgVkdm3pF7K7m8upL3Z0l1Ubg6LQJxPjK7X4jz5qfsJcujyDl91QHjhbwhS2DlyINCnzdZA
	KvE3gW2oevqzn96upWuDlzWpcjbbUNFrZar6wZgORjHXS7CzOCRxs2pXY4b9/kdns1WY2OrK0NZ
	ufi8LdcbsAl2DL6j/bNJtRB2FTF+oqhmhsKrmjiQHprUbS0tXzAcHjZvpSrOsWH4rRQX8d6aPOm
	Fxtlhgdug9bLpudZhJckQ/Zgt+cbuKOupJAKuLZihg6hFEmyHbxdeL3mQrj731tCNm7aoCPp0ni
	sz03p8No+OikuMU8y4LAlh8oYYUs4wMO992kWWzWXwNSOFU2/C50SVWbsZTxey4daS0Gbbp+hqS
	LOAwQ
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38b2796e5c4mr10131776eec.28.1798085654439;
        Wed, 23 Dec 2026 20:14:14 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:14 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH v8 01/17] nvmet: Rapid Path Failure Recovery set controller identify fields
Date: Wed, 23 Dec 2026 21:12:48 -0700
Message-ID: <20261224041350.4091690-2-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201415_756889_EA4F0219 
X-CRM114-Status: GOOD (  17.26  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TP8028 Rapid Path Failure Recovery defined new fields in controller
identify response. The newly defined fields are:

- CIU (Controller Instance Uniquifier): is an 8bit non-zero value that
  is assigned a random value when controller is first created. The value
  will be incremented when RDY bit in CSTS register is asserted.
- CIRN (Controller Instance Random Number): is 64bit random value that
  gets generated when controller is created. CIRN is regenerated every
  time RDY bit in CSTS register is asserted.
- CCRL (Cross-Controller Reset Limit): is an 8bit value that defines the
  maximum number of in-progress controller reset operations. CCRL is
  hardcoded to 4 because TP8028 recommended a value no less than 4.

These fields are set for non-discovery subsystems only.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Daniel Wagner <dwagner@suse.de>
---
 drivers/nvme/target/admin-cmd.c |  5 +++++
 drivers/nvme/target/core.c      |  9 +++++++++
 drivers/nvme/target/nvmet.h     |  2 ++
 drivers/nvme/target/passthru.c  |  1 +
 include/linux/nvme.h            | 10 ++++++++--
 5 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index f12d83098644..5710ae53eb83 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -702,6 +702,11 @@ static void nvmet_execute_identify_ctrl(struct nvmet_req *req)
 	id->mdts = nvmet_ctrl_mdts(req);
 	id->cntlid = cpu_to_le16(ctrl->cntlid);
 	id->ver = cpu_to_le32(ctrl->subsys->ver);
+	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
+		id->ciu = ctrl->ciu;
+		id->cirn = cpu_to_le64(ctrl->cirn);
+		id->ccrl = NVMF_CCR_LIMIT;
+	}
 
 	/* XXX: figure out what to do about RTD3R/RTD3 */
 	id->oaes = cpu_to_le32(NVMET_AEN_CFG_OPTIONAL);
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index adbdc6f51a40..3365735508d9 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1620,6 +1620,10 @@ static void nvmet_start_ctrl(struct nvmet_ctrl *ctrl)
 		return;
 	}
 
+	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
+		ctrl->ciu = ((u8)(ctrl->ciu + 1)) ? : 1;
+		ctrl->cirn = get_random_u64() ? : 1;
+	}
 	ctrl->csts = NVME_CSTS_RDY;
 
 	/*
@@ -1920,6 +1924,11 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	}
 	ctrl->cntlid = ret;
 
+	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
+		ctrl->ciu = get_random_u8() ? : 1;
+		ctrl->cirn = get_random_u64() ? : 1;
+	}
+
 	ret = nvmet_ctrl_init_pr(ctrl);
 	if (ret)
 		goto init_pr_fail;
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 9a7350cb1451..be99f2efc5e1 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -290,7 +290,9 @@ struct nvmet_ctrl {
 	uuid_t			hostid;
 	u16			cntlid;
 	u16			max_qid;
+	u8			ciu;
 	u32			kato;
+	u64			cirn;
 	bool			tbkas;
 
 	struct nvmet_port	*port;
diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index f1a95e295583..9f5d0e728412 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -106,6 +106,7 @@ static u16 nvmet_passthru_override_id_ctrl(struct nvmet_req *req)
 		goto out_free;
 
 	id->cntlid = cpu_to_le16(ctrl->cntlid);
+	id->cirn = id->ciu = id->ccrl = 0;
 	id->ver = cpu_to_le32(ctrl->subsys->ver);
 
 	/*
diff --git a/include/linux/nvme.h b/include/linux/nvme.h
index 5ce0ff0479ae..e609978a2862 100644
--- a/include/linux/nvme.h
+++ b/include/linux/nvme.h
@@ -21,6 +21,8 @@
 #define NVMF_TRADDR_SIZE	256
 #define NVMF_TSAS_SIZE		256
 
+#define NVMF_CCR_LIMIT		4
+
 #define NVME_DISC_SUBSYS_NAME	"nqn.2014-08.org.nvmexpress.discovery"
 
 #define NVME_NSID_ALL		0xffffffff
@@ -328,7 +330,10 @@ struct nvme_id_ctrl {
 	__le16			crdt1;
 	__le16			crdt2;
 	__le16			crdt3;
-	__u8			rsvd134[122];
+	__u8			rsvd134[1];
+	__u8			ciu;
+	__le64			cirn;
+	__u8			rsvd144[112];
 	__le16			oacs;
 	__u8			acl;
 	__u8			aerl;
@@ -389,7 +394,8 @@ struct nvme_id_ctrl {
 	__u8			msdbd;
 	__u8			rsvd1804[2];
 	__u8			dctype;
-	__u8			rsvd1807[241];
+	__u8			ccrl;
+	__u8			rsvd1808[240];
 	struct nvme_id_power_state	psd[32];
 	__u8			vs[1024];
 };
-- 
2.56.1


