Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4204A606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 15:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ebsntf4c;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=l4WKTqB1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YMzUIDiWpJaZmSIjWUtvBIBahiMczyMnvYKtY4rtKGI=; b=Ebsntf4ccdtb0C
	FBAaq1fdpfNXzqMV6KUX/Fd3pBUp22eAJwVx8elk4WH/+oM/BGHBXV3Lwwz0al18mD1rNkraFPg56
	gTLo6B30TqLIr2R/cDi0kX/+6Aleo5OkK5qC1ThXRRc0yrLDWamctwnor7TaxGVh7fI7u+o9sxzy0
	EvUKX/tKBw0YSjTvv74oaJtxUn/fcUIdBWfLVRcXsQkDrRSehXQIduL7qd5oCy3CUauZxS0Dubhmu
	06emdes6gAqsYrcwaapqQ8owb3xRvm/rUJwBiyQbwDeZ4Yd/d/h/SwV168e3+JECHjyAMxqUxqEdo
	sRi6jlbUKChfQ2Fi8STw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDkz-0000000HFSu-1MWF;
	Thu, 17 Dec 2026 15:51:01 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDkm-0000000HFRO-0UO5
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 15:50:57 +0000
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHF9MN13341538
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 07:50:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=YMzUIDiWpJaZmSIjWUtvBIBahiMczyMnvYKtY
	4rtKGI=; b=l4WKTqB15h55QqPV7Dd9oHCE6EwaWh3lMC6CIS5+tRa7c+pJge9Y4
	RhxTOPEpR8snZ4tHQ4Qapk6Ve8jMgfMf/QfOVfIjx4Y2LREkDE8r7DzlQiNaT4CP
	7MXJ8roxZL+6+717aRRV7laSHXH7pCUebrrbV4u6xA9j5US+22mRKwkJn9B10ne8
	ENEwHFhFzUt9m98za7I97cqP40TG9gTyH46rdWlCcyRXTKcn1i6d7WhCVE9qWtR0
	8aSTFZcT9HOuB0lOeKu6+p3NnDrXuN1MUc1OEFgPJvEwQ90V1AqP2luw81Lv+lbm
	/Ydmbv6Ub+HSgg2VujyOZykofG+v6Wbhg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jkh83kwux-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 07:50:47 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c08b:7f::3696) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 15:50:46 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 85A8330D6EDD3;
	Thu, 17 Dec 2026 07:50:44 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <kbusch@kernel.org>, <hch@lst.de>, <shao.mingyin@zte.com.cn>
CC: <axboe@kernel.dk>, <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
In-Reply-To: <20261122224829803Cnc907ditjVjp2YzW1gmE@zte.com.cn>
References: <20261122224829803Cnc907ditjVjp2YzW1gmE@zte.com.cn>
Subject: Re: [PATCH v2 0/2] nvme: ZNS append limit and FDP feature decoding
Message-ID: <179752264453.3006236.161924078110868245.b4-ty@meta.com>
Date: Thu, 17 Dec 2026 07:50:44 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=fe04WEQF c=1 sm=1 tr=0 ts=6b2404d7 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=1RTuLK3dAAAA:8 a=VwQbUJbxAAAA:8 a=1ac-sG6AmqdW19GXgkcA:9 a=QEXdDO2ut3YA:10
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-ORIG-GUID: 7V7MI7c1WthDLF45-QfeaAo0YmlO4e7d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX2qc299ckmw63
 yBmuvY++NBtvkYBAWWhU7CZhXM9UXpnnd57Mvjjn6SWZ1r0j0uyWI9yFDjcrPGWvnNHkhq9gukr
 XFLIjvML0txt6vrZxqTcEKGiA7YJnnXThm8etomwIQTgUOSdwYMJ32VaGJigp7Fy8lvrwzQI8qf
 Ed07qbEWDlN3vkjCPa8zFSitPR4vstUyo+lexEWPotfsprVqdUPTEAtUiTm0hQ79yqmBO8W6rXN
 Lc5IrRqETfZ4MIRCZyJZxh/AngwUuzpMMMsq8OvE4d+rB386HVVjxmus+EcQXdN4SWnwgyQCvKM
 zPRvEekD11Pf6cZ+L6CizDOSAEvGdHq+XSLkgJEMVnmaXVlXeel24dtpsA3+cJNMVZiX4gzME14
 gHpg+2M42ltsizlAEEqWK+YM6U03BJKWHyNVVhzz6cv12i4ymQH8wxfskq8Fe3jqlzwKtFWOp22
 CZlh1nKS5FuCE2CgDvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX9IOzECtmf4xi
 9xBYcZVmUZtXYRenw9EVAWcpCzrkt3jywqR9V53Zzka8IsS5IhtGReSBbKw0TVe0/IR0NPDZpxq
 50oMW20lijKjfOMctgQwMS6hTkmRaI4=
X-Proofpoint-GUID: 7V7MI7c1WthDLF45-QfeaAo0YmlO4e7d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_075051_501657_02FE1582 
X-CRM114-Status: UNSURE (   9.62  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 22 Nov 2026 22:48:29 +0800 (CST), shao.mingyin@zte.com.cn wrote:
> Two fixes from the [PATCH 0/5] nvme series posted on November 15 are
> resent as a second revision.  The other members of that series are
> settled: 3/5 "nvmet: validate the LBA format count of a passthrough
> namespace" was applied as e52b8562e2ad, 5/5 "nvme: bound the reservation
> report retry loop" as b80093c7d0aa, and 2/5 "nvme: map passthrough data
> when the length is nonzero" is withdrawn, because reusing a command
> structure for a no-data command regressed from success to EFAULT.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/2] nvme: zns: reject an out-of-range zone append size limit
      commit: 41a438fa984676871f70ddf1c68a1a455cf95758
[2/2] nvme: decode the FDP Get Features result as a dword
      commit: d1c259851eed852156fdae285e9157f0e9ac8148
--
Keith Busch <kbusch@kernel.org>



