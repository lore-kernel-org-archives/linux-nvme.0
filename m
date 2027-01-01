Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690A9606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 05:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hxiTwUZG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYFNxBrF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wnG8K6eS32P3xKTtvBdv5/mO48q99Vd1a1FTe/Nq0NU=; b=hxiTwUZGkQNviE
	r4s0fs0QL7mQevAmrsbM7AqzDISn+6tQPPWlgMEoqRfG5tv4wq7LgqCVWePfmbKMlyy2oP/TM7rXF
	6PI8rWANosx0MYaKIb87nobJMPe8DGaWVBhBWibMgcNmnESL4HDy/CHSdKlTwC1VVfCvBYgDzeGgK
	Nv4qYDIT64vkZwP+I6bWPoop/pquOoxATaABEEOt2yE7SVHQo+UN/eP5BU6pOVTEgT1SJOzTg7WjW
	TpC0/vik0P0q5lA1RGxh7SQ3ZoxNl2LlDTUTSn3wLgRhVlFKOINTFA82wzhsBua+4Bp/SY1iT6l7X
	wFvxFqitCackVjI+WI8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjUnv-00000000tPy-2Oqs;
	Fri, 01 Jan 2027 05:03:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjUnu-00000000tPs-0r7S
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 05:03:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D22E60234;
	Fri,  1 Jan 2027 05:03:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53C61F000C4;
	Fri,  1 Jan 2027 05:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779828;
	bh=wnG8K6eS32P3xKTtvBdv5/mO48q99Vd1a1FTe/Nq0NU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oYFNxBrFRfcMUjlC7ejbDIXhDAfbxAzA8m/fj3k9jDmo2amyposHwtUfk+DQGf0jZ
	 1mBSEgdDfdP0IPVk2MZtZw2dleGSV00CihVD9Wmc9QMUd1NX79OItZjuPplcc1V0XP
	 rcH1JgVW+xDwAK4zX1Zib6iDwAMQHWr9dzN+zhq4Ii+ZE4k1XeSKnWSbA6evdnkqcQ
	 O3/OkKBf3iRobzm1e7Pbjf7n27ddmz99pHhGqyKuwXJyxVzTo1t59dqApoXeXqkATe
	 k1OCfupAuHAKXjj2X28S54cSPLWOr7/YKuD3gtcsXS7W1Mz/wf6SJNCc0+UfimjSss
	 S4YPMhJGyN8Nw==
Message-ID: <sashiko-outbox-294503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] net/handshake: pin consumer module across TLS
 handshake callbacks
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261231050317.452-2-luob87709@gmail.com>
References: <20261231050317.452-1-luob87709@gmail.com>
 <20261231050317.452-2-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 05:03:48 +0000
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/handshake: async fput() in KUnit cancel tests races with
  destroy test
--

commit 226ea52feb22ee91d10f320d0069ac399b3ebb33
Author: Bin Luo <luob87709@gmail.com>

net/handshake: pin consumer module across TLS handshake callbacks

This commit captures THIS_MODULE in the tls_*_hello_*() wrappers and pins t=
he
calling module across TLS handshake callbacks until completion, cancellatio=
n,
or request destruction.  It also adds an hp_cancel hook to struct
handshake_proto and updates the KUnit tests to exercise the cancel and
early-error destroy paths.

> diff --git a/net/handshake/handshake-test.c b/net/handshake/handshake-tes=
t.c
> index 4b99acd9f9c7e..a9ebb2e564892 100644
> --- a/net/handshake/handshake-test.c
> +++ b/net/handshake/handshake-test.c

[ ... ]

> @@ -421,7 +450,8 @@ static void handshake_req_cancel_test3(struct kunit *=
test)
>  	int err;
> =20
>  	/* Arrange */
> -	req =3D handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL=
);
> +	handshake_req_cancel_test =3D NULL;
> +	req =3D handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KER=
NEL);
>  	KUNIT_ASSERT_NOT_NULL(test, req);
> =20
>  	err =3D __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
> @@ -458,25 +488,12 @@ static void handshake_req_cancel_test3(struct kunit=
 *test)
> =20
>  	/* Assert */
>  	KUNIT_EXPECT_FALSE(test, result);
> +	KUNIT_EXPECT_NULL(test, handshake_req_cancel_test);
>  	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before);
> =20
>  	fput(filp);
>  }

[Severity: Medium]
Can the deferred fput(filp) in handshake_req_cancel_test1(),
handshake_req_cancel_test2(), and handshake_req_cancel_test3() race with
handshake_req_destroy_test1() over handshake_req_destroy_test?

All three cancel tests now use handshake_req_alloc_proto_destroy, whose
hp_destroy callback (test_destroy_func()) writes the unsynchronized global
handshake_req_destroy_test.  Because KUnit runs test cases in a PF_KTHREAD
kernel thread, fput() skips task_work in __fput_deferred() and schedules
delayed_fput_work instead of tearing down the socket synchronously before
handshake_req_destroy_test1() runs next:

kunit thread (PF_KTHREAD)         kworker (delayed_fput_work)
handshake_req_cancel_test3()
  fput(filp1)
    schedule_delayed_work(...)
handshake_req_destroy_test1()
  handshake_req_destroy_test =3D NULL
  __fput_sync(filp2)
    test_destroy_func(req2)
                                  __fput(filp1)
                                    ...
                                      test_destroy_func(req1)
                                        handshake_req_destroy_test =3D req1
  KUNIT_EXPECT_PTR_EQ(..., req2)  <-- data race / test failure

When delayed_fput_work runs concurrently, test_destroy_func() overwrites
handshake_req_destroy_test with a stale request pointer, causing a data race
and spurious assertion failure in handshake_req_destroy_test1().  When built
as a module (CONFIG_NET_HANDSHAKE_KUNIT_TEST=3Dm), unloading handshake-test=
.ko
before delayed_fput_work drains also causes a use-after-free when
handshake_req_destroy() invokes test_destroy_func() in unmapped module text.

Using __fput_sync(filp) in the three cancel tests, matching
handshake_req_destroy_test1(), avoids the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231050317.452-=
1-luob87709@gmail.com?part=3D1

