Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA97606A685
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 16:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oVeNeuPa;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=hJQ/+BaD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RhqtV9l1HWjeaT251YnAotQTVdk6YE4AVxLIMUKpzBY=; b=oVeNeuPaj0iu8R
	NnQpszmRrmTjx69TmcR4Z5IyWljDrWEq85vMffkJc6ikU5t35tmTIJt9+WHymhH5S+siRdvO90jZ/
	9AKNFpBMHqhMYcwGFrPfeSR2yn2UirEYgEEkbCpC5SgqEjqXkpTHrkB7RpJeZX6xxC6MxL2tFt20f
	C5Dp5iIGzAgxMubY0f7k8JqfSqL/YEZPYD1hM9X4RdwdLBds5o6Md0mqOAoiGzjglWvH9jwKEZMFh
	j6dj2x0u0yxM+SYhcXqPf3I0mHzpE5l4bcKJy+oKSxs9KcRran6BbdEjfVUTN9BfGX1iD2XL5xQ8+
	Fmht5BNRGOhX5I+jItVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9FQ-00000008GlY-0jl1;
	Mon, 14 Dec 2026 16:50:00 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9FO-00000008Gl4-02En
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 16:49:59 +0000
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAr844154784
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:49:57 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=RhqtV9l1HWjeaT251YnAotQTVdk6YE4AVxLIM
	UKpzBY=; b=hJQ/+BaDmSrD5saUdgtz+HF5tKdMyyiIwrvuszB+gB10Ty4o8KnLJ
	fOZ+9k38XrRCHfXj/HKc3ifD6YfhAk2T5ltCbTGxtKrjfU1ZplgHkn0p2Rk1lla8
	FVvs/pffsAySufE5r1vDPbQU1Xy7N/FZIrbviNA00rBbGonmkPr4OfifM920S7pW
	LBqdUqql/sr1enxZeaIpbEziRInp2ET9IDq0n45pGWmk1qcV439t2KroCICQIuEJ
	gvXTmLK4br+YZJjvriOiU3JxnkNZYnyKYaCs683Qaqqakz8038QH0Wgb5Mz3Zf6U
	NXo/olHjtcYkgR0sNeu0kZW3Echc3W6wA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4vgt1gt-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:49:56 -0800 (PST)
Received: from twshared20028.01.snb2.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:49:51 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 7253C30AA4AFE;
	Mon, 14 Dec 2026 08:33:53 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>, Jiahao Luo <luojiahao.fs@bytedance.com>
CC: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>
In-Reply-To: <20261213065343.3890162-1-luojiahao.fs@bytedance.com>
References: <20261213065343.3890162-1-luojiahao.fs@bytedance.com>
Subject: Re: [PATCH v2] nvme-sysfs: avoid overflow in ctrl_loss_tmo_show()
Message-ID: <179726603346.2108814.4794419060399744189.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:53 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX3Kr82dqGZr5b
 Bf+3/1vcH2pzpNZAxPXePdkdWc0DFTX36X6CQEWc3ILycxqunj6C5olwP4nzE9FkH76n5Iegtnv
 dEnrqHbLe/NeWQ5YW8iVh1ojSol4Rws=
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b201e34 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=VwQbUJbxAAAA:8 a=hFU3GXEaizGxcQRc1b4A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfXz6rBt0tf4Gnw
 tMQu3aChZMr0pXxy2FmfS3EpRo32DpAE2Bm+LjstJsZpnf6rynYL863cYAjyEk3ROlTo+varyLb
 3ODUCkSchpGrIRjRecMmaAkegExOMkhJvdknDd3UppKPgUwZ+VeVGdtF9lgP3FFUD43oF4etT+Y
 cM+u8HkFZtA8Nuou2rY/DqlK6JSDEs7iUx0A33wivpqSjCmzOqQwopauX0mzKQoQLR2PHmpO6AS
 i+mn45w9UCDnFdzqwENicKW4qUbEJSwIVQuBJ8rHATCu/9/vNSVxaSJU+Sp/9apye/BrWBAugZJ
 vvSYx4wipwZHtWSTvRpdTiIhVczxtdMc8mVRZjn90Xy3G2yxouKLvVDg64UhMCn0rLAmHWrKi0L
 vKFS/p6zlUeZv8Q02JBepqNd5cxxPqN/umuq3EhmZFAAPpIWfSTNWErGiSvZ78/e8/IyFZHurCw
 wZ2s/P88epeBQ9uXYmg==
X-Proofpoint-GUID: fdnsYT7OS7YaDoirYVIJySyCJNC7QCmd
X-Proofpoint-ORIG-GUID: fdnsYT7OS7YaDoirYVIJySyCJNC7QCmd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084958_171214_BDB7A463 
X-CRM114-Status: UNSURE (   9.77  )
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

On Sun, 13 Dec 2026 14:53:43 +0800, Jiahao Luo wrote:
> ctrl_loss_tmo_store() converts the timeout in seconds into a number of
> reconnect attempts by rounding up to a multiple of reconnect_delay, and
> ctrl_loss_tmo_show() converts it back by multiplying the two values
> again.  Both the number of attempts and the delay are bounded to fit
> an int on their own, but their product is not: with reconnect_delay=3
> and ctrl_loss_tmo=2147483647 the store side accepts the value and
> computes 715827883 attempts, and the show side then prints the
> truncated product -2147483647.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-sysfs: avoid overflow in ctrl_loss_tmo_show()
      commit: 80dbf013a35b2d05386623afc4a684544f86770f
--
Keith Busch <kbusch@kernel.org>



