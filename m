Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86339606A333
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 08:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J0QMXeOk;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=CNjLyru+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Message-Id:From:
	In-Reply-To:Content-Transfer-Encoding:Content-Type:Cc:Mime-Version:Date:
	Subject:To:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B1GInJO+XmaionNcdgbGl1ITUY6UWg/iVmRmXAG80xg=; b=J0QMXeOk2tsU6Y
	UFc4eJ0pR4t+a89R3iESd40vQGlTCwpNGp9KjnDcqb0CSCL6w2ZcdXtGQ4B+BCj75Vp3iMp3+QsQ7
	d433wgUtucg1ov4uMcqIH7j3rb2WGfMV+kBKXMBTOb9A7lB/msLZjjXj5zW5yoDt5sTlM6dFUt0CE
	CBRhtOWv3rw9wkrgwfFdMG8F+LynbY4MZ8goXjOMS1GkoijlRl2nUzZ/PgBpmjmL6bi938uL6aIIb
	0JzRNHyfMQmu5SuHtF8jE4JtSZ+aFXDv8DKXPAQDnzOjIl54JxGkOaGsUuErY09Rq3O1JyXFO93Ls
	X783bB6OebINLa6btFKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1y9-0000000DoRH-0t8E;
	Thu, 03 Dec 2026 08:15:09 +0000
Received: from va-1-115.ptr.blmpb.com ([209.127.230.115])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1y6-0000000DoPx-2JYq
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 08:15:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796285691; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=B1GInJO+XmaionNcdgbGl1ITUY6UWg/iVmRmXAG80xg=;
 b=CNjLyru+gisfa3vgynVd9BFQHWcBmt4TJUOpAij0pv1cGLrhUjm3BSsvVeB0OV2hT+tZAI
 t+AIbOcSc7GaFBacAJ9xMqsvrD0+M2d37tZKugJAFdbuOQtLUs/B41AhkE+KQWxQuwJ5Cc
 JAj3FK17+QCHFEW4mMBhhN7YryrjJdI0MiHQFskVDICvKWw7bveW7kDS2O7Rqvc2JL3ryQ
 Ozeaajat65HEdMk0JJAFyORgZBqw8Ct0kk2NbDcLkP+PoMuSv9r11QGZd2uJVatlyj3toF
 kBjDc3NvKxVaeJAjeeCBtYKrZIDb1V7tsOCfIZukAy+Ry1TMHecOCJBbdDRF7w==
To: "Christoph Hellwig" <hch@lst.de>
Subject: Re: [RFC PATCH 0/3] nvme-pci: dynamic interrupt moderation
Date: Thu, 3 Dec 2026 16:14:36 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Cc: "Keith Busch" <kbusch@kernel.org>, "Keith Busch" <kbusch@meta.com>, 
	<linux-nvme@lists.infradead.org>, <linux-pci@vger.kernel.org>, 
	<tglx@kernel.org>, <namjain@linux.microsoft.com>
X-Lms-Return-Path: <lba+26b1124f9+549dd8+lists.infradead.org+changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261203080045.GB29002@lst.de>
X-Original-From: Fengnan <changfengnan@bytedance.com>
From: "Fengnan" <changfengnan@bytedance.com>
Message-Id: <c41a71ff-1011-4049-a674-25a083045266@bytedance.com>
References: <20261013223543.395054-1-kbusch@meta.com> <16e8bc03-42c2-4bc8-bce9-dab49aad66b8@bytedance.com> <20261028150712.GA16374@lst.de> <auIRf1QATQjVDtkH@kbusch-mbp> <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.9ea1a2e5.340e.41d7.bbaa.69129ddcead9@bytedance.com> <8d42a690-79f7-4431-bffb-73decfc97dad@bytedance.com> <e5de8bb4-6605-47f0-98f0-d7246602e566@bytedance.com> <20261203080045.GB29002@lst.de>
User-Agent: Mozilla Thunderbird
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_001506_959030_F0B2FC22 
X-CRM114-Status: GOOD (  17.80  )
X-Spam-Score: -2.1 (--)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For me, I hope Keith will choose a direction: DIM or non-DIM, and then
I=E2=80=99ll move forward in that direction. DIM is fine with me, too.

