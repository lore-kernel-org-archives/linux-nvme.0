Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1969E606A32F
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 15:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rbwj8Sgn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6INdo/X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iXY9OgLgHv4blOR67a1Zf7wSjegKExtAJud/KqG8fvA=; b=rbwj8Sgn13U/teZ7If3lrsKdoM
	2Yjc3C0ZDLMZZ7W4pQcW7vssZhuiQEQxu66p7gsEvUMzSt0q7GqzYZZ1sYbN2vRvNQZvIoXhvrRTn
	oFAMvkAnV72zaIBEFHGhTzfOSY1WQSqCChp3+fvi6qh9JwytRjpV4eb1qlKtr8RPtfcOLVBjU+CG/
	JGEYm6/VaAvlfRB6vTJBIPK0lqRTonUPPoXKNaf9XD+Xg91r34z+9KirRtPWgnGCVtJIwR7xSvI4/
	O9XWy8eUvmX40wXuQLmV2rP5r5w9/T0idIaTfLEIhzNUN+NI0+qK1yY+4LBmZu6XyQUCIPmtxePfL
	xiqU1EGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaalw-00000006EdL-1Fwk;
	Mon, 07 Dec 2026 15:37:00 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaalr-00000006Eal-0k6f
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 15:36:59 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1878400b3a.0
        for <linux-nvme@lists.infradead.org>; Mon, 07 Dec 2026 07:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657814; x=1797262614; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iXY9OgLgHv4blOR67a1Zf7wSjegKExtAJud/KqG8fvA=;
        b=M6INdo/X/bU91IP2OSPeY8yjMND3rk/96SAtlRK8/PZzzlfUL+l594ar31Yj+KtYEO
         LD5VO3BUUe367cH9MDYrEnvcmgl/mjMxC3aLRi/hjqGVIUcCr1jJla5nB10oWDbSMxdu
         K4pQeslp314lwY708UhSH/qYXlemStNt3A4vYgDLOyeIMK3Do4J6IG2Lyp6o08rdWmWd
         TKmEJTjGmgqcYY514IhyBLsaC9ecfE/Ny5j50xeEBYoMpQz0Cko8UrJhG3vYu5yHC3bc
         VDSEVWwAHM/the9DUaz1wnRcW+umqGyPD1imaU1N9zpmbl17pUU76ntJRw2xvosru6aT
         NwpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657814; x=1797262614;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iXY9OgLgHv4blOR67a1Zf7wSjegKExtAJud/KqG8fvA=;
        b=Dt/fwNN1y/e2Tqu9njgCF+4RJnFemDuLW4jiOFr4WbVn1DxLS2uG+ZwQtuPXfMIjNL
         uCHFMtujY3DSpb6SFHAGJosxINBIidiQGb+ByVcWFs3Z/g+j6lv4xwLGNThDYg1kOMTP
         GePfMXAofoaZKKdU0/rWls7NVesJ3UDsWzRlPR8AHTT905CUonRrUgF0dW/2DQJLwSG0
         CiXVuu29woZZV0AoML2MYJ+DWZTtoGrVewVUfxWoSRl/cZi6h8eO4blzzITnIPbz+kWh
         nU8MoGtWynvq3MypcRc7ahGGUkfktpVbYrvpJkM9/bBFUMHHVyb5zN5LWxeXPiGX/iKH
         SE4Q==
X-Gm-Message-State: APuU4Z80Hc6zFFxrv2YrS4yaOBCAvmJYnMua4a7G6k8XeDTgFZEzhDN+
	IMuMvJw72rE7aUNdWsgyFJcDZA5x5KiD4enASrvJnfwus+9a1KVwwtMCYJY4B6lt160=
