Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC164606A681
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 21:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TmpqUSTr;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UD0PPyPx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zfkN3r66tRSCjmHjisSAMcIBhR6G2T4D0mp8RACB2g0=; b=TmpqUSTrReIgG+iHICkUzcyW3Z
	EYRjDt2ce5W1p+w14g6wviOP5m08iuhY5ooWgognRg2tKl0u1UhHBUhwoQSpm7HG9Pj1POh8QrziB
	D6fZPLMj42QrIovT2TC/kmiiNzkNEF1pXPQ8WtL9gN7vmwAICAO8PU0233orXAqXC8hW9geZ7kQvW
	zbuEiFbiZvTiYs64TzUpi7qtwf76LrzMWKc+yXEXYFaHAAGWKEx5nM9p+pOCMVcAHqVT1CTgBKfbn
	smy1hRlt8uhzdKeSiUx8ROWXM4rSL/1mqmRvslaoD6HmASwjypoGUdSgdmXeF9jCSkYLR9YyyydNd
	9L346DWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagdl-00000007XOx-1pT6;
	Mon, 07 Dec 2026 21:52:57 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagdj-00000007XNh-0Wfk
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 21:52:56 +0000
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JW6DC1296184
	for <linux-nvme@lists.infradead.org>; Mon, 7 Dec 2026 13:52:52 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=zfkN3r66tRSCjmHjisSAMcIBhR6G2T4D0mp8R
	ACB2g0=; b=UD0PPyPxlQriS2LGb+aIQ3xCjcH58HoeRR1PqsP7UeXR1c+iWXaNw
	jGVu3RQiov2utD3U24CmZvNq/uu9ePPxAcyfA2MNfNQFf4mLo8zpIl08rz/NLE7q
	KUi8QvV7sE/gvmrsecFVIrCfSVWk53oa69pazJP5aCywKnXj4tzRBrEsHhLhfIHR
	M/Be7CWsLIUZEMixgNjTHrkGFncSYUDqi8L6rNjfcqlEPEbVhT9HzNccYM/SXypL
	21vks3O/WU+F42/hIaa0bBhHXSKiTz6l44Uzwen42McisC96rR6v5BqC1rF2rWQP
	FkpQHOdNuERtVuXdxx4bW7Qa4owTpngpA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jdt2uw49h-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 07 Dec 2026 13:52:52 -0800 (PST)
Received: from twshared24824.01.snb2.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 21:52:51 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id E155F304BC5A6; Mon,  7 Dec 2026 13:52:33 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>
CC: <linux-kernel@vger.kernel.org>, <hch@lst.de>, <tglx@kernel.org>,
        <changfengnan@bytedance.com>, Keith Busch <kbusch@kernel.org>
Subject: [PATCH 1/4] lib/irq_poll: make IRQ_POLL a hidden symbol
Date: Mon, 7 Dec 2026 13:52:17 -0800
Message-ID: <20261207215220.2842115-2-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261207215220.2842115-1-kbusch@meta.com>
References: <20261207215220.2842115-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Authority-Analysis: v=2.4 cv=LoUHWXdc c=1 sm=1 tr=0 ts=6b172ab4 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=tpM8CJlwf7uhpglF1g9U:22 a=VwQbUJbxAAAA:8 a=4Gc1gmo1gq-8KL38ib0A:9
 a=0lgtpPvCYYIA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX5aiHHK/emW9h
 6dJ5r+FMqr2YoeDYKGWzU80SjJbaA4Uh1sBpHiY0f78G06NmNirjsYQJvIkcwQXjPtzPWNz1/eO
 0+aXD/Fynx7Tabb1Q3YRbwKs+6vmMyY5ceidIrtqsYz3F4Ui3GSXnkik+zOWwdXarn+I+uWlAsm
 cd7/pTub5NUwIq0qASwQQ7AkvwTylqOBf/dsszmU4+1BN/Y8Qt99A3JW0GO4mg1BumkLh/CsOqB
 8Z+DZl6VWQvfFZssHYpvpx10yEeOdEd6kNzv0o6749XuGwhx7sI9eUAhWqHO3stK43xOk9rjuoi
 9otAqY3k8qNBLSGthW7A7LWCeSbf/aHI3KRs4PD5mC7WWjFxH18xwVPPbpJ9WmKaDsma+6V4wC/
 8J+rTKCmiVwPB82J053HmQSnFOgS/i7mvdujCl0wqLyF50WeJ5fpRrG83IvpXpNMUWuMPN6ELsM
 PPI5XR6/vtKWJDdnpIw==
X-Proofpoint-ORIG-GUID: ms2AUkcW33UeawqA5fJo9x1hI2PZm9vX
X-Proofpoint-GUID: ms2AUkcW33UeawqA5fJo9x1hI2PZm9vX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfXwDWhZNritiMf
 oQVStUfv+MAmblarxgnIxZ2TW5mfebEp85b7N2oorBKeDRW5TGXtkXZ1rmXkFrtHSRMSrbdjaN8
 seIu+tqXyuqA7QkudsWUxs7dvN4gqJY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_135255_279848_1066F3EF 
X-CRM114-Status: UNSURE (   7.96  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keith Busch <kbusch@kernel.org>

IRQ_POLL is a helper library that every user selects, so its prompt only
offers a choice that does nothing on its own. Remove the prompt.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 lib/Kconfig | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/Kconfig b/lib/Kconfig
index 1e42f5167c68b..bb5c1494aa5f3 100644
--- a/lib/Kconfig
+++ b/lib/Kconfig
@@ -446,9 +446,7 @@ config CLZ_TAB
 	bool
=20
 config IRQ_POLL
-	bool "IRQ polling library"
-	help
-	  Helper library to poll interrupt mitigation using polling.
+	bool
=20
 config MPILIB
 	tristate
--=20
2.52.1



