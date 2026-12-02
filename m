Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A196606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AIyPn6fo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J9TvKlw6Rik3CrJcMoh0+5OiTVXofrxUzgZGby6F+MY=; b=AIyPn6fobQ8cW5
	4NOZfcbvEuFd4gfGw7aCZMe2LSM4cqlF7Zq7RtvbgKVP4o5hfJB/N/4I26QUdVUD1qRFSPB1b/OBO
	3IVbuWbFFgX8qfObvciJoeywo/WrAHAsxG/fxNQthUId5gej/Y2Qk0BDhscOedbJJjlATYsm6O/ix
	ZVNIIuLoVi7NpizXhqUNCo4oXLtIcRbYlHWJ3yZZoY6yWcPiDs37cKj5kVAKCkT+8x535NNj007rP
	wfhlcjC+Rsn5VnXweuK9qK5if/8SoicC0izp1V0zg2BdPmX3I/yWDQ5otZBwEKLFPxZbUPZElnai3
	v+B/XxPh8yXNqoY356Ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3u-0000000BuVh-3wZ7;
	Wed, 02 Dec 2026 15:16:02 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3l-0000000BuS2-497r
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:15:55 +0000
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQkH33956053
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 07:15:52 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4j9s4v3e9q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 07:15:52 -0800 (PST)
Received: from twshared91143.16.frc2.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:15:51 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id D134D2FE84E76;
	Wed,  2 Dec 2026 07:15:34 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Lin Tzu Yang <rongh7426@gmail.com>
CC: Hannes Reinecke <hare@suse.de>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261130114711.842577-1-rongh7426@gmail.com>
References: <20261130114711.842577-1-rongh7426@gmail.com>
Subject: Re: [PATCH] nvmet: fix one-byte overflow in configfs string show
 callbacks
Message-ID: <179622453485.3405999.3121237981841960242.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:15:34 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-ORIG-GUID: lfgPk7yGGwquyzGWIZ1p99UIRtQpicBN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX7GNNAMkqg7rO
 Nmexx6qBEZS9kVNUki/WxpzRBQ6k6huV/vVHcWgHWTSeupE0jR7R0yM8zqYvkUuoBRDHVr9OAu/
 a6IDalivaTl6i8AQWT8ZU6c5xgnxj8NaW/05nHjJNZCFAXfrnvWYo3Dw2gWajw+kzBfSNCCttaY
 ZL1zCDTP8zUWDC7Y19AViKzRHKp/1UU9Io1KI6RV/EYPxF67qPL8GcogTt0CtIRVLZvmpCTZEQC
 k4yQsmv5lc8t1rbw/+FTgifTQ6se5Sn5xr4nN917DeEANZpnSWNfSLBkNp4nPwymjRcIS0+aNkI
 WURdgXuy3JmBGbRK2wGehPFPxc09LLvt2B/rTa4FTF5iazBT/OJ3kc2gQrcmp+iQc6KX5gSrGmK
 XjCWzNyRlDnL5R3VSfGpdWnYEyPmeLtVtfPjisB05TZJloZuYsX5kkZKNJ0vHLajqofQ51GE5BR
 mpW23MgM0m120KphTxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX1tK6WPZdaXnI
 6DE6LXqXghv+I1PDqeXBtk6a/BLA/yHrrqq5WSK5ClHGF2T5LTZw1cEKunFmBnLkvleBkBsAQ2t
 ScjQzR9KbbVaZLjAkT44IyUypurmHfw=
X-Authority-Analysis: v=2.4 cv=c+w+0h9l c=1 sm=1 tr=0 ts=6b103628 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=0JgGtiaBdHo5TD4GksoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: lfgPk7yGGwquyzGWIZ1p99UIRtQpicBN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_071554_145157_B52B8112 
X-CRM114-Status: GOOD (  10.33  )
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

On Mon, 30 Nov 2026 19:47:11 +0800, Lin Tzu Yang wrote:
> The show callbacks for the namespace attribute device_path and the
> host attributes dhchap_key and dhchap_ctrl_key print the stored string
> with sprintf(page, "%s\n", ...). configfs accepts up to 4095 bytes in a
> store, and the store side keeps them all, so with a 4095-byte value the
> show writes the string, the newline and the terminating NUL, one byte
> past the PAGE_SIZE buffer.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvmet: fix one-byte overflow in configfs string show callbacks
      commit: da4d3b7a809a62d230d05aea80272f7682e890e2
--
Keith Busch <kbusch@kernel.org>


