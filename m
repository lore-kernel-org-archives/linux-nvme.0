Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C16606A69C
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 17:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3MoreMs5;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=DLHO6aya
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8Gr5kb5qu/OocUAbiSzhgB2aoaNBKcvzMgeHlx9xD0s=; b=3MoreMs5XoJz+r
	RMtC1jMv4czbsLyy0LCsIl05HSNoSz6XkBQYk3Mq6U9wF6DbcswX899EaYwiA6po/+vMljO4TPV5V
	1pfv8DzK7xey5MlBBpEWaYlIazHZgmDviLldCZlKZEa4pBEup1FW0BGbYNe3k3vzx1p4UD6A66nl2
	aVtDhhHerY5B/tDwyUeULnlKONC59xpx3YL5Bd+59biDIlNijScz3ZWjogTnANqj0TLTYBoG87CnY
	TvU3e/8LrJSEIlQV7DrLS9xSEvW/idYoizQur7X1994Yss3mjlP6khC6P8WEGob+cqmQ/1CXw0DnS
	Wb8L1cOQ5ke3WWxT1apA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9R8-00000008JjU-2gXA;
	Mon, 14 Dec 2026 17:02:06 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9R6-00000008Jih-00vg
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 17:02:05 +0000
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAipD4105295
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:02:03 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=8Gr5kb5qu/OocUAbiSzhgB2aoaNBKcvzMgeHl
	x9xD0s=; b=DLHO6aya6rcYy5h/5gZG4u1MxDGgnV02VDPz6/ou0f8wZ3M6NW9z2
	w/IkZNVkoptie1gFND37wKSnxckfyIK0oXpvk0kb2Cx0OJ4470uAaoCMGSmPZ1xk
	+brFQlwqgnNw8tFaHMMnWk3yrrNMlhClv0pA61kZqK5ebK356l40Yg5ZY+ZGPeyj
	hQheZj4RgX5fCmdO2/LDIvm5o/rQCEp5Ay/DMtMNWEqdnoV3oo3UotonKYqgmyZ7
	1eV2rGVl2q3s9t4DO3+xO+UMjrccTphLQrCfOGrRDMo7j88dJYK2Gn+y0UIDEB4h
	ilSbOLxDY3nlzmnp8JI4aJM9A8qQT21wg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4yat2dk-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:02:02 -0800 (PST)
Received: from twshared16294.02.snb1.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:02:01 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 13C6730AB374B;
	Mon, 14 Dec 2026 08:43:55 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>, <shao.mingyin@zte.com.cn>
CC: <linux-kernel@vger.kernel.org>, <stable@kernel.org>
In-Reply-To: <20261212160321829IiLzJZHW7tIxAKQaoFeF_@zte.com.cn>
References: <20261212160321829IiLzJZHW7tIxAKQaoFeF_@zte.com.cn>
Subject: Re: [PATCH v2] nvmet: reject an overflowing SLBA in the bdev I/O
 commands
Message-ID: <179726663507.2193180.1135295808165637501.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:43:55 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfXwxvNIGAEAxAQ
 RwEwudfDJ6JiXv90lD/BUPpLtWXDfSR6aDc9sOZLiSSsjq12N6Jg6TrT6u75zejy4G+0KGzaz9z
 M24Nh8+6R8+FaYRMH2uX+yEo/Fpqcgo=
X-Proofpoint-ORIG-GUID: mReGS81bbsV-GwV-xh-0Qaej371iufMv
X-Authority-Analysis: v=2.4 cv=AIX9oxsx c=1 sm=1 tr=0 ts=6b20210a cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22
 a=1RTuLK3dAAAA:8 a=VwQbUJbxAAAA:8 a=1tkRl6oKvzbnGjXUr7AA:9 a=QEXdDO2ut3YA:10
 a=zgiPjhLxNE0A:10 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-GUID: mReGS81bbsV-GwV-xh-0Qaej371iufMv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX+r5C/LrElbMD
 DXQDpnhTtCHe98emY9Baixs5wQC8VrS4kRk/R5v3doFLGpAkq8XWTNzx8rjltXFTsetioFCFKMf
 xiZx/SW2eOq+bRfpr62CsjABpUrtr9ll+qIMSzJoz921cbK69xqd5/VTTT6Y/O4tmsJfjBFh+H5
 Us2jzALnItqXMzKLI2kG/bhB9HYb+jtVCBU8QHNgr3edtI0S0+4dOKO6hgV4zzQS4WW44/1YL52
 ils5LhWxBTKkxNBhTw4PpTfMc0LC5vaj0gUOcksKGtnqFJGHZrHGJjbcC72y8HX8ea39KxFiLhJ
 LQTWOk73tQiNq3B87vnk9zdX2UvZRrhuNxD8bTZpT0RxSVRAxojG/byOJdJLNRxQI2knMx7unZR
 WiCYKp974+6586erN+VLm3TiJCkDB4fy7rGYVJjXfBhPZS2QbyD++af7LgC61Qy1e4VACW3h3tw
 b3N2f7NFIOOCMH5VPkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_090204_369774_045134AB 
X-CRM114-Status: UNSURE (   8.17  )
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

On Sat, 12 Dec 2026 16:03:21 +0800 (CST), shao.mingyin@zte.com.cn wrote:
> nvmet_lba_to_sect() shifts the host supplied LBA into a 512-byte sector
> without checking that the shift fits.  For a 4 KiB block size an LBA of
> 2^61 wraps to sector 0, and the read, write, discard, write zeroes, zone
> append and zone management handlers then operate on LBA 0 instead of
> rejecting the command; the block layer sees a valid bio and the command
> completes with NVME_SC_SUCCESS.
> 
> [...]

Thanks, applied to nvme-7.5-staging.

[1/1] nvmet: reject an overflowing SLBA in the bdev I/O commands
      commit: 58c6010493582146636235dc9c555798601f6ec2
--
Keith Busch <kbusch@kernel.org>



