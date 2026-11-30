Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F850606A320
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 15:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TGtmpf7R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8qHf5kGp5++CO0wcN8prtHIhwK6+3IMP4DcxDUUAuDU=; b=TGtmpf7R1rkyA6
	+9GhbQullrWPsG1PftU005pEQznvhrhcAVtPEcxNFsYJwrdDDO1KpmNB5BSV/yRLu3LU1XX5U6e/i
	6u82Vy/c8r3f4kByQ1WFN2GM2TtQ68h3aZxyQJhxxmOQ8Ye0wiIIxkNvnkfJGbr5nac46q4oBeHyR
	k1F2TvN49bv8gMYKbtbjgMJw750l6wunDeVHRUgCbnvjCFHON5FXYBSW87s13CF9w9nZjef7fv84z
	EtgGOGNSwqTnAZPguTzdMEXEv7ADe2VzUzPiZCVZtUe7a3OfppavxHZ7dS1AegeA90WrxFW/6r1qq
	VpHSajJdvplBIt5M/sSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lS-000000058QG-2OUM;
	Mon, 30 Nov 2026 15:58:02 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3ke-000000056wr-2W7N
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:18 +0000
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjX96696256
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:11 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wjhhrqh-11
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:10 -0800 (PST)
Received: from twshared24494.03.snb2.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:06 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id ACA8A2FCE29CF;
	Mon, 30 Nov 2026 07:56:52 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <hch@lst.de>, <sagi@grimberg.me>, Yehyeong Lee <yhlee@isslab.korea.ac.kr>
CC: <kamaljit.singh@opensource.wdc.com>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261125145902.254297-1-yhlee@isslab.korea.ac.kr>
References: <20261124133122.4167640-1-yhlee@isslab.korea.ac.kr>
 <20261125145902.254297-1-yhlee@isslab.korea.ac.kr>
Subject: Re: [PATCH v2] nvme: reject a controller type change on
 reinitialization
Message-ID: <179605421270.2842583.5733543961157295218.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 07:56:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfXxvF9t3F0UZ/2
 SmC/a+QFL2Gw/tshzKyc+VSmm80torvrNR+zFX4GFz3owiyvdUGHkR4frlfiRsfRiLefS8VtlyM
 MUUAIC+Bkpezs+aDL1tID+IhddppShs=
X-Proofpoint-GUID: oiV0lYbsuWRYwR0jWZGOrj6r3PLCBOaP
X-Proofpoint-ORIG-GUID: oiV0lYbsuWRYwR0jWZGOrj6r3PLCBOaP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX18jJmmwuJfsi
 Kl+poQ1CYuL1MjRlrXD5+o6nbmzbHp4LHJRAwd5FV19nNJBmQF1icyJou7V7j+Ea9gwvU/iMjt8
 TtN39D5ux5niPSEChT1lsM7bla46tyT4Y2Uc3Nni3+68Kp4YomFOWemLUYEn5RIJJytV7LjGLhj
 Ip/VhtABdAlKCmDm6jY92EbYd0mKi2fvoficc2/MQsjDX/XueiXA4NRsp1HcUjLgqQioRdp6Irp
 Az3OdvD4lm3Z5P+JepdOQlmdR+QTg4/Mnx9BJPXCXtc5aQ20689DjKneHd3c9ubLSC0Xa0SiIjy
 uuIojRXC3ixJXHMme8d5wwbKwSyu/d3OcMech7BWDA8k2W++ENMaVt2W74yY+jlWqGFzpm/LXvf
 IBf4WS0npuJ8ZNAOzn7lpt4h7B8iXzvCdk/2pCETdDiuM0vw/K/1yk1nwNgry+04z3yUOoVCnxE
 scqwjFhR34ue4jN8BPw==
X-Authority-Analysis: v=2.4 cv=Kv7YSmWN c=1 sm=1 tr=0 ts=6b0d9cd6 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=VwQbUJbxAAAA:8 a=SEAYA8jo_hs9BEwNnyAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075712_866196_7092850C 
X-CRM114-Status: GOOD (  12.40  )
X-Spam-Score: -1.2 (-)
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

On Wed, 25 Nov 2026 23:59:02 +0900, Yehyeong Lee wrote:
> nvme_init_identify() caches id->cntrltype on every initialization, and the
> Identify Controller data is read again on every reconnect.  A fabrics
> controller that reported itself as an I/O controller on the first connect
> can therefore report itself as an administrative controller on a reconnect,
> after its namespaces are in use.
> 
> nvme_init_ctrl_finish() then overrides queue_count to 1, so the transport
> skips I/O queue setup and the queues that error recovery freed are never
> reallocated, leaving queue->sock NULL.  The controller is switched to LIVE
> anyway with the namespaces still present, and nvme_check_ready() lets any
> request through once the state is LIVE, so blk-mq dispatches to the freed
> queue:
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme: reject a controller type change on reinitialization
      commit: b7fa6736fdffd4a04ba18f4c96d926b4e96b66a5
--
Keith Busch <kbusch@kernel.org>


