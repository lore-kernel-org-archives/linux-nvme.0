Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1867D606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 14:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gVjfyGtX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCVHwG+k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zxDmdv7WSZWY2z6R+kcInVwwnseRmQUQemhFh8Og/kM=; b=gVjfyGtXnjGyTh
	Kj9KQ2Ni1bxLX1HlDQaPTnwFr8YSjEO4cImqcXfUCOd6ywbxsEY6EjqVjp/PzXFLWBpy+NMn6V1kz
	9RJLcMr+mFB9DkDsm1BLEoNVVrxrF7v3VmQLD6Pdf7vjJzNgviJjMfmmXAzZlwoiiCiYZa2nde+h1
	/kEQtbyYCjOJUs7evPjKF72+f4+8y1NTB7fKpbCoQ3X3tbXSxDDjEiW606nQIyuoZMQz/6N+7fFy2
	+C2013gKkSqcnvBVzJQy+zqUkj38IQxV3mzX+URvmylouEu6rC865wjXzH7pnGse2wF2krF7NM93V
	g0axzzcOC8DFkRRba+Kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOPL-00000003CJ7-2D9g;
	Sat, 12 Dec 2026 14:49:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOPH-00000003CG9-0ast
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 14:49:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E211B4398B
	for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 14:49:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935531F00936;
	Sat, 12 Dec 2026 14:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086942;
	bh=zxDmdv7WSZWY2z6R+kcInVwwnseRmQUQemhFh8Og/kM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mCVHwG+kfK6/4msLRnjplDbFiJw8RQs/kT50uXyUL2Feq9r9RGyh2gMwezNpnMYvg
	 I+X7yPkw5bCN+8e5BlTVtCLJyhyYlG7gCrQbeia4rxu0aebb0cOaLJ3apv+RPirvtt
	 zigUox79UFgbZgr9JdjAA8Cx99kubSK+aLb4NFHQMp2KTqP2YpQJm3CgtJ6uuGhXOE
	 3S0EmItccXZ8RCvlYA8Ep0nx5Y3hsiAiLJxZnOXaS7TsHNB94WtRmgQSzSPLwTICiQ
	 r5q6sdcOQb25i+m7hlPVN2ApgVnjWyPudyD/r08JPr7qEBE+yLV3s/GdR19rqUJi7r
	 mZW+izhmX5nuA==
Message-ID: <sashiko-outbox-265668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 09/10] NFSD: Implement export tagging
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, "Jeff
 Layton" <jlayton@kernel.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-9-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261211-tls-session-tags-v4-9-849356f6c73c@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:49:02 +0000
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
- [Medium] nfsd: missing acquire barrier on CACHE_VALID in
  svc_export_show()
- [Low] nfsd: tags_parse() accesses internal stringset field
  ss_finalized
--

commit cc3ac6e2b9900991d13646d13ea65d515dae7991
Author: Chuck Lever <cel@kernel.org>

NFSD: Implement export tagging

This commit adds an allow_tags export option so NFSD can restrict mTLS
exports to sessions carrying at least one matching handshake tag, and
exposes configured tags via /proc/fs/nfsd/exports.

> diff --git a/fs/nfsd/export.c b/fs/nfsd/export.c
> index 80824d7f45e40..a11207d25305e 100644
> --- a/fs/nfsd/export.c
> +++ b/fs/nfsd/export.c

[ ... ]

> @@ -1287,6 +1289,52 @@ static int xprtsec_parse(char **mesg, char *buf, s=
truct svc_export *exp)
>  	return 0;
>  }
> =20
> +static int tags_parse(char **mesg, char *buf, struct stringset *tags)
> +{
> +	unsigned int i, listsize;
> +	int err;
> +
> +	/* more than one allow_tags */
> +	if (tags->ss_finalized)
> +		return -EINVAL;

[Severity: Low]
Can this use !stringset_is_empty(tags) instead of reading the internal
ss_finalized field directly?  Because tags_parse() rejects listsize =3D=3D 0
and aborts parsing on error, any earlier allow_tags clause leaves tags
non-empty, matching the stringset_is_empty() check in check_allow_tags().

[ ... ]

> @@ -1514,6 +1591,7 @@ static int svc_export_show(struct seq_file *m,
>  			}
>  		}
>  		show_secinfo(m, exp);
> +		show_allow_tags(m, &exp->ex_allow_tags);
>  	}
>  	seq_puts(m, ")\n");
>  	return 0;

[Severity: Medium]
Can show_allow_tags() dereference a stale or NULL ss_strings pointer on
weakly-ordered architectures?

When /proc/net/rpc/nfsd.export/content is read via c_show() during an
initial svc_export update, cache_is_valid() skips smp_rmb() if
CACHE_VALID is still clear.  c_show() still calls svc_export_show(),
which tests CACHE_VALID with a plain test_bit():

CPU0                              CPU1
svc_export_parse()                c_show()
  sunrpc_cache_update()             cache_check_rcu() -> cache_is_valid()
    export_update()                   CACHE_VALID clear -> no smp_rmb()
      new->ex_allow_tags =3D ...
    cache_fresh_locked()
      smp_wmb()
      set_bit(CACHE_VALID, ...)
                                    svc_export_show()
                                      test_bit(CACHE_VALID, ...) =3D=3D true
                                      show_allow_tags(&exp->ex_allow_tags)
                                        ss_count > 0, ss_strings =3D=3D NULL
                                        <-- NULL pointer dereference

Without an acquire barrier pairing with cache_fresh_locked()'s smp_wmb(),
CPU1 can see CACHE_VALID set and ss_count > 0 while still seeing
ss_strings =3D=3D NULL in stringset_for_each().  Using
test_bit_acquire(CACHE_VALID, &h->flags) in svc_export_show() fixes this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-tls-sessio=
n-tags-v4-0-849356f6c73c@kernel.org?part=3D9

