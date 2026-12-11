Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191B2606A335
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 15:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kHTW31qp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4gKPZBT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XhMFIDwPm5q4TRcPQs9dTDpSVTaPmdFBgVDmOqIrWLA=; b=kHTW31qpFr+siY
	CpMiY6MmWl92baUyuUGs/cwb6/LTSiWP/Cu3cuX/IctU6ddZ9PGGgGv0yD+kKsgtBOuvZAplZH3Do
	dHH+2CETSn5sMWWzhaIk5pQFgazwTGkwEgyh1dfb76svtrykYSGusEYtkyYN8mRD2EF4t6g7in1UM
	T20mUQZGum7Eoi8V7e8D4ycoR0CDWVae3XvPDuKSXbezuVoTUDyX39d57KPrn746sphddu4FA0vVh
	U/n2W1us6EShu5eIeXNsEfY2nRoL7MxQADH+a8+RswRZGUuIwgInqh17MBX7MsM01eFof15y28Hqj
	IdCI7Dv0L8P/7WtwClPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2DO-000000016ar-3Rib;
	Fri, 11 Dec 2026 15:07:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2DN-000000016ad-0pE0
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 15:07:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A221C6204C;
	Fri, 11 Dec 2026 15:07:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE951F0156A;
	Fri, 11 Dec 2026 15:07:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001636;
	bh=XhMFIDwPm5q4TRcPQs9dTDpSVTaPmdFBgVDmOqIrWLA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=n4gKPZBTsjNT+i1UdRpmattwx8j/eXqp4Hx1/NZOGKuqfrV0v5iDVDTB4dCkv5QbE
	 GXyprlVZjJdxNdsmT3ZCTSbRtSF4l5ntd27Y4bFc8MC+7Gsrb9Y6CzkaNvGt/d2ast
	 UOK87Okkit3YaoZLIb/ixD9QnBCp6yFqPlGBn08VFHoP7IRlD+iBkh1r8Z4FMPGYl3
	 bQ+wQpo45HFHsZfczbCTDpa8rE6rP275fk88SuEx8x4gcf9ehBu8T3ekWBIcbiWW/S
	 y0P3cSgoRPzkrLa3Ry6E5SrKcZh1sY8cHIteLQ+VPZ7SXCLj6FDIOee6rahWsOTi6J
	 7GavYcULv9Ujw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id C6133780043;
	Fri, 11 Dec 2026 10:07:15 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Fri, 11 Dec 2026 10:07:15 -0500
X-ME-Sender: <xms:oxEca5jXXu8kBHwr6eEiBviVaZJyIGPKoza4bC7XTuGK8EaqmXcsAg>
    <xme:oxEca40vw4zO5UJlvY_L8WH-DZWZD4zMIxKZxMQBkWBeE7F7ZX3XXh6XWT0P43pmA
    wVjpwkHy9M_2TOeTqN-8uFNDiwRgp6f-MqqpqXiJaDNDXKM9ksBW4rN>
X-ME-Proxy-Cause: dmFkZTGwRIGNaUExDpSIJLuynbV85YH/Ro4lXLkZ+Ck+UWoS+fXJPfitchXNurHSVIBSPd
    TMec4gBk6JAkgokMF7IDkvhbXUbE3hytJmvYSuLb8QrY9XgXx8hH/dFohSZAKp+FwK2nx1
    qHL9FMdGD9PArW32bxvVtqa52hFLMXGjeKR+9o6e9AbLI3Z+8wVSr9TigfHD9YnxTRXW4d
    JwzvWfEPNdlLwYryXv9DiBZX/O9F+rDzJ9kIUQ+o3O5eJCe44uFgnMlma2kFalOI/AHqrI
    EWxpZ1qI7wsCWskXnDAVyPw0ZTVSUCfDHDrjgE63Vk5w8zTazoKK0+hDG2EPluII44xQjK
    3oj+aS4K7wVj5RTUHqGUZukn2ALoFRmBIQi6Rq7ekDGKhe/zwUfliiFvgAY20S0NP1s0Vz
    C83oTDoq1mSjakB2LBKlkC4vsFkWNjidn1NFkpNXXlBDRNHcVzitGR51V5HWgJxOy1/hK4
    BT46VJBR6CfkxNALvHjcx9VXrcKby3AcIKhNESNqOcJqMm3IW0BG0dFJbUoWf0XIwODcn6
    ndbRhwVvQfwwBqwWkI/khbNF+zhWm+qOWzZmXcbHJuPDn7eOenLG7fGUzEBoAISM2KY3iv
    UzAM+UDnzv970/p3WPTzkAVKdAUo7y/u6tpyWGLvZHYBp8dbWkHNnaWR0SKA
X-ME-Proxy: <xmx:oxEca7OsZhevherw10e8vLkzEXkG_YtOQIhMO-tmqzShusY_YTCWBw>
    <xmx:oxEca7_R5n2mDMsPDjXqlq-4TJJYXMQyoWknqHW5AQVqKIaaSma89A>
    <xmx:oxEca1FRjY2xbUb2tpHT7PJM6L8ETep1fDhWpC5AXYTL12JdCelcqw>
    <xmx:oxEcayh2WDPg7-qay2n3NfoY_2fHJatJwJu2-DR3kkVDyf49J6YARQ>
    <xmx:oxEcaysBLX1NvwM5gUgjSk04AAj9Ne5D_0pzknIDqfQAyCGDrGh-duRT>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 97200F60088; Fri, 11 Dec 2026 10:07:15 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AoTjhGpppsf7
Date: Fri, 11 Dec 2026 10:06:54 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Hannes Reinecke" <hare@suse.de>
Cc: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org, "David Hildenbrand" <david@kernel.org>,
 "Josef Bacik" <josef@bacik.io>, "Hannes Reinecke" <hare@kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <1796989184.1.8630.0@kernel.org>
In-Reply-To: <4025a21a-c22c-4146-9dc8-e8f9e3e4dcf0@suse.de>
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-3-mason@kernel.org>
 <4025a21a-c22c-4146-9dc8-e8f9e3e4dcf0@suse.de>
Subject: Re: [PATCH 2/3] nvme-tcp: don't splice the header of a PDU with data
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 5:48 AM, Hannes Reinecke wrote:
> On 12/10/26 8:43 PM, Chris Mason wrote:
>> +	if (inline_data)
>> +		msg.msg_flags &= ~MSG_SPLICE_PAGES;

[ ... ]

>> -	if (!req->h2cdata_left)
>> -		msg.msg_flags |= MSG_SPLICE_PAGES;
>
> But that would disable splicing for all data transfers, no?
> Is that what we want?

Only the header gets copied.  The data goes out from
nvme_tcp_try_send_data() with its own msghdr, and that's still spliced.

I don't love this part, I can send claude back to Christoph's idea and
see if it can come up with a better patch.

-chris

