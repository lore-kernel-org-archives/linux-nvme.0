Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C77606A325
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 14:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4vyAeJb0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwgJD1Yu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1m052lF6wkERfY7AFmgb+vm5Y/qHofg144dtpkFq2gY=; b=4vyAeJb0vz3QG1
	lq0MWHDTqLZTm+XAUlW8FpsHIPvJ45Yb1T3tCzh5jjLPX9XMDq92BYtld+1oDjbYKezPpF2ffxTq5
	PvNOam/zX8mMvlsMtjtSA2SSmUjj4hHEvjxme1+XlmOaQXHZJx5FIWPAEX++Fv1N6tlOUkeFcQPQ9
	9aQ1v5ptngYx6Mn6bgLmHqrmK+Tmn4TNzmThddJhjWnYyjHYnT81J3mQTEIjAYnOAAuAy/oteB8wy
	i3cia1beb+l/UTxUst5TSgNWsPBQL7JH66L6fALb/G/b8SjFmiP5SUO055cKtrC+LXUXaJPgzQm+t
	txPsIb1CihjbHYLAwQ6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOPL-00000003CIl-0RPT;
	Sat, 12 Dec 2026 14:49:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOPG-00000003CFy-20UP
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 14:49:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A445F61B44
	for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 14:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23A8D1F01562;
	Sat, 12 Dec 2026 14:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086941;
	bh=1m052lF6wkERfY7AFmgb+vm5Y/qHofg144dtpkFq2gY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KwgJD1Yurw3wc2vxrCjaa0o28ZoXMbuHrtgCDE2X+HgWnE+RiTCcQ6nk2MAAgFQud
	 K+AL/s2wyaXETKoQ+wHoJkXRRfuqlFtfX3bG1io9ktWAXEDCwFAmH16ybRFjJBMv96
	 J3m/TtzrSDWY6s4WgVtg2AmF+gO1KZSQ7FWl9ifzjvwZiWL8P8tokOJAmBXNE9LbMy
	 a8x5uvpeM1Wc2yAVjugq4Ca1eDXnsoAO0YPObI0U0uSxROJfUc73rLoMCPpMfTF2lE
	 hLrQvfKxa71KLObTTKi7s07eKe2RAD0uaYhnvsu0F+1a3ZQSXi2/5Bpu+nFyuI4AM3
	 k5x5pSH2VzOXQ==
Message-ID: <sashiko-outbox-265664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 05/10] handshake: Pick up session tags
 passed during the DONE downcall
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, "Jeff
 Layton" <jlayton@kernel.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-5-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261211-tls-session-tags-v4-5-849356f6c73c@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:49:00 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] handshake: stale extack bad_attr and duplicate trace on DONE
  EBUSY
--

commit 26ebb5dd1944c14eb98695cdb6c850c3f526b6c6
Author: Chuck Lever <cel@kernel.org>

handshake: Pick up session tags passed during the DONE downcall

This commit collects session tags from the HANDSHAKE_CMD_DONE netlink
downcall into a stringset and delivers them to handshake consumers through
their completion callback.

> diff --git a/net/handshake/netlink.c b/net/handshake/netlink.c
> index 73b8314d9010c..b03e33f97e60d 100644
> --- a/net/handshake/netlink.c
> +++ b/net/handshake/netlink.c

[ ... ]

> @@ -158,10 +241,33 @@ int handshake_nl_done_doit(struct sk_buff *skb, str=
uct genl_info *info)
>  	status =3D -EIO;
>  	if (info->attrs[HANDSHAKE_A_DONE_STATUS])
>  		status =3D -(int)nla_get_u32(info->attrs[HANDSHAKE_A_DONE_STATUS]);
> +	err =3D 0;
> +	if (!status) {
> +		int ret =3D handshake_get_sessiontags(&tags, info);
> +
> +		/*
> +		 * A malformed tag casts doubt on the rest of the
> +		 * agent's tag set, so the consumer sees a failed
> +		 * handshake.
> +		 */
> +		if (ret < 0) {
> +			err =3D ret;
> +			trace_handshake_cmd_done_err(net, req, sock->sk, err);
> +			status =3D -EIO;
> +		}
> +	}
> =20
> -	handshake_complete(req, status, info);
> +	if (!handshake_try_complete(req)) {
> +		trace_handshake_cmd_done_err(net, req, sock->sk, -EBUSY);
> +		stringset_destroy(&tags);
> +		sockfd_put(sock);
> +		return -EBUSY;
> +	}

[Severity: Low]
Does this -EBUSY path leave info->extack->bad_attr set and emit a duplicate
trace_handshake_cmd_done_err() event?

When tlshd retries a rejected downcall carrying a malformed
HANDSHAKE_A_DONE_TAG, handshake_get_sessiontags() sets
info->extack->bad_attr via NL_SET_BAD_ATTR() before
handshake_try_complete() fails.

netlink_ack_tlv_fill() then attaches NLMSGERR_ATTR_OFFS pointing at the
tag attribute to the -EBUSY reply, and tracing records both -EINVAL and
-EBUSY for the same downcall.

Clearing info->extack->bad_attr on the -EBUSY path and deferring the
-EINVAL trace_handshake_cmd_done_err() until after handshake_try_complete()
succeeds would keep both consistent with the returned errno.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-tls-sessio=
n-tags-v4-0-849356f6c73c@kernel.org?part=3D5

