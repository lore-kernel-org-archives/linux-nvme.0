Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1385C606A69E
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 15:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V/z8fBwl;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ldlZRAaH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xTwdvlvwZR3pgROEFBV8hBzcAYDgk6sGWik0oenmvL0=; b=V/z8fBwlHvsKXE
	5PoD0fqxI9LGGSueLaNhqaYDSxl98XmPMxLz5iXiGwTPpP/aK6jdmX6GEf+COyrwFYMYVyhObGQDj
	B8h1eOFIFbYmBuevaJ/6zGDKUGiWRZHtpxfIYFaPsrpde9V1xArKQslMXD+0U0IIj8daQa3Pmzqht
	TNlpttNWOf4KLRoQbReaUj8lVy6GmQrqeMRbxlqdhNX+iitaln74nneyJWlq9d6o1nfLRzysWiN2D
	eYtmmQ7R3DQmldm9zc0goV8i8tm5BknHRHeLCYPJ33hBNzMCumMIX1Rs56QCpa6CSrplojFJxkIJY
	YIrVDvlLtk3wqUKKu3tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgVb-0000000FqfB-1Hsy;
	Thu, 10 Dec 2026 15:56:39 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgVY-0000000FqeV-3U1Y
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 15:56:38 +0000
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA47MMs3756453
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:56:35 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=xTwdvlvwZR3pgROEFBV8hBzcAYDgk6sGWik0o
	enmvL0=; b=ldlZRAaHFtBcvadg1ix2cE3JfH8mIOWZ7j2mXupzX85l41U4PAm7L
	rjzrw4ZsC172JpZa/KHPqxBwLQINEzmGFJqsaJ7xUHDHUVzskn2W6flzyN/T+fHf
	qkRbWec0/IB8h+axT+5mJmW40hi+1XNZqyzVMXf3m0NnLYe76tY/p30mZx3fqs8E
	dJQbeykd/Wz9CuZ4DiX0lIh2QBpC0gRMIjCuq3ivWY0Su1KrZkK1TiMJ/mUJSEQV
	9e8R23XbzFkv7CSwCNPC8HRTsdgg2fYn3YqoDcPH2wNkvTBfO1/w1wnHomZLxjPE
	rzN83txU1bJDuMc01v5Ki15PF5GcUEU6w==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jf5nbt3ud-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:56:35 -0800 (PST)
Received: from twshared18108.01.snb2.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:56:18 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 80CAE3078B5D7;
	Thu, 10 Dec 2026 07:40:05 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>, Bin Luo <luob87709@gmail.com>
CC: Keith Busch <kbusch@kernel.org>, Hannes Reinecke <hare@suse.de>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261210073533.497-1-luob87709@gmail.com>
References: <20261210073533.497-1-luob87709@gmail.com>
Subject: Re: [PATCH] nvmet: serialize ctrl->sqs access to fix UAF in
 debugfs
Message-ID: <179691720552.2442132.15156854513129409194.b4-ty@meta.com>
Date: Thu, 10 Dec 2026 07:40:05 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX1FVtfDTNUUYE
 CSiDj+22apTzQVW64TH/09xOqDyapFgInEj6X3ClxlJotOS5cCiOM7QaN/nYof7tJyEV4C+YQMh
 pxGU6MJzZUiyrCjLLRHmlfYmV+6JGFg=
X-Proofpoint-GUID: -97emHEEc9SyVi85jG9R8GivHj4obBW8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX3bNTqi1c/C6x
 hwIAcTOFaxMq+JJXReknNcaf/85Mxkeri/iJDyiZqpc0Uv+1u0R7lInQkBNESE2cQ9bgXl5fy6N
 Wgv/cqpqYdXn0dmenHa4QkIj7UAJOAoKNCrPkl0K1kcc6fCOiHwfw8xEVgqFF86WBN9ipxp2Qxl
 7k4wOt4+BblZZ3jFmvqBgMO/7Fm7XtTzC6hD1Bc05Y6KFC+Dae/3LkoUl4bxmduEU3vJ2yCxYJ6
 uGU3ezXzqtBq71+FSKKMM34Y2VceYgw/iECo8F3ksDAiR0VNQnFojfzerRnAYq30gLmqcwdMsRR
 /BRExU7rpEQIasWLqp+PSrps62pPb6w87GgifzfP0Ln0Vnqg2xtZPpRaWwrDO7dmHXxzMAsAci5
 24XHQY11Gjnf5L6r5ocVKJR7m2B/ZfnrQBQVaOsPMhLeDcX72ZsLY8yRaWr1+jR71iWs7ApxZHp
 hm/xxRmb1DTkdytuNVw==
X-Authority-Analysis: v=2.4 cv=LoEHWXdc c=1 sm=1 tr=0 ts=6b1acbb3 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=VwQbUJbxAAAA:8 a=x7s2OjImhwJd4jsGjIQA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: -97emHEEc9SyVi85jG9R8GivHj4obBW8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_075636_990688_F7DCE4DE 
X-CRM114-Status: UNSURE (   7.57  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 15:35:33 +0800, Bin Luo wrote:
> Reading a controller's debugfs host_traddr or tls_key file accesses
> ctrl->sqs[0] without any locking or queue lifetime protection:
> 
>   nvmet_ctrl_host_traddr_show()
>     nvmet_ctrl_host_traddr()           /* checks !ctrl->sqs[0] unlocked */
>       nvmet_tcp_host_port_addr()       /* re-reads ctrl->sqs[0] */
>         snprintf(..., &queue->sockaddr_peer)
> 
> [...]

Thanks, applied to nvme-7.5-staging.

[1/1] nvmet: serialize ctrl->sqs access to fix UAF in debugfs
      commit: c2bc2cade9c538f955ccf72c530f3bb9cb0d0abe
--
Keith Busch <kbusch@kernel.org>



