Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A061C606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 23:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dQf2+TCk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLlShAYu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=02awJBoiAwMW6JyNjeiR0d7QnTZFWTePTjZvNh0ZvGU=; b=dQf2+TCkql7cUt
	Ri4zEOX946Kv6bmbGHD606czxhLpoQ6zYuMv0aobeb1sI/evBghV+/vEUXHuuhDDRoEVR77PP+TGp
	2pbEEnzezjqVY3VC61TMnH64NTfOHJ/Xhy7E+aVNp8L5IcElqjlXt9Vchzc/ZMb9qvNYJXnbzewBb
	R1jvyFO4+ifczty1YuRWzms+xIHwUmtKSjLZianA6RtvZXxer0UCtj/dwhvh+AurJ1A7GwKQF/Jfd
	T/vHG9pNiRZ5QVpliQ5Sd5i53UmuNgcDpvCCOLGOSC0YAJenSqByuCfvcXunHpm9ru5advHbvArdP
	cf6ae147byHlkvlh2Qiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhF67-0000000GpCA-0oJm;
	Fri, 25 Dec 2026 23:53:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhF65-0000000GpBw-33h4
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 23:53:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0D5156014B;
	Fri, 25 Dec 2026 23:53:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7FEB1F000D9;
	Fri, 25 Dec 2026 23:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798242795;
	bh=02awJBoiAwMW6JyNjeiR0d7QnTZFWTePTjZvNh0ZvGU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NLlShAYuX6x+b3i2L2jEMemZaJ+2mY43nDm4LEvZCdgrsPafxG3I9WSP0YfOuUBOt
	 7Flgw4oYSsfbW6b1beIR6bdYnENrymvQPMIzM12HQv/rtElRbAIg5Lpd3j2l5TamzF
	 YuDZfq/x2i/unUlymyvEUZY5BUtq+q5C1dsoUtxfjhLEjYGHIAM0Yu6Z5OEn0MJBgE
	 rd9DniU52wcQzOiwfVwESQSJm57h3LSH98mao5DSxT7lpyJTCeQWC4CfC7gRMnaOrY
	 YKx5mOuq2uHa3Rx714VnmuYq8WJdgkDCqftDAGntDRnrNDmhshPftjp1GT9yR9Yxng
	 Us8io7z0U4odw==
Message-ID: <sashiko-outbox-288541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] nvmet: support offsets in fixed-size controller
 log pages
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261225234150.77636-2-bugs@stellman-greene.com>
References: <20261225234150.77636-1-bugs@stellman-greene.com>
 <20261225234150.77636-2-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:53:15 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] nvmet: off-by-one lpo <=3D len check in
  nvmet_check_log_page_offset()
- [Medium] nvmet: PR log offset reads fail short transfers or drop
  popped entry prefix
- [Medium] nvmet: redundant full-SGL zeroing under log_mgr->lock in PR
  get log page
- [Low] nvmet: unparenthesized pointer arithmetic in
  nvmet_copy_log_segment()
--

commit cc049ce3a287aaa765506a5ebfa4d5e8927897da
Author: Andrew Stellman <astellman@stellman-greene.com>

nvmet: support offsets in fixed-size controller log pages

This commit adds helpers to validate the Get Log Page offset and copy
only the requested slice of a fixed-size controller log page into the
host SGL, and updates the fixed-size log page handlers to use them.

> diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-=
cmd.c
> index e0be6eb0fa044..3285c48280189 100644
> --- a/drivers/nvme/target/admin-cmd.c
> +++ b/drivers/nvme/target/admin-cmd.c
> @@ -167,9 +167,52 @@ u64 nvmet_get_log_page_offset(struct nvme_command *c=
md)
>  	return le64_to_cpu(cmd->get_log_page.lpo);
>  }
> =20
> +u16 nvmet_check_log_page_offset(struct nvmet_req *req, size_t len)
> +{
> +	u64 lpo =3D nvmet_get_log_page_offset(req->cmd);
> +
> +	if (lpo <=3D len && !(lpo & 3))
> +		return NVME_SC_SUCCESS;
> +
> +	req->error_loc =3D offsetof(struct nvme_get_log_page_command, lpo);
> +	return NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
> +}