=E5=9C=A8 03/12/26 16:00, Christoph Hellwig =E5=86=99=E9=81=93:
> Where are we with this?  Just waiting for Keith' PCI core bits to land
> before doing a resend after that is pulled into the nvme tree?
>=20
> On Thu, Nov 19, 2026 at 11:31:50AM +0800, Fengnan wrote:
>> =E5=9C=A8 02/11/26 20:22, Fengnan =E5=86=99=E9=81=93:
>>
>> Hi Keith:
>>
>> Any comments?
>>
>>>
>>>
>>> =E5=9C=A8 29/10/26 10:14, changfengnan =E5=86=99=E9=81=93:
>>>>
>>>>> From: "Keith Busch"<kbusch@kernel.org>
>>>>> Date:=C2=A0 Wed, Oct 28, 2026, 23:15
>>>>> Subject:=C2=A0 Re: [RFC PATCH 0/3] nvme-pci: dynamic interrupt modera=
tion
>>>>> To: "Christoph Hellwig"<hch@lst.de>
>>>>> Cc: "Fengnan"<changfengnan@bytedance.com>, "Keith Busch"<kbusch@meta.=
com>, <linux-nvme@lists.infradead.org>, <linux-pci@vger.kernel.org>, <tglx@=
kernel.org>, <namjain@linux.microsoft.com>
>>>>> On Wed, Oct 28, 2026 at 04:07:12PM +0100, Christoph Hellwig wrote:
>>>>>> On Thu, Oct 22, 2026 at 05:43:54PM +0800, Fengnan wrote:
>>>>>>> Hi Keith:
>>>>>>> =C2=A0
>>>>>>> I made some modifications to DIM and then implemented a solution
>>>>>>> using the DIM framework.=C2=A0
>>>>>>> Based on current testing, the results are now comparable to those o=
f
>>>>>>> the previous patch.
>>>>>>> Here are the preliminary test results:
>>>>>>> https://docs.google.com/spreadsheets/d/1e8LQPnaDhmv50XlAM3XxI0TMQkh=
bk0bTZwlJP1Hzzdk/edit?gid=3D188992110#gid=3D188992110
>>>>>>> =C2=A0
>>>>>>> If you agree with this approach, I=E2=80=99ll continue testing and =
optimizing.
>>>>>> =C2=A0
>>>>>> =D0=86 can't speak for Keith, but I'd really love to see this going =
forward!
>>>>> =C2=A0
>>>>> Same! This is a great problem to solve, but I'm just sorry I don't ha=
ve
>>>>> more cycles to work on the cause. I can quickly respin the msix noflu=
sh
>>>>> pre-patches to address the naming issues tglx mentioned, and we can t=
ake
>>>>> nvme in whichever direction has the best performance.
>>>>> =C2=A0
>>>>
>>>> That sounds good.
>>>> I'm currently working on continuously optimizing and testing both
>>>> approaches (using DIM and not using DIM).=C2=A0
>>>> I plan to update the code and add new data again next Monday.
>>>>
>>>> Thanks.
>>>
>>>
>>> Hi Keith and Christoph,
>>>
>>> I've prepared two implementations of adaptive IRQ polling: one reusing
>>> the DIM tuning state machine and one using an NVMe-specific policy.
>>>
>>> I tested both with a 158-case fio matrix and additional latency and
>>> CPU-contention tests. The results show broadly similar throughput gains
>>> over their respective OFF baselines in the tested workloads.
>>>
>>> Test data:
>>> [1] Non-DIM version:
>>> https://docs.google.com/spreadsheets/d/17kmXH9Zkr2jrN-19BwaInSx53HwOdRP=
JFrZ-Hjlk0_Y/edit?gid=3D300100#gid=3D300100
>>>
>>> [2] DIM version:
>>> https://docs.google.com/spreadsheets/d/18JADnBXWAGkffY_3LsPJ6ftA9DGH6qp=
NbKvP-lQWLnE/edit?gid=3D300200#gid=3D300200
>>>
>>> Both implementations are opt-in and choose between IRQ completion and
>>> timer-driven polling per I/O queue. They evaluate samples of at least
>>> 32,768 completions and use a target polling interval of 10 us. A pollin=
g
>>> trial must improve the completion rate by more than 1%. Once successful=
,
>>> polling can continue while its rate stays within roughly 1% of the save=
d
>>> IRQ baseline, subject to a completion-progress guard.
>>>
>>> Neither implementation uses I/O latency as a tuning metric.
>>>
>>> The non-DIM implementation uses explicit rules inside the NVMe driver.
>>> It admits polling trials at an IRQ completion rate of about 100k
>>> completions/s per queue and applies a fixed completion-count backoff
>>> after three consecutive failures.
>>>
>>> The DIM implementation uses IRQ and POLL as two profiles. It explores
>>> polling without that fixed admission threshold and requires a trial
>>> to gain more than both 1% and one completion/ms. While parked on IRQ,
>>> it increases the wait between trials from 1 to 2, 4, 8 and then 16 vali=
d
>>> IRQ samples. It also discards stale samples and stops the polling timer
>>> when the queue drains.
>>>
>>> During development, I felt that the version with `dim` required more
>>> rules to achieve a similar effect. So, I still prefer the version
>>> without `dim` because it=E2=80=99s simpler, easier to understand, and e=
asier
>>> to maintain.
>>>
>>> Which approach would you prefer?
>>>
>>>
>>> All the patches are in the attachment.
> ---end quoted text---

