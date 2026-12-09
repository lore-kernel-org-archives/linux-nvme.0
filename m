Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B66606A32D
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 07:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pbh8oPAn;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=lI+WjEhB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Mime-Version:Date:From:
	Content-Transfer-Encoding:In-Reply-To:Content-Type:References:Message-Id:
	Subject:Cc:To:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lG256HXNMZsibgZJmnRAHw78AqftA5ouyIz8UJrysrk=; b=Pbh8oPAntSrqcg
	qqA1klSVTCCDQlzNjd4twX5JIE+VLRYfqMbWjuwi7Ylq4nw8khYEizq8Wx90vWJgZ9L7qD2lADn9q
	/dAbfgBj95wqfQvsPjmzzSrSve4cBHocMQentcDu1hYO+CQaaNUd/r51ap5qD1kHOlInt7tD4Ag11
	WSOdGvMHj+OFf+L2OFQ5Am9OS+sR+zxDVXm91o2h8ZdMhVSjHd0qtHQaSU6rEMzm38V+WNCEu8NQ2
	6yfAi0YJ9nhlAzCpRP2NJyvPlzaYelb2T1l5UHvJqn2qHEkfC/dxkLPdRZ7tXsNwhHgWmf0tSDxem
	gOv+zvB8Al8kmCM80Xeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBy1-0000000B3RL-1mmm;
	Wed, 09 Dec 2026 07:19:58 +0000
Received: from va-1-111.ptr.blmpb.com ([209.127.230.111])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBxB-0000000B3O2-2A7i
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 07:19:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796800733; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=lG256HXNMZsibgZJmnRAHw78AqftA5ouyIz8UJrysrk=;
 b=lI+WjEhBrxV0yNP964g9nwexZobpHoZfHVcA6hHlzyanqoh1rpHxp2WhX5edRo7skgkQHh
 iG9G2vUHyqE+2HTJh3xNayN/xsieHe/MoyLvD3qc0u6UV2MQ/Ps7L65aCchdKBmAmXXxQx
 8zLLTBVzztesYPkHwfBCVC4GYQ6cxjNvH8wpPXr+1UkUMF8hAQhRN8aCl41/f467XUBwjH
 jANBxCp5JMsqbngaF4txN3e3YkQGXScTLAwRhyxHs3vOHkVCmHm/HGMOYQzKKxHRphZAHC
 +OEDKPidS3wkBxwbDz3ZkFjvZemdrKTdnW8puCl/3meT+ktG7NXnzsHpw/rgqw==
To: "Keith Busch" <kbusch@kernel.org>
Cc: "Keith Busch" <kbusch@meta.com>, <linux-nvme@lists.infradead.org>, 
	<linux-kernel@vger.kernel.org>, <hch@lst.de>, <tglx@kernel.org>
Subject: Re: [PATCH 0/4] timer driven interrupt polling
X-Original-From: Fengnan <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b1900db+b48533+lists.infradead.org+changfengnan@bytedance.com>
Message-Id: <ad25df5d-cb29-4a2d-a6df-b10e8820476b@bytedance.com>
References: <20261207215220.2842115-1-kbusch@meta.com> <147571f2-7194-4390-9f1a-2fe78900fe30@bytedance.com> <axgmCxYxjTkTOa62@kbusch-mbp>
User-Agent: Mozilla Thunderbird
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <axgmCxYxjTkTOa62@kbusch-mbp>
Content-Transfer-Encoding: quoted-printable
From: "Fengnan" <changfengnan@bytedance.com>
Date: Wed, 9 Dec 2026 15:18:37 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_231925_538840_9ADFF9EE 
X-CRM114-Status: GOOD (  19.69  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E5=9C=A8 08/12/26 23:45, Keith Busch =E5=86=99=E9=81=93:
> On Tue, Dec 08, 2026 at 03:44:15PM +0800, Fengnan wrote:
>> I'd like to refine the policy on top of this series and run a full
>> head-to-head comparison against your current version. Before doing
>> that, could you share your thinking behind two of the policy changes
>> in patch 4?
>>
>>     1. Dynamic period (66% * outstanding * irq_ns, 10us..1ms) and the
>>        post-drain period check in nvme_adaptive_poll():
>>        Was the main goal to save CPU at higher QDs and filter out low-QD=
 /
>>        rate-limited workloads?=20
>=20
> No, CPU savings wasn't the goal.
>=20
> I couldn't arrive at a universally better period even on just one drive
> under different workloads, so the period is derived rather than a set
> value.

Oh, I see.
Here=E2=80=99s what I=E2=80=99m thinking:=20
I=E2=80=99ll test your strategy on my machine, covering about 10 different =
types of
drives, including Gen3, Gen4, QLC, and TLC. I=E2=80=99ll share as detailed =
data as
possible so you can use it to optimize your strategy.
At the same time, I=E2=80=99m also testing a new strategy I=E2=80=99ve deve=
loped based on
the irq_poll_timer architecture.
I=E2=80=99ll share the test data for my strategy, along with the reasoning =
and
trade-offs behind it.
These tests should take about 3=E2=80=934 days to complete.
We can review them together once they=E2=80=99re done.

>=20
> I only had one model of drive to experiment with, so the resulting
> policy here may have overfit that setup. Thanks for sending your data
> over. I'll try to incorporate this information into a better policy.
>=20
>>        On single-drive qd256 we saw CPU drop from
>>        99.9% to 68.5%, which is great for CPU efficiency, but the long
>>        ~280us period left most of the throughput gain on the table (+3.4=
%).
>>        And on qd64 writes / 12-drive qd128, re-checking period after
>>        draining the CQ seems to either prevent entry or kick queues back=
 to
>>        IRQs early (as Sashiko also noted).
>=20
> The post-drain check is a leftover from when the period was recomputed
> on every poll, and I agree it ends polling too early. I'll fix that.
>>
>>     2. Re-introducing periodic revalidation every 64 poll windows
>>        (NVME_ADAPTIVE_REVALIDATE):
>>        We had dropped periodic re-sampling earlier because on multi-driv=
e
>>        workloads, a single queue returning to IRQ mode while other queue=
s
>>        keep polling tends to measure an uncontended (faster) IRQ baselin=
e
>>        and then fail its next trial. Was there a specific workload shift
>>        case where you found periodic revalidation necessary?
>=20
> It exists to refresh irq_ns, which the period is built from. It's also
> where backoff gets reset. Without it, a long workload that occasionally
> fails POLL will ratchet up the backoff, then only reset after an idle
> gap, even if polling wins most of the time. No specific workload shift
> motivated it, though, and your point about measuring an uncontended
> baseline is a good one. If dropping revalidation works better, backoff
> just needs another way to decay, like after some number of successful
> poll samples.

