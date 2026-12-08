Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1BB606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 13:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=okjowEgA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuRlP9kq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vAAPbW0JyS9hbPMzhww6EyHXaoSoYyexlis8uFYI2Jo=; b=okjowEgAlW3Zal
	dLRgdDRFvo5fi74g+YMbsaaBKEFeOnMPiPiOcIQaVlCud5EHJ7N9JAtg0FY6Y+Jw4JlY1RSaFi+z1
	4cQnaEiSrNzKnJLFWP2imirbOaLO5DD2phNbCRLVvSAGItNL6RKddd5VmLkweH0f3lErMrgKkI4Rx
	2IxMh7WvXU4pDmUG75rba9SjZHXh9D4NKXkXyXdVS7bavM9VFmPMiGeICvKwfKMY41cIE+ZHdqJim
	KH/FDUJIplZtq1A9hPm5NsNQlmgW50+5qhp2MgL7/vUVSl2o6yzqscOpmIzYP8293uM59spJeOe9Q
	rAB6AcJyOjhXrNwLF04g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaur7-000000092Rp-32N4;
	Tue, 08 Dec 2026 13:03:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaur6-000000092Re-1Xhz
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 13:03:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F0C660A4D;
	Tue,  8 Dec 2026 13:03:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59D7A1F00936;
	Tue,  8 Dec 2026 13:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735019;
	bh=vAAPbW0JyS9hbPMzhww6EyHXaoSoYyexlis8uFYI2Jo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iuRlP9kq5Bk65Aw3rbWPbu7zDsMKgSF2AnoePva3lbLrLrREBXyL58nyaCdoihcEi
	 bdClRuV/UM98m1jNlXEBNorj27izME1+OofbP7DoI0hSFEn/58cB1lKLs/mztAYjsF
	 9U/vLRjIolBfc/arjXHhqZUs1pQpBJji18obYUMiMEvM5R4GW2VbYXkaGX4RYWrIQ+
	 29uMiFVgjFjZCoRcphjSKY9rYcg9HXKcaiIGuEuEoROFEKViIktc2SCv3976dsm/Kh
	 8hktPYFPsRumN0dhDl/74MdSRrhDEeSUeKN4TCsAlanPjPxRlZRQ9vBYr5v4BtjYjC
	 DY4/JaWMP5qEw==
Message-ID: <sashiko-outbox-256565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] nvme: add a tracepoint for ANA state changes
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261208125053.1211945-4-kanie@linux.alibaba.com>
References: <20261208125053.1211945-1-kanie@linux.alibaba.com>
 <20261208125053.1211945-4-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:03:36 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] nvme: build failure in nvme_ana_state tracepoint when
  CONFIG_NVME_MULTIPATH=3Dn
- [Medium] nvme: missing TRACE_DEFINE_ENUM() for enum nvme_ana_state in
  trace.h
--

commit 84c22af268673254424140f9421c3f02f196f2bb
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: add a tracepoint for ANA state changes

This commit adds a nvme_ana_state tracepoint and emits it from
nvme_update_ns_ana_state() whenever a namespace path changes its ANA state.

> diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
> index e4f2620808a8f..bd3d2bd2b799d 100644
> --- a/drivers/nvme/host/trace.h
> +++ b/drivers/nvme/host/trace.h
> @@ -211,6 +211,47 @@ TRACE_EVENT(nvme_failover,
>  		__entry->retries, __entry->flags, __entry->status)
>  );
> =20
> +#define ana_state_name(state) { state, #state }
> +
> +TRACE_EVENT(nvme_ana_state,
> +	TP_PROTO(struct nvme_ns *ns, enum nvme_ana_state old_state,
> +		 enum nvme_ana_state new_state),
> +	TP_ARGS(ns, old_state, new_state),
> +	TP_STRUCT__entry(
> +		__array(char, disk, DISK_NAME_LEN)
> +		__field(int, ctrl_id)
> +		__field(u32, nsid)
> +		__field(u32, grpid)
> +		__field(enum nvme_ana_state, old_state)
> +		__field(enum nvme_ana_state, new_state)
> +	),
> +	TP_fast_assign(
> +		__entry->ctrl_id =3D ns->ctrl->instance;
> +		__entry->nsid =3D ns->head->ns_id;
> +		__entry->grpid =3D ns->ana_grpid;

[Severity: High]
Does this break the build when CONFIG_NVME_MULTIPATH is disabled?

struct nvme_ns only defines ana_grpid under CONFIG_NVME_MULTIPATH, while
drivers/nvme/host/core.c defines CREATE_TRACE_POINTS and includes trace.h
unconditionally.  With CONFIG_TRACEPOINTS=3Dy and CONFIG_NVME_MULTIPATH=3Dn,
expanding TP_fast_assign fails to compile.

Guarding this tracepoint with CONFIG_NVME_MULTIPATH would fix the build
and avoid registering an unused event.

[ ... ]

> +	TP_printk("nvme%d: %snsid=3D%u, grpid=3D%u, %s -> %s",
> +		__entry->ctrl_id, __print_disk_name(__entry->disk),
> +		__entry->nsid, __entry->grpid,
> +		__print_symbolic(__entry->old_state,
> +				 ana_state_name(NVME_ANA_OPTIMIZED),
> +				 ana_state_name(NVME_ANA_NONOPTIMIZED),
> +				 ana_state_name(NVME_ANA_INACCESSIBLE),
> +				 ana_state_name(NVME_ANA_PERSISTENT_LOSS),
> +				 ana_state_name(NVME_ANA_CHANGE)),
> +		__print_symbolic(__entry->new_state,
> +				 ana_state_name(NVME_ANA_OPTIMIZED),
> +				 ana_state_name(NVME_ANA_NONOPTIMIZED),
> +				 ana_state_name(NVME_ANA_INACCESSIBLE),
> +				 ana_state_name(NVME_ANA_PERSISTENT_LOSS),
> +				 ana_state_name(NVME_ANA_CHANGE)))
> +);

[Severity: Medium]
Should the enum nvme_ana_state values be registered with
TRACE_DEFINE_ENUM()?

Because NVME_ANA_* are C enumerators rather than preprocessor macros, the
event format file keeps the raw enum names instead of their numeric values.
Userspace tools such as perf and trace-cmd then cannot decode old_state and
new_state into symbolic names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208125053.1211=
945-1-kanie@linux.alibaba.com?part=3D3