X-Gm-Gg: AZFdTZcyAwI6HHeqnyK+H8apqm5e3UOMkDGjGNlFL3lrqh5F6Lr5fizvIX5mL1botYO
	NLMn+d/wJxejElQvRh/GkN8v1lnOEYUBaRxPpPF7BUHkT5LfenfpxUMZeju4j1gCxt7+3EMtzKf
	4eqgTSYAjrnU/mqqhGfkiGZSBE7B6XW+e1Ml870Lw6V/LvJ86Gd5APMEphWji3bfJHnAlicDjU4
	MPJoUXFYmX9rGyQDM/Mqcknr7wvfsU2E0GsZ2sbk/qDkEVRUXX/Q0DNVyOj+RX/a7CTet7gG0LQ
	SZUmdmjc4pNHHqEzYr19HOPFwOTwBonlX9ExR/nhj6wXPbbIdVyUAGIFgIVzPsNXLhh8LP1BpwS
	7ly5lsCLaamMNOyb+GnRQq/YnJ/XJYT0S3yscYwn28Kpw3I5i+Nf10NQGUgF+vjSEleVrAKMgvh
	8WFsTwi+s7k8qxMidQU+lMHcSpk6nuVzdlUc6Ca+PjuSc+oCjIwchv6FHk+tcSaseflw+8Es2lK
	7+OCNuBJaxAHq0QP7l3EmhktAyukJpzDAI3/0wb4qkZBGQlPhiW+ODniYa0I/4v3rrzNUOr6MDw
	K/F06Yw+uTC4DjCazLozp3/rPW0+1qSkGyiNmmheInLmm9pGbQ==
X-Received: by 2002:a05:6a00:330f:b0:8e1:1e0e:aee7 with SMTP id d2e1a72fcca58-8e11e0eb1fdmr3232738b3a.44.1796657814277;
        Mon, 07 Dec 2026 07:36:54 -0800 (PST)
Received: from Ubuntu.netapp.com ([136.226.244.169])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db1be0sm6213204b3a.35.2026.12.07.07.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:53 -0800 (PST)
From: Martin George <martinus.gpy@gmail.com>
X-Google-Original-From: Martin George <marting@netapp.com>
To: linux-nvme@lists.infradead.org
Cc: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Subject: [PATCH v2] nvme-fabrics: avoid reviving a nvme_host on reuse
Date: Mon,  7 Dec 2026 21:06:46 +0530
Message-ID: <20261207153646.14534-1-marting@netapp.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_073655_234394_17D256E1 
X-CRM114-Status: GOOD (  13.43  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmf_host_add() reuses a matching host from nvmf_hosts with kref_get().
But nvmf_host_destroy() drops the last reference before taking
nvmf_hosts_mutex to unlink the host, leaving a window where the host is
still on the list with a zero refcount. A concurrent nvmf_host_add() can
then kref_get() that dying host and use it after it is freed
(use-after-free).

Use kref_get_unless_zero() instead and skip such a host, as
__nvme_find_get_subsystem() already does for the identical
nvme_subsystem lookup.

Fixes: 98096d8a787f ("nvme-fabrics: get a reference when reusing a nvme_host structure")
Signed-off-by: Martin George <marting@netapp.com>
---
v2: add Fixes tag (per Sashiko-bot review feedback)

 drivers/nvme/host/fabrics.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 3d7ad86c1955..b7bde7476a4d 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -54,7 +54,14 @@ static struct nvmf_host *nvmf_host_add(const char *hostnqn, uuid_t *id)
 		bool same_hostid = uuid_equal(&host->id, id);
 
 		if (same_hostnqn && same_hostid) {
-			kref_get(&host->ref);
+			/*
+			 * Skip a host that is being freed: its last reference
+			 * was dropped and nvmf_host_destroy() is waiting for
+			 * nvmf_hosts_mutex to unlink it. Taking a new reference
+			 * would revive a doomed structure.
+			 */
+			if (!kref_get_unless_zero(&host->ref))
+				continue;
 			goto out_unlock;
 		}
 		if (same_hostnqn) {
-- 
2.53.0


