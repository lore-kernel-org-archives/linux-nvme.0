Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75E9606A320
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0tBxUNoR;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=cAYo/D4q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xGaoFtCHrWbJnYlPQuWp6Nbbmri1TeJamg4cQA4Ozg4=; b=0tBxUNoRzmi/9M
	qcixmJDxLH4MDICqfUl9aUFVF/Vp/7baXxhZixr3eFcZcur0sjJJSG6d9Z0oRtcfKxn7DAMi7ZZ24
	FrfikUuaiHRp4Jk3bGVPfaU3RgS7dBD+1QC5hFQlQJCeDFFO5GnGFmZV0vl7ivPjRMpCxC6KgtTdN
	oRuonVCcRoXGaZlGNioYc8OUCEUXU5ZwvCoC53XfFnzlCNibj8KXOhDx9Ji7kYpW0DCuYDvDDsocC
	QHkg/1CWcJUvZUO36X+myz7GMeFJ5+joitKCeqR/wlJxQuY42auK4C7Jb6isOKWNp8IcnWpN9GVYw
	n+yDwe9jERxaeQt/sxyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqV2-0000000E7sf-2nbw;
	Wed, 16 Dec 2026 15:01:00 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqUz-0000000E7rA-3lS9
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:00:59 +0000
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBdAdS1304717
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:00:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=xGaoFtCHrWbJnYlPQuWp6Nbbmri1TeJamg4cQ
	A4Ozg4=; b=cAYo/D4qP63IDByJxTSl1Eclj3cqtBaKaXlV+SpawKyln2S02R2WX
	0Oc7XpZEHVG/sNRMDapjYJXuBln0+w4ONY9HIVVGdbWejuufF/nRhZ3jl2n8s1Cb
	iGSBEXG0Jx7o7+a6mPr978YfbFm9D7Egw3vaA7AERD5IV5Cmy36CHtYdwjaD2BRS
	JYi3EoQYpWq9cQDbfb3s1SvvVGi98iqb4+QLT+t+CEYqvBN/6uTimZG7JuSNG7xA
	0PK481EclE/+FUctd6YYahaZ83UkRx3ZiNaax4NyA/qy4FB6nYhtLv5kEJ3rjnZ8
	33LejngDSrkdgmT6n1TMYxwWEoGqoHl8g==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jk3db9ufj-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:00:51 -0800 (PST)
Received: from twshared47110.34.frc3.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Wed, 16 Dec 2026 15:00:44 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 3A50730C84F0D;
	Wed, 16 Dec 2026 07:00:32 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
        Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
        <linux-nvme@lists.infradead.org>, Chris Mason <mason@kernel.org>
CC: David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
        Hannes
 Reinecke <hare@kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261214113736.31744-1-mason@kernel.org>
References: <20261214113736.31744-1-mason@kernel.org>
Subject: Re: [PATCH v2 0/3] nvme-tcp: fix data corruption after a failed
 send
Message-ID: <179743323222.1641425.16970102512866919120.b4-ty@meta.com>
Date: Wed, 16 Dec 2026 07:00:32 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-ORIG-GUID: 25hy0W2CnyRf4UoGPVSiaTI6u2EJPPU4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX9z098QS1WCc9
 +6BZWeqZOnlINPmc/vDN+k1pDMdB020dulLahU1y5l3nrNYJojPtBMUy6gzZbgolTcKnEG4rwHr
 bgVS0T/T36nCQ/CxN9MJmmF0TncQFIM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX1DGStEnLe7OS
 eOLMCUctRX7Vw7KcTOMxy540jeGLjw+jXzgaXTpm456ubdQ/RlGm8PvMenu+X/aPx8rEjvtSbTn
 8ZJZNgINzk/zpK/7HN/MvMDuOIdQgAEtWYRNmCVxPaEkMO1puYMVQi+MwAQ/kptE3tMWEZwf96u
 0MwN5lNIqdY6ccmvUJgUivWjPZbqfjZsL9r37j+sLrx8zIiuErfkGH8IIz44x24uq/tCQbEM0GW
 4LjuUuAtw8fh5VFRKQvs2qh/Fgb+odPWHY+UU1kZIwpQTV2JR7qSyII8p22/Yk/rd7l4fVAmuVd
 mBHl2dAtb/Sf4DiL41IY/McD1wOthk3oPMQDBfmIb+3+k/f+YRfpFbHmmvOfv2h/5mKVTNo7iMM
 uBhT8RjX1/VFVaFacS02c7Hlc/lcZg==
X-Proofpoint-GUID: 25hy0W2CnyRf4UoGPVSiaTI6u2EJPPU4
X-Authority-Analysis: v=2.4 cv=HfmB3SE8 c=1 sm=1 tr=0 ts=6b22a7a3 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=VwQbUJbxAAAA:8 a=5vfRE1vtkb8izFatAhQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_070058_428510_70A6F16B 
X-CRM114-Status: GOOD (  13.93  )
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

On Mon, 14 Dec 2026 09:31:05 -0500, Chris Mason wrote:
> This is v2 of the AI generated fixes for data corruption in nvme-tcp.  If
> a send fails in the middle of a PDU, we move on to the next request, and
> the controller takes it for the rest of that PDU.
> 
> Patch 1 is for a regression in v7.4-rc6.  Since commit 7cdb6670b716
> ("net: skbuff: limit folio refcount when splicing pages into skbs"), an
> unprivileged user can make the send fail.  Patch 1 alone is enough to
> stop that.  I've also sent a TCP fix for the same regression [1], and we
> can drop patch 1 if netdev takes it.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/3] nvme-tcp: copy data if splicing it fails
      commit: 53687f7582eb2a791989ed76e0599caf157ac4b2
[2/3] nvme-tcp: don't splice the header of a PDU with data
      commit: 37046699bbce6b1b1661bd4da8856899b6797f22
[3/3] nvme-tcp: stop sending after a truncated PDU
      commit: e7996e849940f649fa6a2f0d5bfd72749c24f536
--
Keith Busch <kbusch@kernel.org>



