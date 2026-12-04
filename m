Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F226C606A32D
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 06:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CmMI8kgw;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mQzcZgmM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=msrIngoXl3LpMvsWakrgpf2NsJWbBropInBaiQrfG2U=; b=CmMI8kgwyekUStHaFz5m100BCG
	Z+H6AZFx31SjSs3rsZil62tEto9l0tbvGueQ8PW1mwfE4BnaHNJXLxb786kWmG3F36RGPnYn4IWgO
	P6faASCUdf9uJQq+VkLJfjtsvC8B2QMCMaP4eQTmoPVaVhOTdIM8UtnxSiiIaWWxuxuKMvE7n4dk5
	rk+8KUtYyYC0BJ2j+s7DHs5DmRTbBD8IfiQoU8yKTOIhlabKAMw4DJKEmAwf2gqH6AORaGv2jvLie
	/cuqgdBMj7qLFLjYI+UbQB4VAyujYJ0PV/L6QySuZiSguZ4tTv6UcmqTMBLuHiuHBwG2T8k5iem9z
	Kdbn2Xrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN6E-0000000GqHi-0pp5;
	Fri, 04 Dec 2026 06:48:54 +0000
Received: from mail-10696.protonmail.ch ([79.135.106.96])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN5k-0000000GqE6-1A1g
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 06:48:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796366899; x=1796626099;
	bh=msrIngoXl3LpMvsWakrgpf2NsJWbBropInBaiQrfG2U=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=mQzcZgmMS+AOneBzHiJuQJ0clXNQ/7jkUKPb6qawMKqMXb2hM+5aKl3fJM+PJqqju
	 QpXBUAtAN3GYl1n6EXHOl0qGO6wRtd8FslQ0Glu0j/TLPLu69bk/xAO406XePJ67WO
	 NUc9aWZQk8CHKQBjiK3fcRvRWAonqDykfGcGu7r0Tk2TrJzIe7B98QvwQ9lSv6Kbch
	 U25S9meBMNou6ptZbAgm+nAElhiwNQz3sV0VnTi1vCGP4hda3s6zpF9Jui6K5qlKN+
	 w7d6BpTY5IYmOOQESQofF2iSSUE9D2BLcsiET7k2mc//wnQwDOz5skEkcaetsARGT4
	 p5a15B3vQW3Gw==
Date: Fri, 04 Dec 2026 06:48:13 +0000
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>
From: kq5y <kq5y@proton.me>
Cc: Keith Busch <kbusch@kernel.org>, Max Gurtovoy <mgurtovoy@nvidia.com>, "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>
Subject: [PATCH] nvmet: bound the admin queue size of a Connect
Message-ID: <20261204064802.42918-1-kq5y@proton.me>
Feedback-ID: 166749768:user:proton
X-Pm-Message-ID: 3d85e707f2feacc43e9954928ec53bdf57c84b19
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_224824_933905_80C06207 
X-CRM114-Status: UNSURE (   7.78  )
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
---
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



