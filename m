Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C739606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 16:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XcinB+rX;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VvDQKewO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VxMbCwla07h3bwATWHB4pYKyZiKolIO7M0yOfr5Oc48=; b=XcinB+rXvjexWl
	ZJBoS4jrk+yh+RsuTzTGj7j+/OkQYvMHmQy4It7POajuHMpUJKWL8VS2M5BgCO6C6vsGn8TQyAxca
	mb03mvE/V2SlocJTlK32jugnG6FB6e3eIZVfcoOVWNPOzLaIrlZIxpiLOZG3ZR1mjOMZ8UwpvEUto
	9Kal2pej4Z2szR6fJw6EHqKm2NwgsNVkMYnqMATHAL2caNdIUrLJKC35N7Je3MzOA4A98umKxri3z
	fDvuJ+vXy7CZ3XrA63L/H4uCcj48yfwRWyfYaFxNQzgcpJOQjGW7xefHwhA4VXVAp0n8YBEO4T+86
	16Q7RcCrWrTz0SxqkJKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDYs-00000002Zgq-2vQN;
	Mon, 28 Dec 2026 16:27:02 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDYp-00000002Zea-2wx0
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 16:27:01 +0000
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFnemu2747223
	for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 08:26:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=VxMbCwla07h3bwATWHB4pYKyZiKolIO7M0yOf
	r5Oc48=; b=VvDQKewO3mS/d8oAgPelmjllwjziYKB03IDNaUJey7kaTq7k4NPup
	vzJvXxqOGmck6pA+3x70P1SdTFw8Wh0XpTrItAa6v30odx5FPvDI49QG4H9G1be6
	YrAgsEPXZt4RqhO3evZd3e4M44WxrDFGXPb31Z1Z0nWZ0a9b7j4dVuCKF+Ar1wIC
	OXSqwU0I2K+tehZGeRX+Ijfl8VDPMm2IBYTxJYfRPC1SXj/YQBz0TgCxQo5cugOq
	bMJDAvOshUJVKpHshWGMBY5eGnR4O9w7oBr+QtpJlFnO3Gl3sUyT/MFcFA44v+xg
	7kaxoxmbutDZOfvxLq/yyFDPBv/3u/a5Q==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ju03hngeb-8
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 08:26:58 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c08b:7f::c847) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Mon, 28 Dec 2026 16:26:54 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 61BCF31636CB7;
	Mon, 28 Dec 2026 08:26:48 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>, Peter Jung <ptr1337@cachyos.org>
CC: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        <regressions@lists.linux.dev>
In-Reply-To: <20261228161632.188571-1-ptr1337@cachyos.org>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
Subject: Re: [PATCH 0/4] nvme-pci: align small PRP lists on four more
 controllers
Message-ID: <179847520839.2224196.8332335151749613341.b4-ty@meta.com>
Date: Mon, 28 Dec 2026 08:26:48 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-ORIG-GUID: GrCnROMbbeYZiQVhbf4lcbC_EdF7PZw6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2NCBTYWx0ZWRfXxqgOlRABYIkS
 HfdX5wqLTJpWZvc+nCjGl5ne8xlHnegbZxnU35JgjcGuh1/745Tlx/X/iIbt1LhU1IoxjRJDA0P
 O5B2zv5wkXD2wddkYLPBfk8I4CTSu1E=
X-Proofpoint-GUID: GrCnROMbbeYZiQVhbf4lcbC_EdF7PZw6
X-Authority-Analysis: v=2.4 cv=QbDzLcbv c=1 sm=1 tr=0 ts=6b328dd2 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=VwQbUJbxAAAA:8 a=B9ZAnnOdkmJnO3Kt-lIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2NCBTYWx0ZWRfX0DrzuygIOR05
 zDHsKT+If+LY7KLmmulUe6pgGvXalGRh9JajoQflAp6dmkSp1D0aGzLmBPI7HMS8Ra+a1VrVTwc
 tWdWqk6YF3hivMJsDRTlgunX7zVwujRq/+iZfF5J1z4PG01wzgMWzwb/Ru01gkMe3gNkL6stBSt
 7NUopGZiaUVn98gltIKDrAGZQyBkvWyn3DjGdDButZYNYSCddyh6mDP+cCVMsf00bNAH+8GjAkU
 agQp04QnsHJIIv330xvhiwOtELtERcT37x7O3SjWqrn5rELH3BmDz5tAZjLOTkIghJRarJLhSc5
 4gkJGVLPRhoGkmNSfPj+GTPvAa9mx2nwWdIWVYsH53kN5r3dKg0oqCvccsJnGeAAGrQmqQSU61b
 zxGD4F6l4+L/xTIopwZrjaXw/GSqIImDeHPvwMdMLRk7AblTvwQ7AoPyqr+dOxFYNqs+IjSUKW+
 5DoJSR6eMr8b2rwGUDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_082659_872829_42321EDA 
X-CRM114-Status: GOOD (  11.49  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 17:16:28 +0100, Peter Jung wrote:
> Following up on the 7.4 regression reports, here are four PCI
> IDs for which users saw the IOMMU faults stop with dmapool_align_512.
> Each patch adds one entry and leaves the default alignment alone.
> 
> The clearest trace is from the Intel 670p. All 60 logged faults
> came from reads with a full PRP list at offset 0xf00. With the
> quirk enabled, that offset disappeared and the faults stopped.
> The ADATA test also reproduced the problem with a 128 KiB read
> when the buffer started 512 bytes into a page.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel 670p
      commit: 901dc1539ee3304327a2ced16d1652124b98d024
[2/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV2
      commit: 7d5967489130b310b35b875042c995f280517526
[3/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV3
      commit: bd8dbab18a758f0af808cda24c4c870d0e4a1b84
[4/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 800
      commit: 64e4446f19f661322bbf332b8f656e564fda1b18
--
Keith Busch <kbusch@kernel.org>



