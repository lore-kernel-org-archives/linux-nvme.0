Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00B7606A327
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TMbGyqn1;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UbrT5sK1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K0PmjQ1ez+YurNSAATMqnnIOZ3EINvOtx8et//CqoSM=; b=TMbGyqn1hMVCUw
	ChA0FTkqCOwa0+jydw2OwW06VvNAunno5CwjS7ucUHJqAWHQz0zkLnGzPkHfRyMUlEo7k77SAbHvE
	Ztmibf3OyTfJ5dAPH9uOixhtvcT8Nutx4v0JIZYwbX0Wls54wju82ZeDz1oEDW7Xa0qpVZiYvm/88
	+gGlQRJDDOoKGHozs3AD7pVjCoVXn4tZFYOHSyCmEhkl7xNF7MESD9XYsDpARERYdSWddW6+9CGKW
	3sYCmJ28kDFrSo8zej/NMQXOYL7zMH0LDtDf7qypzGGUap9bSQg0vMEd37xrmJTidHwjviDDtxbiq
	Bv0LUi8GB0EjjKcc41Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr3n-0000000ECSa-2fkm;
	Wed, 16 Dec 2026 15:36:55 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr3j-0000000ECQF-3KZ7
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:36:53 +0000
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBcina4141225
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:36:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=K0PmjQ1ez+YurNSAATMqnnIOZ3EINvOtx8et/
	/CqoSM=; b=UbrT5sK107j07gERV2HVEdUhizEOzKWSXvdVQMAcbNzE1s7eqJVWe
	whk+twnjikwn/8QD0hZ6/V3k7WaLa+9bVo+SLmRzZmAwmow2SO9wvqKTW85tigUB
	8xYSHHPF9d7YxCJ+IOzqlDHMqwf8fsLl4EIzvI+YuwSSS3xxfOBe0vWmS3cI8Lv5
	0MrRflfFkgQDoH2UoQ1sL89PHfKExamVQyPVWLJGHrZ0PPU9xgMSb0t+OKuTZ3qF
	rtOYSIRvSYU8IetobHZYR3+rEruN/xCyebZV4sD8toW0rM1/j6vOr5uKaI3ZfMce
	3hRLJVxPqRJwAsCBg4iKBYGCGUMGVfezw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jkh83btr5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:36:51 -0800 (PST)
Received: from twshared39890.34.frc3.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Wed, 16 Dec 2026 15:36:50 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 3F71230C8A45F;
	Wed, 16 Dec 2026 07:36:40 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>, Ruozhu Li <david.li@jaguarmicro.com>
CC: <hch@lst.de>, <sagi@grimberg.me>, <kch@nvidia.com>
In-Reply-To: <20261216032639.45932-1-david.li@jaguarmicro.com>
References: <20261216032639.45932-1-david.li@jaguarmicro.com>
Subject: Re: [PATCH] nvmet-rdma: avoid reading the command buffer after
 reposting it
Message-ID: <179743540025.1990787.662975926488661066.b4-ty@meta.com>
Date: Wed, 16 Dec 2026 07:36:40 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=fe04WEQF c=1 sm=1 tr=0 ts=6b22b013 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=VwQbUJbxAAAA:8 a=rV-L2qqFv_tdzabNmA0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: NWgoysEFmKeHTfoNCkEWc9Xhfn0GGP3Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXxsNl8T08nuNW
 8XJwhSCDJnDIbaxkuimACkWvLuNYnrmT6sFEEZuMxluTAllZgjT1F+mp0TrgX0zpi2obNc1LYVj
 LOFCzaJ4uVE6BJb2njRhtOkOGzxIiKSMjtVBtWGoura1ilzBiLtcRW+xLQlZkqfa5DHmThvGazs
 2ftd8LCJyUZNm4toUxq793UbgrxujQxEkDtcDGeEYt9x+l2z02uNMjdLsbkYdMZJkL7hx2A3/dO
 ONNj6ggkunV0zTzsQ5Vtze25SX1TtqGwoQBJDt+kCxbOhDqEPW8EAq/tCeZ+5zsO/aUVVv6lYdh
 BXExFG42Hiu+5VR5GnNcLeZIz+JvYmJAExRacRY+8SRk1zvXKa4ZYEVXKqitYZzOOwfdhO/AMys
 GvYQoEoSGRtlXL6ioRKw1KJN/APD1zTcXJZXEtkimpQW5T3T0/M/1WYip9Gaz8pHqAh4ytLgO9L
 yLFajtIUPPnoRK6U1fw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXztv8tWwB2yNN
 KXMSraZciSwtY0IyAK4DbxEItGyw5nQYB0ei5xPzb5TssbHb9CG9IadWVA+ojO/ndOnNtSPsLsR
 K23WsWs5nlDT9qd3Vq/rDSiZVSh8yPM=
X-Proofpoint-GUID: NWgoysEFmKeHTfoNCkEWc9Xhfn0GGP3Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_073651_842995_69B5AA1F 
X-CRM114-Status: GOOD (  10.20  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 11:26:39 +0800, Ruozhu Li wrote:
> nvmet_rdma_queue_response() reposts the receive buffer before the
> RDMA RW context is destroyed. At that point the device owns the
> buffer and may overwrite it with a new command.
> 
> However, nvmet_rdma_rw_ctx_destroy() still calls nvmet_data_dir()
> to determine the DMA direction from req->cmd. If the new command
> has the opposite direction, the DMA mapping and unmapping directions
> will differ, which can trigger the following warning with
> CONFIG_DMA_API_DEBUG=y:
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet-rdma: avoid reading the command buffer after reposting it
      commit: ea6873f4f0140a629038b9a8c6bc4f9b8aa3a22d
--
Keith Busch <kbusch@kernel.org>



