Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A75B606A333
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 16:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BDMBehCD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BinGQeP91PCowzTAeOt8wWQeBxmSl64/f+ztrqn0etE=; b=BDMBehCDV9MPZt
	tFy3CoCzVwEplDbgWYm8Xb245fy5wqVQZvIzp1oQJSUJ68Ok5DyHlPVtY7DFX0Ifn/ACfjUnK2u+l
	forH+LUnyLwI1KcRhxQMO3i7BCOZeZMup00zAYdMt+lfkWdnyH+xRAmPG9/rT5kaPILoF2qGKfRyD
	2/5iX0w4ONRLcgpfqVnm98+FnVef0sFQN35jJ3kQ9aDfJIuZjievP1X0/TZrARzSsDjGU75MkHxxj
	QKhfu/JGlzF9kn085f79vZszsBLrzXfMNMwN/81K9K7kZauuezA1a16uo5dEun9zTnFQU4oAUJHVU
	c7wthu+eXrw/oBYPT3Og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpr-00000009YJi-4BZV;
	Tue, 08 Dec 2026 16:14:36 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpm-00000009YCP-13Ho
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 16:14:31 +0000
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EjxZD2342489
	for <linux-nvme@lists.infradead.org>; Tue, 8 Dec 2026 08:14:29 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd52ny2rx-13
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 08:14:29 -0800 (PST)
Received: from twshared18108.01.snb2.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 8 Dec 2026 16:14:24 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 8CB8C305D689E;
	Tue,  8 Dec 2026 08:14:17 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <linux-nvme@lists.infradead.org>, Yao Sang <sangyao@kylinos.cn>
CC: Hannes Reinecke <hare@suse.de>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>
In-Reply-To: <20261113094214.1918982-1-sangyao@kylinos.cn>
References: <20261113094214.1918982-1-sangyao@kylinos.cn>
Subject: Re: [PATCH] nvmet-auth: lock DH-HMAC-CHAP key clearing
Message-ID: <179674645756.1809732.18186441358182282157.b4-ty@kernel.org>
Date: Tue, 8 Dec 2026 08:14:17 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: kOa3HC47mg_5FQO1rgETshV1LZ8wogJH
X-Proofpoint-ORIG-GUID: kOa3HC47mg_5FQO1rgETshV1LZ8wogJH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfXwbs284Y0I2fU
 hNs2lFs+YE4Gqf4WhP1Zkh79YW85enIOoDUiEV/9Bof9Td/Ai2foZZyHv2MEFc9alMtIFtkAucE
 GYtD7U0hdGbPnR2HyITLWAiPXUY7++4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX98FAM4USKNmL
 IpWxxJKa0HYYxd91VZb8cmNWz4xqW+NPu7BQ7zLmAwf6zs49aA8GNaRJE3ziGKVtvF6ZVQ74cWT
 SrOL/lvM/DRTB16/lsS+4sRze7NjiQ1js7kuFW2HHOmr/dTmBRp+c5282gtrng3JijcWWxrKZRt
 w0zE47zLHpbcRmNCelgRTfOF6KrnH5Ena5Z1sSAEFo7xg7Q69/gUq3swwY1ddqloIYo2aRG4oEX
 TV27Fa8pGYLWfHFXj83kbmgZDm6sYdwybvLp/0Mrj7XqCLPnkbQfIGdSMSO8cce7nzooIkBfWki
 PszxgLwal0D9ibFJTNxRN89PZcjC9mWB5cfvS93kBpDf012XWMHLuu+dtmbu0DYhGpT9mIk3eF6
 DDIqjoFteL+GOqW91qHRWkJrFl6JHyX2byI92IyvWWzCK3bPJjrmf/1oRjFrP3AXvSfQMfaQA3b
 M8v9y29HwlzxLLv/Cdw==
X-Authority-Analysis: v=2.4 cv=S7hMU4sP c=1 sm=1 tr=0 ts=6b182ce5 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22
 a=VwQbUJbxAAAA:8 a=c4dd3QrYdaIT2JQSY6IA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_081430_419921_98B8ABE6 
X-CRM114-Status: UNSURE (   7.34  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 13 Nov 2026 17:42:14 +0800, Yao Sang wrote:
> Clearing a key without nvmet_config_sem can race with configfs reads
> or authentication and cause a use-after-free.
> 
> Use the same locked path to set and clear keys.
> 
> 

Thanks, applied to nvme-7.5.

[1/1] nvmet-auth: lock DH-HMAC-CHAP key clearing
      commit: 0a17472e19f7cbe51238de1f83d7a23e0f2cbc2b
--
Keith Busch <kbusch@kernel.org>



