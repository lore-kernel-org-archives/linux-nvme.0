Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1EB606A339
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 11:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vmi8T2rF;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=rS+G9SGi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eSnmrmpbDiTirS0ClAJcTlH1dVO42P05pXzzQMM8Ul0=; b=vmi8T2rFNaa+lz
	7wRJqgbCvLtBP4pyrcT6c6eWo7YwrmueQZl/WI29yxcz12+x9zy/8BBr4TFCPNGiUEAfCG/u8XiIG
	5FZn7OFQM1frusmJ1Pzl095u79cUjDbXdlnJEcy8kFl/2o2cdJYsT07xr08r2Te813LVAuGzC4Z7V
	VnjW7N02jebRPESTHDg2ojs64tMVRRWs6IxRTZq3rcIi/cEpIdArBpRq/gGbpiuWHydUhR0xBsJRI
	zjXiF/xGvHQ5ShEmkXR9jH85GGDGTaPPaw5MskNMA2pOvmsiuIl8MnyZJuKzcR8CPyrFAYzOjdSWc
	F4I7GaYVpP9CxlOeN8rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRtL-00000000CGD-3Zyr;
	Fri, 04 Dec 2026 11:55:55 +0000
Received: from mail-24430.protonmail.ch ([109.224.244.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRtF-00000000CF5-1aEg
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 11:55:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796385346; x=1796644546;
	bh=eSnmrmpbDiTirS0ClAJcTlH1dVO42P05pXzzQMM8Ul0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rS+G9SGif7T1kj78fYJnyHATRrpZOm72p7A+F5uop3MKSWplZs08cZ888q8mCYyfo
	 aW8JFFCaVy5jgRsEHrV2AA+TO5KmW67CPjZVzPZBjRKkERJXi4MzN3p3gL9z77HX39
	 UBDsCk5Adx/GsMTVlnKSTTCr/Lj4n7VH6dh83WIYLnHWD0LXJiBthsLxhhCmuT56fz
	 sgzAP29CdcTv3e4aiKUUR/95QCxWqGSNFTiF8Uby94XBOFzHOAT/Bc4gyKx9VMe6lv
	 MOhjXePFeU2Eb78kWKaJ0ZZtiuYCXcKYqVKdoYC/9biRPTyBLyCikWrbBUzn5cfpeM
	 tk0kfye4YJLUQ==
Date: Fri, 04 Dec 2026 11:55:42 +0000
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>
From: "Shu Takahashi (Velcore Consulting Inc.)" <kq5y@proton.me>
Cc: Keith Busch <kbusch@kernel.org>, Max Gurtovoy <mgurtovoy@nvidia.com>, "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>
Subject: [PATCH v2] nvmet: bound the admin queue size of a Connect
Message-ID: <20261204115532.59548-1-kq5y@proton.me>
In-Reply-To: <20261204064802.42918-1-kq5y@proton.me>
References: <20261204064802.42918-1-kq5y@proton.me>
Feedback-ID: 166749768:user:proton
X-Pm-Message-ID: 2b0daa1ae266b3fa9c809b64ab3f690161f316c6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_035552_010417_3755412D 
X-CRM114-Status: UNSURE (   9.12  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shu Takahashi (Velcore Consulting Inc.) <kq5y@proton.me>

Since commit 143667ee9a9c ("nvmet: compare mqes and sqsize only for IO
SQ") nvmet_install_queue() accepts any non-zero sqsize for the admin
queue. Transports size per-queue resources from it, and nvmet-tcp can
allocate an excessive amount of memory for one connection.

The discovery subsystem can be reached without authenticating to a data
subsystem on ports that permit plaintext connections. An oversized admin
queue can therefore exhaust target memory before access to a data
subsystem is checked.

Discovery entries advertise NVME_AQ_DEPTH as the admin submission queue
size. Reject larger admin queues before allocating a controller, report
sqsize as the invalid Connect parameter, and rate-limit the diagnostic
because it is reachable from an unauthenticated peer.

This issue and fix were identified with AI assistance.

Fixes: 143667ee9a9c ("nvmet: compare mqes and sqsize only for IO SQ")
Signed-off-by: Shu Takahashi (Velcore Consulting Inc.) <kq5y@proton.me>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
Changes in v2:
- Preserve the full author attribution with an in-body From header.
- Add Christoph Hellwig's Reviewed-by tag.
- No code changes.

Link: https://lore.kernel.org/linux-nvme/20261204064802.42918-1-kq5y@proton=
.me/

 drivers/nvme/target/fabrics-cmd.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/nvme/target/fabrics-cmd.c b/drivers/nvme/target/fabric=
s-cmd.c
index 6f0fc695e649..e65a5f0374c5 100644
--- a/drivers/nvme/target/fabrics-cmd.c
+++ b/drivers/nvme/target/fabrics-cmd.c
@@ -312,6 +312,15 @@ static void nvmet_execute_admin_connect(struct nvmet_r=
eq *req)
 =09=09goto out;
 =09}
=20
+=09if (le16_to_cpu(c->sqsize) >=3D NVME_AQ_DEPTH) {
+=09=09pr_warn_ratelimited("admin sqsize %u is larger than %u\n",
+=09=09=09=09    le16_to_cpu(c->sqsize), NVME_AQ_DEPTH - 1);
+=09=09args.status =3D NVME_SC_CONNECT_INVALID_PARAM | NVME_STATUS_DNR;
+=09=09args.error_loc =3D offsetof(struct nvmf_connect_command, sqsize);
+=09=09args.result =3D IPO_IATTR_CONNECT_SQE(sqsize);
+=09=09goto out;
+=09}
+
 =09d->subsysnqn[NVMF_NQN_FIELD_LEN - 1] =3D '\0';
 =09d->hostnqn[NVMF_NQN_FIELD_LEN - 1] =3D '\0';
=20
--=20
2.56.0



