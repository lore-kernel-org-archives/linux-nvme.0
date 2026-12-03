Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3647E606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 21:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A7H6RCuB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AoqIEDtXhI7CXvmWAmb/MLfP1KOEZBl07t5vGBZvb/s=; b=A7H6RCuBIGUNFQ
	dCcAob/51sonWhs/3uBc4eqjFfS3E8Ve1FAyoB2SnyL5TL9jzplrFYVUgItawlElkck7yf+stKMzf
	o/Q0msbD9qfRg8Cb+BOwJRoTcyzJ5EDfn40yW7fhv3OrxWjKhJI/btkrVjS4CjVHA0ObmFszxBp0n
	whw2yJrDKl5kQYdROcIZlnyY/pI9LeertjHtq6PGmboeTrYVBjEc937yeDv+ZdhHKWCXgHhbjC9Z8
	hS9zkQsZBvjK+E2dIoR2jbcloTzPWy/t+P8tU3P+AXwXlLzxBhSDx7zzvdszVW5pHr9GEF5qjE6Tz
	3f3+prjOI7inaUB9NiPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEGa-0000000G0UB-0vPG;
	Thu, 03 Dec 2026 21:23:00 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEGW-0000000G0TV-0y9r
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 21:22:57 +0000
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3LBgVH3062224
	for <linux-nvme@lists.infradead.org>; Thu, 3 Dec 2026 13:22:55 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbg4cr2p0-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 03 Dec 2026 13:22:55 -0800 (PST)
Received: from twshared25295.01.snb2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 3 Dec 2026 21:22:53 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 988A82FFF94FA;
	Thu,  3 Dec 2026 13:22:35 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
        Daniel
 Wagner <dwagner@suse.de>, Hannes Reinecke <hare@suse.de>,
        Guixin Liu
	<kanie@linux.alibaba.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261202115856.2235187-1-kanie@linux.alibaba.com>
References: <20261202115856.2235187-1-kanie@linux.alibaba.com>
Subject: Re: (subset) [PATCH v2 0/5] nvme: target and host fixes from a
 drivers/nvme audit
Message-ID: <179633295561.3088524.8395568832209847678.b4-ty@kernel.org>
Date: Thu, 3 Dec 2026 13:22:35 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NSBTYWx0ZWRfX5XH5r7Wws7hl
 UpgouG70emFI+BDPXPiJS/kyGClOhBoeqZipeo+Hl4lFP/uFq8Xyc7Rv8YwtWBmocgsjPjb5zx5
 icUsLdSZZ07KTu+2x36HqZzxMrr5eiej9tPhff2nJAVCa/x+Vk0G1tBfTaTD7ohnWmPkddgYuO/
 zCTUuF2YP4xG4PCYELKGQyaYmpLlmV8Z0D2AIUl59EUFW0ywLqAJwktr/4nhWDperYnnw7n+W1v
 rByJCtZlyLV+5Lfhs5ioQfTmgnf1aczkppCrm+jZhrMreRUVvGGiNTmbG3wE9hL2puaIl2hbfIZ
 RyGpx4qBK+akLG7PdIHVlz/C/AI+XpvNHlPaH/Xo5Sdmyw4pGa2n+1Df3679Rw6Lo7QHO5SbjtS
 VNgZ4wSnDF7lmYNxj3Gj1s2MpMd0czpQCIg8pZbIdTlTpOy5Zu3SimAGP1TLLkBFnyp0l6gQnhj
 o2ICXqVOEsVT4teb21w==
X-Proofpoint-GUID: 1Y-4HINaLNE2oWTHSD_DO3ctfTTcs8Np
X-Proofpoint-ORIG-GUID: 1Y-4HINaLNE2oWTHSD_DO3ctfTTcs8Np
X-Authority-Analysis: v=2.4 cv=JK6uIMKb c=1 sm=1 tr=0 ts=6b11ddaf cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=0ikiTCiCGqRJ4gVnrIwA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NSBTYWx0ZWRfX5SiUY2Qm/Wy0
 4VC7H38netHQhcH36HazuIQjT7tgHNwzsEq8WcbxbEfjUqpmwaCb0dcNj1LmprpUZJHzuCA0vin
 rcTYOQ/4+zxFu94xLq27xNGdbS9972s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_132256_274569_910ECF4A 
X-CRM114-Status: GOOD (  10.52  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 19:58:51 +0800, Guixin Liu wrote:
> A static audit of drivers/nvme turned up these independent bugs. Each
> patch has its own reproducer and regression run, described in the notes
> below its diff.
> 
>   nvme: mask the status before checking for Host Identifier Inconsistent
>     The EDS->legacy reservation report fallback never triggers when the
>     controller sets DNR.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/5] nvme: mask the status before checking for Host Identifier Inconsistent
      commit: fa213b4b77bbe032fd6b0ae8dc5bcce5531ef206
[2/5] nvmet: read CRTO from the capability register
      commit: 103d47f2e192d86e97f837ffeb9f6c94d68fcaa0
--
Keith Busch <kbusch@kernel.org>


