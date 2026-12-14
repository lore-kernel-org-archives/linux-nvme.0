Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0714606A68A
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 17:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P4ww8SyZ;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NZvVqyTj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SsAbCiwIstQbPshtGVOhlda9irddm+h2RHCBtDSPrv8=; b=P4ww8SyZIUINTt
	9HB2FG/+sA0JqHOyRFcfgZJPn9QK3jHC3pVLG0khyDNuJrQBomPOKyvn3/U+Oae6252b1y7ve8Bfc
	67VhH0tN84uUBiYMK7GDOj8k40oKjQWCyzSF4mrlGUkB/Oogr7l88f0zlBNKKvXm0IYNcAcp06obf
	vMBWQ6qoeSgziPD0jgfChuDvc1jTmDoKJIAFxMtg+sQ1XqPKSlmaTG/jZlGb0OP1ZWhibyZHWs5s9
	7oCO2yjeoVbJvejPXFC7Gowrqa9pgc78sjMiNMPXxLD5XSVYCFEL0nzGGSdP7+QtD95fpJZTldueR
	T6WXUZWIFO78b01xuMsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAGh-00000008RMQ-1eow;
	Mon, 14 Dec 2026 17:55:23 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAGf-00000008RLL-05X2
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 17:55:22 +0000
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9v5q3981467
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:55:20 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=SsAbCiwIstQbPshtGVOhlda9irddm+h2RHCBt
	DSPrv8=; b=NZvVqyTjSiohWKkyjQCW0U46tXyFI28x/uhhf/wJQnRG0qULgewgN
	tJ1/8g9JmP2Js1DZczH8SXHuSQqvDump2ITcjitYBfndFvO3khQ7vXYlSx7MKIhv
	HfC+7W06EN0HA2/YO0DsbbSP+NSzSTLd0kg51nMo7vcECZNeBncfdSeE1ERQ8pa6
	9b40Quvv+J/S61gy1ziB7sWI/oauG1eMTHI1PnCqVzrNTh8dgXX9M1e/LOEMbsr4
	JUve+NZEwW5VtTVbHvNOfq6rzHdPPPnWvVwa27b7+C8i2+QMbXyPyK1PnpnIgcfu
	eOPj0CdeJtC8L+im30Kmw4XxzlK/D3m7Q==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4nfjkbj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:55:19 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:55:18 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 5988630AB3747;
	Mon, 14 Dec 2026 08:43:54 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>, <shao.mingyin@zte.com.cn>
CC: <linux-kernel@vger.kernel.org>
In-Reply-To: <2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn>
References: <2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn>
Subject: Re: [PATCH v2 0/2] nvmet: harden persistent reservation command
 handling
Message-ID: <179726663435.2193180.4070204562160823489.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:43:54 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MSBTYWx0ZWRfXxcp9i74DiKp7
 JxLsc1r3fJkh6CamenQ0M6bxVoS+viDEPaEcwxUm2UogTJaGjow87u480XUEbf/vdNrr8PxlH8P
 f2Pin1y/ZnA/ayMfEUI/yFZR0lRE8sk=
X-Authority-Analysis: v=2.4 cv=d+xgWhjE c=1 sm=1 tr=0 ts=6b202d87 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=1RTuLK3dAAAA:8 a=VwQbUJbxAAAA:8 a=4usSJx6wHeDS-RTgFEAA:9 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-ORIG-GUID: hUIpUjggSIF8S2xlfMgPuscLs6XVDzMD
X-Proofpoint-GUID: hUIpUjggSIF8S2xlfMgPuscLs6XVDzMD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MSBTYWx0ZWRfX3Dj2e/qg1sMn
 j+VywXjpfNOKcXGnNjw2kitseMoyw2R0Sue/Fg0/nXYR9NcwH/KLHIEQVQ+iIH3txWE8Yr7IMN9
 RH+jywFJ0sAqw3lJptGyHgZ6GMZ0ZVijhfQDUJMTJRyF3oSwmWnyR3LGXu4gd1MRaUEQNVG50H5
 IYOK8PVBrnCTOFMYS6voVNcOgcWXCPzQAFr/EPWPTlQ8i5wrTV3JdulG1BmzEIFT3eVtrK1I0TZ
 10rxrw0E7Ia5ybteCtvaG/X9wOB0fSzIILVBQdcx21ilItsgiymxrVObwdwbvEkjTNCBgbnbbjR
 7lvBJ5tzQIOVubOrRAkGT4dslK03UwYk9mPVOK4oy38sfoI2mc0S67hVkCOpy+1aBJTLoEhHppR
 lK7Qv0KwN/A+ojw40k1sUBFQ5aCxRPokwT5nfL0m86LzkuUjQcWZAzvE5EaLSY5NZEhkSVHyyJm
 x4BpFNygVkeuUhHO1Mg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_095521_182648_C96A3126 
X-CRM114-Status: UNSURE (   9.61  )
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

On Thu, 10 Dec 2026 20:04:50 +0800 (CST), shao.mingyin@zte.com.cn wrote:
> This is v2 of the series.  Patch 1 uses nvmet_check_data_len_lte()
> before nvmet_zero_sgl(), so the status is selected by the helper for SGL
> and PRP commands and a rejected short read does not touch the host
> buffer.  Patch 2 also uses nvmet_check_data_len_lte(), so a report
> larger than the host buffer is rejected while a host buffer larger than
> the report remains valid: 781066 ("nvmet: zero the reservation report
> tail beyond NUMD") zeroes the tail, and v2 keeps that behavior.
> 
> [...]

Thanks, applied to nvme-7.5-staging.

[1/2] nvmet: reject a short PR log page read without consuming the entry
      commit: 66146fee68c54c54918721085a26c0c7dd4714e7
[2/2] nvmet: bound the reservation report to the host transfer length
      commit: a4d6dd02d79c9dbcbe7cfb93572726fdf38336f9
--
Keith Busch <kbusch@kernel.org>



