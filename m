Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB5C606A32D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3GwqLdwJ;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=C8/bO8A8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y4P2mqpKcKrr3aQygfRDDzT64mmyHG7WnXqjWcwXmns=; b=3GwqLdwJh/cFXw
	EBhTlzG/7+3vJsil5HenEX2gbPVH2WBftlQtHw0bVb4QsoBSBySTQI3GjWsT+/PJgLPaoclbMd/el
	1moOKH0e5MRDSxIg62xrCz8Rjw6HNAJNqhWkdEwXzHVMPnrfH9hSMZlU07G7S9u5nY/cmkqSyTqh7
	JUU4dDPc1vli/3e9+sG3t7TCYFtNiaDJMB1v5xeLVCqpZ/zvDZfUxi4LHbYs22tuExpV6r1j/efAc
	PHbXHAJ3H7PisKDj4xNOKV8UfeHsf03vrya1/+dpU6xVllKkWMixDXbdKFeKi30nfslMd7xEPUHGJ
	tqFO8OvxcWb04ZpoOv3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd902-00000008CXB-3ZOs;
	Mon, 14 Dec 2026 16:34:06 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8zz-00000008CTM-0LWw
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 16:34:04 +0000
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAu8F2028026
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=y4P2mqpKcKrr3aQygfRDDzT64mmyHG7WnXqjW
	cwXmns=; b=C8/bO8A8hj1ZxkSmxcUmnEl6dnGkT4YTtVJMiyyZ9WLmFcMOU1T9r
	L9dt5bFotlQKTnMFyXXP65zpAVa1/HU1suOYR1blC+HhCnFf5EXrx5zJmVgbwUKe
	fRTrDr1i1wn/+qc1J9fdhWkIW8ygowh/X5VUr9DmssFYREN+owhuQ7lUP8tBNFN6
	U2T7A8pHSGM/yypM9/wnY0RCTWivhqkcBsvpksbxbanJxkyVvCrBlE4KrD0KBv31
	wtRzX1S4a2q/7GXmiAh3+WER3k5roiQU5RJX0HuQK0CdmYFM0Xm7+YQda6QBpEll
	xgYroQ+Lk5L1ibVzyitSaXBHO21agX20A==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msa8fc-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:01 -0800 (PST)
Received: from twshared16294.02.snb1.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:34:01 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 8613830AA4AEF;
	Mon, 14 Dec 2026 08:33:50 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Andrew Stellman
	<bugs@stellman-greene.com>
CC: Hannes Reinecke <hare@suse.de>, Keith Busch <kbusch@kernel.org>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261212175854.36801-1-bugs@stellman-greene.com>
References: <20261212175854.36801-1-bugs@stellman-greene.com>
Subject: Re: [PATCH v2] nvmet: reject TCP ports with TREQ required and no
 TLS
Message-ID: <179726603054.2108814.2506372899158209107.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:50 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=GuPXaU1C c=1 sm=1 tr=0 ts=6b201a79 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=zKxffkLOm79bryNZ924A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 6dQQkbl5eAUfKZE0-y7byxZe-ENFcbwS
X-Proofpoint-ORIG-GUID: 6dQQkbl5eAUfKZE0-y7byxZe-ENFcbwS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX9WDklx2Y5uUN
 Okn/Ee3rfrcoITqd1LK/m2+LL5UrhWORTMzLZ5sUI9zzKrFT6WkmdaqQpJ1WeedGcXDm8Txks7k
 KGrrjYeZ2n/TXJMCaDkcQnYlkCY6Xxs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXykfHd5WzkiWE
 hWaLRp3O7+4ib0oforNcsMWITro9PilAOvexmdQclbJ0FWRVDv1OvneL6gRHe4mDP0vXodgL13r
 D1EWj/1Jiciss6g7US1GgcGntPjJJ54I/0PmRpFLnvLcFE6aZJc37n+4zNzh5Hp3pIpB7zTisR4
 KpXJewaezqsjI0ba0CyYS06+g6wp4tDMV51JEmXwuIyJlJo0gl7TprXe/bfh8UHutoFqhiOJ5WM
 46m2eICVHLloa8Qv+Tt/O2ZPJlwmp5TD/af04c7MgOWCwPhnxlDUn3qnQ0y1gHJP2JAhX2T1ihA
 UIqe1y/T4EBs4fmfY9Lsw8zfvwetmqXpj/ivxl881HjMuHib0GFzWP/wG2xRYY+dCaH7jFiEvF+
 h+9KchC8NcUx6pnqN6nnB1GhN7wQjvoKT3RRSPIbpKLh1pNEH4G6TiGAL8PgfHAVv/TdGfT0diH
 6BmI9ReXaZ/OmISkclQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_083403_259056_DC3856E0 
X-CRM114-Status: UNSURE (   9.34  )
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

On Sat, 12 Dec 2026 12:58:54 -0500, Andrew Stellman wrote:
> It's possible for a TCP port's configuration to have TREQ set to
> required and SECTYPE set to none. nvmet_enable_port() accepts this
> configuration, leaving the port accepting plaintext connections even
> though discovery tells hosts that they need to use TLS. Have
> nvmet_enable_port() return -EINVAL if a TCP port requires TLS but
> doesn't have TLS 1.3 configured.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: reject TCP ports with TREQ required and no TLS
      commit: 8cc1b4cc02c8aa0e4af9d1f87bd64a31bf13ae39
--
Keith Busch <kbusch@kernel.org>



