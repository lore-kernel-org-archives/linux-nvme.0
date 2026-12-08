Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C04606A684
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 16:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jMPVO/T4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nXWxsRad9Q/krM4DB/4qYIK36FhI591HC01mBOlqfAE=; b=jMPVO/T4Buex5i
	odDIU+tLwn+EdFZ4xMVrxfSHVxa7yU2SKoloOvbi5/qFyQOcabUsxaRX3iyRxSvCuLwdJVIV8n7Jq
	Iu8wO/eByOPyiqjggzU2B9DhDgPk7wI5YFUrDlQq1EBbvA7IYQNbOpatLxbb/QRK/1DzT8x5TICJv
	pZN8qAw5FntqDvCD6JaVTHuANHlGAR8MA9tQfsuhXKe+kQ4+QBNYvEa6giHb6Si7wkEqqZYfrOjUY
	eTRhzSyfNw25pJ/1tpjjcn9SXgtaD9VPZuU9bnvIYqG47kjw62SJBERBCO1sKE2Nf1NPsHBi9eC0Y
	MgJL5uhQm/Jnm5W9QcAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpn-00000009YEv-3U1l;
	Tue, 08 Dec 2026 16:14:31 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpj-00000009YBF-3tuu
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 16:14:29 +0000
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EjtTm3958237
	for <linux-nvme@lists.infradead.org>; Tue, 8 Dec 2026 08:14:27 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jeehgj9sj-8
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 08:14:27 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 8 Dec 2026 16:14:23 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 392BD305D68A7;
	Tue,  8 Dec 2026 08:14:18 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Hannes Reinecke <hare@kernel.org>
CC: Sagi Grimberg <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>
In-Reply-To: <20261125142033.4889-1-hare@kernel.org>
References: <20261125142033.4889-1-hare@kernel.org>
Subject: Re: [PATCH] nvme-tcp: use correct network namespace to resolve
 addresses
Message-ID: <179674645823.1809732.13035801986139968404.b4-ty@kernel.org>
Date: Tue, 8 Dec 2026 08:14:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfXxD80+tCZF+Gt
 vMdxVHloxfNrnd4ooB85F7V00WgpCfeWY60ESv5+5mZwASwKY799uownErHcUgqluRmT/UmyyOP
 E9ddIwNTLjUlfp0e0x2zMr5RFw7u1dk=
X-Authority-Analysis: v=2.4 cv=Vapir1p9 c=1 sm=1 tr=0 ts=6b182ce3 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=28RHL1LESWVqvFiACpAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: v8e2jQPf8DPo4F2ApJZiUeLahWU_WQB9
X-Proofpoint-ORIG-GUID: v8e2jQPf8DPo4F2ApJZiUeLahWU_WQB9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX3MjU50EUQ52O
 +AJhmPTRSlO5CJcwNo25ZPPw5oY7eXhBhYmmx6ai/mhHRLp2b97VUvtEqBWk5PPSIgu3wULn4Kr
 7YNSf5nKVmLifX1a/YKL/EYCcRpclrmLWCSTcPr35akYa3DZBrNCf6Czhjmx4IM4aLnCtxTHk6+
 aNqOFDZwJPEIFP9Bu9HgJ5WTALdtHcc6B8wVGSC/fhRDSJGwZyM4Xpdor80nbMEwGIc3IdOj0hc
 UL0z4TeNBi7KYmMP9iS4ZcQ1Tz4YP5HENNEWE0SG1mg79KOo9xsojfeqJO/jxvCvr7JtnI+Wikn
 kVNzmBFwYdL+1g5TSAVds3cO9JqsnJr2WMRKP/eeodwJL3eg/S83elhDt9qe1UA/y4jQPGSzO9/
 pXy3Wyb6ANpSejdhT5y6RL1LKCDprsL0DHQ+/6NNZ5Rfwl0hmIvFe9Y/8N/doL4REQgUU/AYcI2
 6lrdvXddH892jqvp/Gg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_081427_996296_86D6A608 
X-CRM114-Status: UNSURE (   7.80  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.4 (-)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 15:20:33 +0100, Hannes Reinecke wrote:
> Resolving network addresses should use the current network namespace;
> the passed-in addresses might not exist in the default network namespace.
> 
> Fixes: 87a1ac965502 ("nvme-tcp: store and use the caller's network namespace")
> 
> 

Thanks, applied to nvme-7.5.

[1/1] nvme-tcp: use correct network namespace to resolve addresses
      commit: 9296093c1695395cb46c744302da4e3330330021
--
Keith Busch <kbusch@kernel.org>



