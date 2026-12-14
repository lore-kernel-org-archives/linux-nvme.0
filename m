Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13607606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 16:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W27ba3t1;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=fTpxBx5i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ttfDwUC5CQfBoMz00bGZgHqz/n3kDIqOPFeQj7xpSzk=; b=W27ba3t1nhOn4N
	ReeYsMgI349UZxk4NNeNspYyvf8wEDcVBvSkk9RsjapI6JnpPbISv9QLqsSXxLv7wtWohRouL74mn
	R1/8Ig+bUKS4k8h1114zs6LEwrOMt9mVmg2NRfsqWl/lZ6Wz6JQkV/q+u74F7+Bh+72zNzH/MxNbc
	4/mIz1SVT2bVk8tCOafIgTEOKGxHxKUTNUEsVmOXmj2ZLOxny7dXMhccHYSEDzKwXzKNmh1p7JhoQ
	uCcCFbnLehkOaJQW5/RHSIoETm6WR0GcaByVf+UEOir+otvrnpQgbWZ4Bq5pIh0/IlG5cCh/q78zq
	fFMcLB+JHxTcoWAuAvLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9I2-00000008H8q-3H14;
	Mon, 14 Dec 2026 16:52:42 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Hz-00000008H8H-3QB1
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 16:52:41 +0000
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAq8n4105775
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:52:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=ttfDwUC5CQfBoMz00bGZgHqz/n3kDIqOPFeQj
	7xpSzk=; b=fTpxBx5ifm1hwXZaX19z74EaQVNAJxN5V/pToNK2rPIv/OkPU6rPT
	ZPC9nzsr7o2QVyGQ5ABb8sp4n/N+L+WKiup6HCRRcVJ0nsv3Gcvp5nc+Hxb9PaRS
	Y4c/CrW43Pkojh5iltAXzUb9V7OdhehBsXSnYBlEzgfNhe1n8gGnuFhBjwh/HBdy
	iES6EaLEWL6rNNiSobPOFh0VBC0nGQZJLsQUv1IV2j3GtmQdlax4/pMW3UuQAKUb
	3B4C3F2+4HQ5SLzlgW57BS8y7fNA20FCzcVTWyeqGMnlxtUxjIy5rYnrrw+g292H
	AmpBCWfyKGxYNxjhVvS1KCrrFW0ZknE4w==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4yasyy1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:52:38 -0800 (PST)
Received: from twshared39890.34.frc3.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:52:37 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 06D0130AA4AB1;
	Mon, 14 Dec 2026 08:33:49 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Hannes Reinecke <hare@suse.de>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Andrew
 Stellman <bugs@stellman-greene.com>
CC: Keith Busch <kbusch@kernel.org>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261212032432.8938-1-bugs@stellman-greene.com>
References: <20261212032432.8938-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] nvmet: require authentication before property get
Message-ID: <179726602902.2108814.9873354918319387292.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:49 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfXzLKJnQ1TapCp
 lHGwbVMNyRZFCFpEt7seDcYgzRQomTOAz18iNzmqtn2P6NbjhneQ4weJLG4qowPS3bhQm7J/AwO
 at6wKJt0+H3iekZfb/RLnYAK19Ck+Hc=
X-Proofpoint-ORIG-GUID: bWJUTwR1t2vux_WGa72oBBvs6LUBLT0u
X-Authority-Analysis: v=2.4 cv=AIX9oxsx c=1 sm=1 tr=0 ts=6b201ed6 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=XoRy1S1M-DD-4sRHNmgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: bWJUTwR1t2vux_WGa72oBBvs6LUBLT0u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX1/pHzLAOCLij
 Vgs8nNgPBJ9D4ctUK07a0ia/G+xtkeJqiJ69YsfSszWC1M4SDrAzcth0/HJDmaRcDjKBRTjEfyG
 Kmb6yIN7DND1mGAxuJLrHu27tPFKZcCdLwWdZSVVRr7rbHCn0oYQlHWC9/Atg9ay78at91gSHT9
 ZW7/xX2so4qQp7xC/+GoJMSg761p9NnSWM/lplWAWljF8dQNlKlYtg5vQIw+FUI3dtlWKVcSpLg
 Z6LQTLpcHxiv51XuA8FHNlb7phtC65xEMQexK/K+7TZoWvsxwjf1GGE3T9WdvDL1ZKgGh/DHBfZ
 N4XGjtBSdn2WCFrkt5MldzdnDZzaZvDxm3UE68u9ORI1U0unZz5o0lLcgQmfPIINn2npDdlqptE
 iahvMarzDLatkd7h6lqHkScqlFXJs551sVy+25vQfjM8LkWY2pSFBjoAZ9cIAfRjIdIL2yDqjWL
 ZPT85ay8o9Po3B/R7Cg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_085239_997049_A9398767 
X-CRM114-Status: GOOD (  10.50  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 22:24:32 -0500, Andrew Stellman wrote:
> nvmet_execute_prop_set() checks whether the admin queue has
> authenticated, but nvmet_execute_prop_get() doesn't. In testing, a host
> was able to read CAP on a controller that required authentication
> without authenticating first. Add the same authentication check to
> nvmet_execute_prop_get().
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: require authentication before property get
      commit: 2164126fc569a1e2439e136abd73d329fd35002b
--
Keith Busch <kbusch@kernel.org>