[Severity: Medium]
Should this check be lpo < len rather than lpo <=3D len?

A log page of size len only covers byte offsets 0 through len - 1, so an
offset equal to len should fail with NVME_SC_INVALID_FIELD |
NVME_STATUS_DNR instead of returning an all-zero buffer.

In nvmet_execute_get_log_page_resv(), accepting lpo =3D=3D sizeof(log) also
causes kfifo_get() to dequeue and permanently drop a pending reservation
notification entry while returning zeroes.

> +
> +static u16 nvmet_copy_log_segment(struct nvmet_req *req, const void *buf,
> +				  size_t pos, size_t len)
> +{
> +	u64 lpo =3D nvmet_get_log_page_offset(req->cmd);
> +	u64 start =3D max_t(u64, pos, lpo);
> +	size_t off, count;
> +
> +	if (start - pos >=3D len || start - lpo >=3D req->transfer_len)
> +		return NVME_SC_SUCCESS;
> +
> +	off =3D start - lpo;
> +	count =3D min(len - (start - pos), req->transfer_len - off);
> +	return nvmet_copy_to_sgl(req, off, (const u8 *)buf + start - pos, count=
);
> +}

[Severity: Low]
Should (start - pos) be parenthesized in (const u8 *)buf + start - pos?

Left-to-right associativity evaluates ((const u8 *)buf + start) - pos,
forming an out-of-bounds intermediate pointer whenever pos exceeds the
size of buf, as in commit "nvmet: support offsets in Error and ANA log
pages".  Writing (const u8 *)buf + (start - pos) keeps it in bounds.

[ ... ]

> diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
> index fb0b9dc770376..20f9174e62de9 100644
> --- a/drivers/nvme/target/pr.c
> +++ b/drivers/nvme/target/pr.c
> @@ -102,6 +102,12 @@ void nvmet_execute_get_log_page_resv(struct nvmet_re=
q *req)
>  	if (!nvmet_check_data_len_lte(req, sizeof(log)))
>  		return;
> =20
> +	status =3D nvmet_check_log_page_offset(req, sizeof(log));
> +	if (status) {
> +		nvmet_req_complete(req, status);
> +		return;
> +	}
> +
>  	status =3D nvmet_zero_sgl(req, 0, req->transfer_len);
>  	if (status) {
>  		nvmet_req_complete(req, status);

[Severity: Medium]
Does allowing non-zero offsets here permanently drop unread fields from a
popped reservation notification entry?

With 0 < lpo < sizeof(log) and transfer_len >=3D sizeof(log), kfifo_get()
removes the entry from log_mgr->log_queue and adjusts log_mgr->lost_count
before nvmet_copy_log_to_sgl() discards bytes [0, lpo).  If pop-on-read
semantics prevent chunked reads, non-zero offsets should be rejected.

Also, keeping nvmet_check_data_len_lte(req, sizeof(log)) before
nvmet_check_log_page_offset() rejects offset reads sized to
sizeof(log) - lpo and masks invalid lpo values with a dptr error on short
transfers.

> @@ -137,7 +143,7 @@ void nvmet_execute_get_log_page_resv(struct nvmet_req=
 *req)
>  	log.nr_pages =3D kfifo_len(&log_mgr->log_queue);
> =20
>  out:
> -	status =3D nvmet_copy_to_sgl(req, 0, &log, sizeof(log));
> +	status =3D nvmet_copy_log_to_sgl(req, &log, sizeof(log));
>  	mutex_unlock(&log_mgr->lock);
>  	nvmet_req_complete(req, status);
>  }

[Severity: Medium]
Does calling nvmet_copy_log_to_sgl() here zero the entire SGL a second
time while holding log_mgr->lock?

This function already checks the offset and zeroes req->transfer_len
before taking log_mgr->lock, and nvmet_copy_log_to_sgl() repeats both.

Because req->transfer_len can reach 4 MiB over TCP, a second full-SGL
zeroing pass under log_mgr->lock stalls nvmet_pr_resv_released(), which
takes ctrl->pr_log_mgr.lock while holding subsys->lock.  Since log is on
the stack, log_mgr->lock can be dropped before copying without re-zeroing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225234150.7763=
6-1-bugs@stellman-greene.com?part=3D1

