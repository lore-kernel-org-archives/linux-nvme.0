Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04351606A33C
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 16:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l5+m9rtP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3oTRBwjBoCptQAIOlYykOeiGyhDClDFAbptqTvVgUzs=; b=l5+m9rtPuAaXAx
	fYoqN9Hv3g58vSJbN4dyKUjcbl+gskGrGiQp35aczM+ZymIVZu6HL2od/D7NxKw79+FpJ9943tyHi
	reDW0KJ/NipI5fGq2alfWajc0d8/0f3lhCq4yGhotWfIetUrY1oGWapWLYkMZLsptG/ppMUcpCokU
	hmyeKr7OJZEp/+Tw+mj/WQtfl3BTxbuuqAldBHB1to9e0ABj2vk9cAo7D+fE6Ucz/xZovgi85tkpD
	BF2XxD0SUZX5SCNN77HVjrYJkSPeCMl3OGCDeXNLF9kewAhuODiesWN4yMluEDi4fo0nVD8gIi9Ln
	YTNzVmYUciW99Eac9+2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpn-00000009YEC-2aaJ;
	Tue, 08 Dec 2026 16:14:31 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpi-00000009YAc-2zfv
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 16:14:27 +0000
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EjoGD3039955
	for <linux-nvme@lists.infradead.org>; Tue, 8 Dec 2026 08:14:25 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jch0fjn3t-8
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 08:14:25 -0800 (PST)
Received: from twshared31921.34.frc3.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 8 Dec 2026 16:14:23 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id A017C305D68A9;
	Tue,  8 Dec 2026 08:14:18 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <linux-nvme@lists.infradead.org>, Martin George <martinus.gpy@gmail.com>
CC: <hch@lst.de>, <sagi@grimberg.me>
In-Reply-To: <20261207153646.14534-1-marting@netapp.com>
References: <20261207153646.14534-1-marting@netapp.com>
Subject: Re: [PATCH v2] nvme-fabrics: avoid reviving a nvme_host on reuse
Message-ID: <179674645865.1809732.5085856421270225405.b4-ty@kernel.org>
Date: Tue, 8 Dec 2026 08:14:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=MtjHeGae c=1 sm=1 tr=0 ts=6b182ce1 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=99mwXhLg-_BoaUX3MmsA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX4zfdDA6VIpIO
 f+kRnitEKUNksNv00Ln9lxJYwa/3JLOrhhTR7Tgn+IYKYz70Ps5JPxdLhg6UR8rdrOLDd8ePl0X
 DUDp6sYomzGD26TP7pb9+g/2eRTTUXmI+jp2BEYhXWqm4t/R5Y5NEwtYrQHBWa3VxEgnJR0zisT
 f2lBQepHinCH40eV5TM7p0XSO8AXEhlzeJFFon44/N5Ccr3y1O/vhzR9SCH9cV2ilch7W7cWNoJ
 GSGSuiC5UKQDVzORsKEMurREV4ZUcltyr8mu43t6ML/2nduk+NIsWQMYYJn31BBsF/wKDC+eWCx
 ZFqTthUE9Bz1HRqo8rdP6+AeLmJ/K9qxGTMqWclUunJtUXYt2BA1Lr9r004BGga5cjEIO6X/Ies
 bXmMObIDWOMcIVjVLIr0ysY9lpHbuPlBNyry3Z3sTzPnEamC3rp8wW9hm0X+aaGEg7TGFQw036P
 0vERY0UriDUapq5PqTg==
X-Proofpoint-GUID: DpC8QioES2Qn1eABJx5Ht2dyXjTiJ0DB
X-Proofpoint-ORIG-GUID: DpC8QioES2Qn1eABJx5Ht2dyXjTiJ0DB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX0yHgr4wCZtfg
 AUpt4cV/911vpj0ZocMiQ4J/5Y8DPbFPdAHCY9aB+Gd/+W87jxUwLLWxGrVbzaRJRu2jMGiiQ2j
 ovN/Varv8Bz9XHikb+9xF697dyE7dfk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_081426_835966_DFAF6E8F 
X-CRM114-Status: UNSURE (   9.27  )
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

On Mon, 7 Dec 2026 21:06:46 +0530, Martin George wrote:
> nvmf_host_add() reuses a matching host from nvmf_hosts with kref_get().
> But nvmf_host_destroy() drops the last reference before taking
> nvmf_hosts_mutex to unlink the host, leaving a window where the host is
> still on the list with a zero refcount. A concurrent nvmf_host_add() can
> then kref_get() that dying host and use it after it is freed
> (use-after-free).
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-fabrics: avoid reviving a nvme_host on reuse
      commit: 57baa98b989dd057719df462729b481e63586c2e
--
Keith Busch <kbusch@kernel.org>



