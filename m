Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF496606A325
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 14:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oJoK+mcD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ky6h+cJk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lajIEoE4dzJDiG8NuaXMscMWQDoLJb1T0njNkrJrJF8=; b=oJoK+mcDT1/eCa
	0aljYXy9Chp0flAYYbNcwRn3Y695fU+CQynlqtRsGzzQUFOXPjhFeqjCNTGR0auNDoUAXQGrWLLBf
	pcNzdS80+6Zv9AdGPvzhdkOMymZvxvkuT26+d0UDZ0pC4Xh56fHIUbLOsd2E3IQMKRJhlqlc6hGdD
	3B9BRA0nrw/eYGb4e81KW2UQ1DFgbH3HcwMB/w39bVe4uvOvorOIcU9X1ShsSenlV0JwMfhgozLsw
	T3VbOQrohgMQy1tXFyo63Ziow7sBe/fOD9F51pkvQDL9iNcv5nGOmhXKEsJ+ROeTqvcM3VsEwjIlP
	4v1eco7ftVeUc+QhIfFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOPG-00000003CFx-0Yt1;
	Sat, 12 Dec 2026 14:49:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOPE-00000003CFm-2wOH
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 14:49:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 166B440376
	for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 14:49:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4EF1F01562;
	Sat, 12 Dec 2026 14:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086940;
	bh=lajIEoE4dzJDiG8NuaXMscMWQDoLJb1T0njNkrJrJF8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ky6h+cJk/QqPOvQhxDiubLyU3x2LJ8pKMI0qfEdJE99f5FaJO6hFVK4Z41+9T0hJz
	 Y54UZzIV6eHbIbCU39LGsQYM0mEtgFiDYdDe3E6K5w81JRags37ldMJT99e5cY4tE8
	 fQwyEnWr+lztnePjRLTzsgyPAT7x84KZLXGEJ1r6oMOdHuxnUlqXbklCNZYp3msqOk
	 osR0SIVpX2KCk4XZd/Z31kJXH1w3HXZ99gu7HajiW/Cua/YNM81/E7aUjq6isDxt99
	 hf+FfPsa04Wsa5PCUrvRn3M6Z4iX4l39LEhZDB/zOprpNqUFyk4/PLRD8Ro1EnQNuP
	 J5zlOTV3g7A1Q==
Message-ID: <sashiko-outbox-265660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 01/10] handshake: Add tags to "done"
 downcall
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, "Jeff
 Layton" <jlayton@kernel.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-1-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261211-tls-session-tags-v4-1-849356f6c73c@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:48:59 +0000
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
- [Medium] handshake: HANDSHAKE_A_DONE_TAG uses NLA_STRING instead of
  NLA_NUL_STRING
- [Low] handshake: NLA_STRING in genl.c mismatches handshake.yaml YNL
  codegen
--

commit 0cffbc5d23a43ee8b8da27508527270aab75aba6
Author: Chuck Lever <cel@kernel.org>

handshake: Add tags to "done" downcall

This commit adds the HANDSHAKE_A_DONE_TAG attribute and
HANDSHAKE_SESSION_TAG_MAX_LEN constant to the handshake Generic Netlink
specification, uAPI header, and done command policy.

> diff --git a/Documentation/netlink/specs/handshake.yaml b/Documentation/n=
etlink/specs/handshake.yaml
> index 0498ada2dd97a..17521b159e893 100644
> --- a/Documentation/netlink/specs/handshake.yaml
> +++ b/Documentation/netlink/specs/handshake.yaml

[ ... ]

> @@ -96,6 +100,16 @@ attribute-sets:
>          name: remote-auth
>          type: s32
>          multi-attr: true
> +      -
> +        name: tag
> +        type: string
> +        doc: >-
> +          A tag the handshake agent assigns to this handshake. The
> +          payload may omit the trailing NUL. An embedded NUL is
> +          rejected.
> +        checks:
> +          max-len: session-tag-max-len
> +        multi-attr: true

[Severity: Medium]
Should the tag attribute require NUL-terminated strings instead of allowing
unterminated payloads?

handshake.yaml uses protocol: genetlink, where type: string attributes must
be NUL-terminated and Documentation/netlink/genetlink.yaml forbids
unterminated-ok under checks.

tools/net/ynl/ynl-regen.sh emits NLA_STRING here only because TypeMultiAttr
in tools/net/ynl/pyynl/ynl_gen_c.py overrides _attr_policy() without
overriding attr_policy().

Once that is fixed, regenerating net/handshake/genl.c will silently switch
HANDSHAKE_A_DONE_TAG to NLA_NUL_STRING, causing validate_nla() to reject
unterminated payloads with -EINVAL and break userspace agents that follow
this documentation.

Fixing TypeMultiAttr.attr_policy() first, regenerating net/handshake/genl.c
with NLA_NUL_STRING, and requiring NUL-terminated tags here would avoid
locking in that uAPI conflict.

[ ... ]

> diff --git a/net/handshake/genl.c b/net/handshake/genl.c
> index 26e3efec64ca7..7150b32a54c45 100644
> --- a/net/handshake/genl.c
> +++ b/net/handshake/genl.c
> @@ -18,10 +18,11 @@ static const struct nla_policy handshake_accept_nl_po=
licy[HANDSHAKE_A_ACCEPT_HAN
>  };
> =20
>  /* HANDSHAKE_CMD_DONE - do */
> -static const struct nla_policy handshake_done_nl_policy[HANDSHAKE_A_DONE=
_REMOTE_AUTH + 1] =3D {
> +static const struct nla_policy handshake_done_nl_policy[HANDSHAKE_A_DONE=
_TAG + 1] =3D {
>  	[HANDSHAKE_A_DONE_STATUS] =3D NLA_POLICY_MAX(NLA_U32, MAX_ERRNO),
>  	[HANDSHAKE_A_DONE_SOCKFD] =3D { .type =3D NLA_S32, },
>  	[HANDSHAKE_A_DONE_REMOTE_AUTH] =3D { .type =3D NLA_S32, },
> +	[HANDSHAKE_A_DONE_TAG] =3D { .type =3D NLA_STRING, .len =3D HANDSHAKE_S=
ESSION_TAG_MAX_LEN, },
>  };

[Severity: Low]
Does setting HANDSHAKE_A_DONE_TAG to NLA_STRING here diverge from
handshake.yaml's string policy?

net/handshake/genl.c is auto-generated from handshake.yaml, and
TypeString.attr_policy() selects NLA_NUL_STRING unless unterminated-ok is
set.  Using NLA_STRING conflicts with that policy and the convention that
modern genetlink strings are NUL-terminated.

Using NLA_NUL_STRING here instead avoids a policy mismatch with
handshake.yaml and prevents a future regeneration from changing kernel
validation for userspace agents.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-tls-sessio=
n-tags-v4-0-849356f6c73c@kernel.org?part=3D1

