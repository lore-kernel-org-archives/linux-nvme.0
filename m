Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8B5606A323
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2eDmfsAQ;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=BHMdUYnL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z3vjXybdcmxSqucep3uMjI0/9bnhHAYenxDqWNtk4+c=; b=2eDmfsAQv1Q7s+
	B32tnBEukMennt5Kaiwu9B99hBmjTzG9wN/3x8hE1b0hYcDqcQ+N0dGP9VPlR/Ic9jZW05Aba8UZn
	w8xkg++o3LktqKz5z6oQp0gZTFzImu6k3eKsjbHa0dvKpkKYiAzNZTjfHrASM9KbQ9OnQMUxLTlDv
	c2lu1VkXUn52LvqdSfsBse+JPxFjeHBKl8gB6P1SBwr2/yml4IXc/MkfsD4rLRM5UfbfrLz3cEOw6
	uMEQKqj+IDR426RLZkLL/c2PnPA+BONb55g1vzIF7k6FZ2VYf/+knhTU79G5y+eLOKVi0h0YSXOY9
	U7p1NwCcLv0dYZCjF2Pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeE4y-0000000HJg3-3hj2;
	Thu, 17 Dec 2026 16:11:40 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeE4w-0000000HJfY-2XTx
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:11:39 +0000
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG26lW447147
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:11:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=z3vjXybdcmxSqucep3uMjI0/9bnhHAYenxDqW
	Ntk4+c=; b=BHMdUYnLQQ7YIp8jOoWXhHsMZ5f5gH87og0YqRwJKHzCWp00PLT+Y
	uHHVc75vkqJ/0MST0XdtqhceBr5PzxSGtgEwbQUTVI7ch8LIKjOFZu97id5u05N7
	ZKXIDPQe5kRzYPeMMKgpnUGa5Zau5B6bYd6iNXOEYXH+fQWOudKw2VkwXRUvL8k6
	fDvnIzw4zvyVql1FmB+iLycrBIkz9AxWKVkJq5Z/Dtte5lsgyrzEl+HGQK5NBiZU
	LO1DwtnVEP1/P6SacVfQOyfKRNovsnqWbIA0k46tpE7yaeLWJtfjgf2LvcEVlpc7
	mlBLfn6k77aQnWuNdeqe+O8/Yf8M8fyOQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jmad02r9b-16
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:11:37 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c08b:7f::c847) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:11:35 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id A0BC030D6EDD5;
	Thu, 17 Dec 2026 07:50:44 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>, Peng Yu <yupeng0921@gmail.com>
CC: Keith Busch <kbusch@kernel.org>, Tejun Heo <tj@kernel.org>,
        Johannes
 Weiner <hannes@cmpxchg.org>,
        =?utf-8?q?Michal_Koutn=C3=BD?=
	<mkoutny@suse.com>,
        Josef Bacik <josef@toxicpanda.com>, Jens Axboe
	<axboe@kernel.dk>,
        Maurizio Lombardi <mlombard@arkamax.eu>, <cgroups@vger.kernel.org>,
        <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261106163123.208454-1-yupeng0921@gmail.com>
References: <20261106163123.208454-1-yupeng0921@gmail.com>
Subject: Re: [PATCH v13] nvmet: add cgroup_id to charge namespace I/O to a
 cgroup
Message-ID: <179752264465.3006236.3607624236533626334.b4-ty@meta.com>
Date: Thu, 17 Dec 2026 07:50:44 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NCBTYWx0ZWRfX1gwT/I0NER65
 RuUfCIlto4gnjrj2Q//bkQiY98XACSkBUHNRG9zJoQeW2EY/ocw9pyVHNbTGmtC3vg7ckzB0esi
 8u9ifI1KJxIbk+mL/fVft1SeFfc2Q3SD6BansPfrZYUEoVln7u9S/rmGDjP/dxwHqulZPZgIt4v
 zwmHfl/0pH0jwUQVTetj504wZcdy8vAGZMg5RnuQW66yAo9Aexhjj+PcpGMxL0WAQ0ADP+ePCRj
 irdwLf1ZW0KQ264800DrsXbOEkwvI1pSwRfRDJnxQjxcqAd1q/g76BSfqxJg7BUKOZ82XdmZHZa
 5qlCZ3tahazs84Xm9teMUPqcA5iZVTcDDJowNN/PkPsf1XIIzeb9s2Tl9Sn/xbwv5lKezOEMOC2
 pQQley/kKnNap3CrD2JWtYYtzhfDUCGrqgh2ke6RSYMxuOZ2rMThtG6wJgkaqhR3mYCT4htJZob
 xan60X1rJLay1u1Xtag==
X-Proofpoint-ORIG-GUID: bFAWsnWachsb5ByxwwTMfOTOvy9Li0tG
X-Authority-Analysis: v=2.4 cv=dt5OmFg4 c=1 sm=1 tr=0 ts=6b2409b9 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=h5MWitmk_YAUgLXgYMgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: bFAWsnWachsb5ByxwwTMfOTOvy9Li0tG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NCBTYWx0ZWRfX/Z2dBR1fDI9H
 J/9btwTrJJOeeR+iYcO+hkssb0/0nBq1LonVHg7uPum/GoLkzamgtzF6UcvylN3E2BX4q3c6ZHH
 uRUH0t0WtyUVXZOMms6VQaCCVK+AJck=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_081138_801239_A9411EC6 
X-CRM114-Status: GOOD (  10.46  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 6 Nov 2026 08:31:23 -0800, Peng Yu wrote:
> The nvmet issues namespace IOs from kernel threads. So the io.max and
> other cgroup controllers can't apply limits to the namespaces.
> Consider this scenario: LVM creates multiple logical volumes on the
> same physical disk, and the logical volumes are assigned to different
> nvmet subsystems/namespaces. We want to stop a remote noisy user from
> using all the disk iops via nvmet. So add a per namespace cgroup_id to
> associate the namespace with a cgroup. Each namespace can then be
> throttled separately.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: add cgroup_id to charge namespace I/O to a cgroup
      commit: fafcd5f7f61617a75e5f91d5a52667be7bc2e222
--
Keith Busch <kbusch@kernel.org>



