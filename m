Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4125C606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 14:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v2EJ9FsE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfOXQ3CC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZGgJ04z4a9HEuqnqy6/Yw+f7+rw/zJecUCqjL0lFFM0=; b=v2EJ9FsEsl4kU/
	xXf6VEdg0It7Ah8DEyBkV7L7nEfVIhUltt2iLcy+9wkHrPAWtOt7AM1KZA77FrgoyTKCCJ6V2SQNy
	xWUQogKNWkYOzJ4Gc80ZiIU7ws1p7WYfDsujlfU655jKlPYVnDERm2lbfguXaMRHTbso24Ux0ib59
	M0znF2Az/WurSVR+LM2sC0uXDq4encHWzNYOPkeqwOnkrPZ62boXzNr4rFmmopH95SevRwh/atVUx
	tAyjxQji6Dw+qD0/MRhREE0ch3u+TA4KsPKztlD7X8EMMa28vEnExvploF04F7NyoXZFfXNYD3ZwG
	7JsrhAmciZQxAaGmGCzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOPK-00000003CIJ-3H0c;
	Sat, 12 Dec 2026 14:49:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOPG-00000003CG8-1qcW
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 14:49:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 36C1B4047B
	for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 14:49:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BF21F01568;
	Sat, 12 Dec 2026 14:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086942;
	bh=ZGgJ04z4a9HEuqnqy6/Yw+f7+rw/zJecUCqjL0lFFM0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hfOXQ3CCmNZt0dv0835xt5ueyPES3Vi+EauDfK8tlazGdZ1ozG54HLKz/ugE35Stz
	 /O+7JMsUhF+mrk/EjSuKhImQ9WHwjjFv8A2LVgCGsPK9yUtp6WtFnBQWfBambLZRzm
	 lOU/mTYmliV1Adv6eWpnF5OJ8o9pb89lauq4Rf7gnSh5o4IG+kpB048tX8TgzJYRGk
	 dbRQa6jB84URP+8dOE416JJVRsoDZvgIPA72IhD5scm4/bGqTXgWTiSPJVP0BJ7Uro
	 vjX6IKgNwuN86v1bMgUAFDbI72FZGiVy8MlKQqQGNuldDEnv+nI5doCX+UpPxJ18sk
	 /P4wgM8n0Pw+w==
Message-ID: <sashiko-outbox-265665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 06/10] handshake: Add a kunit test for the
 completion gate
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, "Jeff
 Layton" <jlayton@kernel.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-6-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261211-tls-session-tags-v4-6-849356f6c73c@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:49:01 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] handshake: deferred fput() in handshake_try_complete_test1()
  risks module UAF
- [Low] handshake: early KUNIT_ASSERT aborts leak tags and strand req in
  new test
--

commit 9fac7bbd05c7775582286c097f0cd3e9f4def63b
Author: Chuck Lever <cel@kernel.org>

handshake: Add a kunit test for the completion gate

This commit exports handshake_try_complete() and
handshake_finish_complete() for KUnit and adds
handshake_try_complete_test1() to verify that the completion gate fires
hp_done once and exposes transferred session tags.

> diff --git a/net/handshake/handshake-test.c b/net/handshake/handshake-tes=
t.c
> index b4a56c4350bda..d0d42caa6f3d7 100644
> --- a/net/handshake/handshake-test.c
> +++ b/net/handshake/handshake-test.c
> @@ -465,6 +465,93 @@ static void handshake_req_cancel_test3(struct kunit =
*test)

[ ... ]

> +static void handshake_try_complete_test1(struct kunit *test)
> +{
> +	unsigned long fcount_before;
> +	struct handshake_req *req, *next;
> +	struct handshake_net *hn;
> +	struct socket *sock;
> +	struct file *filp;
> +	struct net *net;
> +	DEFINE_STRINGSET(tags);
> +	bool first, second;
> +	int err;
> +
> +	/* Arrange */
> +	handshake_try_complete_done_count =3D 0;
> +	handshake_try_complete_saw_tag =3D false;
> +
> +	KUNIT_ASSERT_TRUE(test, stringset_alloc(&tags, 1, GFP_KERNEL));
> +	KUNIT_ASSERT_TRUE(test, stringset_add_dup(&tags, "alpha", GFP_KERNEL));
> +
> +	req =3D handshake_req_alloc(&handshake_req_alloc_proto_count, GFP_KERNE=
L);
> +	KUNIT_ASSERT_NOT_NULL(test, req);
> +
> +	err =3D __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
> +			    &sock, 1);
> +	KUNIT_ASSERT_EQ(test, err, 0);
> +
> +	filp =3D sock_alloc_file(sock, O_NONBLOCK, NULL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, filp);
> +	KUNIT_ASSERT_NOT_NULL(test, sock->sk);
> +	sock->file =3D filp;
> +
> +	fcount_before =3D file_count(filp);
> +	err =3D handshake_req_submit(sock, req, GFP_KERNEL);
> +	KUNIT_ASSERT_EQ(test, err, 0);
> +	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before + 1);
> +
> +	net =3D sock_net(sock->sk);
> +	hn =3D handshake_pernet(net);
> +	KUNIT_ASSERT_NOT_NULL(test, hn);
> +
> +	/* Pretend to accept this request */
> +	next =3D handshake_req_next(hn, HANDSHAKE_HANDLER_CLASS_TLSHD);
> +	KUNIT_ASSERT_PTR_EQ(test, req, next);

[Severity: Low]
Can early KUNIT_ASSERT_* aborts here leak tags and filp, or leave req
stranded in init_net?

KUNIT_ASSERT_* exits the test kthread immediately without running later
cleanup, and handshake_finish_complete() does not take ownership of tags
until the Act section.

If handshake_req_submit() fails, tags and filp are leaked.  If
handshake_req_next() returns another pending TLSHD request in init_net,
tags, filp, and that request's file reference are leaked, and req remains
on init_net's pending list and rhashtable.

Registering cleanup via kunit_add_action_or_reset() (or allocating tags
just before handshake_finish_complete()) would avoid leaking on setup
failures.

[ ... ]

> +	fput(filp);
> +}

[Severity: Medium]
Can this fput(filp) cause a use-after-free if handshake-test is unloaded
before delayed_fput_work runs?

KUnit runs tests in a PF_KTHREAD, so __fput_deferred() defers closing
filp to delayed_fput_work.  Because CONFIG_NET_HANDSHAKE_KUNIT_TEST is
tristate and req->hr_proto points to handshake_req_alloc_proto_count
without a module reference, unloading the module leaves it dangling:

kunit / rmmod                     delayed_fput_work
handshake_try_complete_test1()
  fput(filp)
    schedule_delayed_work(...)
rmmod handshake-test
                                  delayed_fput() -> ... ->
                                    handshake_sk_destruct()
                                      handshake_req_destroy(req)
                                        req->hr_proto->hp_destroy
                                          <-- use-after-free

Calling __fput_sync(filp) instead, as handshake_req_destroy_test1() does,
ensures socket and request teardown completes before the test returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-tls-sessio=
n-tags-v4-0-849356f6c73c@kernel.org?part=3D6

