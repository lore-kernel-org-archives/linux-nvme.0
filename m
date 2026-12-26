Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20224606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 18:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=faLhAJ8G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=StfkF9Jg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CWIv/tk2UTIeFnvk73+jDmynI3sZvoTlqQAGvMkebLI=; b=faLhAJ8Ga3dKKl
	QYvuPQuHdADfkqp3y0BGCsotK9xzLq3EzIPdQoFrFqz684uXK8WBbQCvWw+hrTJwaQRDEUQ5OEf0I
	pdXS7+pic2xR/OLNyXoXix5JP8wjzPFLWGqDbVLFS1JVavrRcJmhs8gM64s2V/viN1irAYTRdV93v
	VAT1oIv2YmwaeELEE+kVeDNdqurzRUnG85s6GHfmT3GhfTEto5I9U+e9fs4MiNm0eprF890aQRq6Y
	naaf1Oea3ZeJOBiceVfXttCt706T3gI28sAw8M75IHSwvp0MKd42wnBsZbUOw+nKNLF3NtNqFVnki
	HFY6Zk6sZrk2xyEUgo/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWuI-000000006FK-0SRl;
	Sat, 26 Dec 2026 18:54:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWuG-000000006FE-1XRx
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 18:54:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 77B2D60E89;
	Sat, 26 Dec 2026 18:54:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8AE1F000D9;
	Sat, 26 Dec 2026 18:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798311255;
	bh=CWIv/tk2UTIeFnvk73+jDmynI3sZvoTlqQAGvMkebLI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=StfkF9Jg6ZaWNL39jpE4sI0GizDY8RUvr83eIiaUg1C19QfbPcrlLAYtZJrVKTjrr
	 a6AI4eIiNlHrwaovUhBSi3TfvMdmgmVqxlK6EVrWGSQUvWly8uy7YU9F764ietgRM1
	 yWFaFWzQHduClf4twEMHx5BsNaPoq70XHBcOkRVU7T9nITsGQqJ6533KxQTkeHfotH
	 Y+BxLi/TI8r//NhGC25bFi2bEnuoRnmpTzMQRODSx9mPTbZ/fJhzeMco5IAFftTrof
	 5wa1r8tWTBXiqQgf+zEQduKkAMO9kbU4tAi0SzC1XvT8nFQ8XWG6VL4Haxqsg8AdMb
	 tOSPtbWAVO92Q==
Message-ID: <sashiko-outbox-289190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-fc: fix use-after-free of the controller in
 nvme_fc_fcpio_done()
To: "Soumyadip Saha" <soumyadipsaha1990@gmail.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261226183644.36697-1-soumyadipsaha1990@gmail.com>
References: <20261226183644.36697-1-soumyadipsaha1990@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 18:54:14 +0000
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
- [High] nvme-fc: incomplete UAF fix in nvme_fc_fcpio_done() leaves
  check_error unsafe
--

commit beea02a57caa9d6c16a3ea13bf75a15b89b2bb6d
Author: Soumyadip Saha <soumyadipsaha1990@gmail.com>

nvme-fc: fix use-after-free of the controller in nvme_fc_fcpio_done()

This commit changes __nvme_fc_fcpop_chk_teardowns() to report whether an op
was aborted by association teardown and clears terminate_assoc in
nvme_fc_fcpio_done() for such ops so check_error does not touch ctrl after
dropping its reference.

> diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> index f9e25261d408e..774f29b43c8c5 100644
> --- a/drivers/nvme/host/fc.c
> +++ b/drivers/nvme/host/fc.c

[ ... ]

> @@ -2038,14 +2046,16 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
>  done:
>  	if (op->flags & FCOP_FLAGS_AEN) {
>  		nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
> -		__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> +		if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
> +			terminate_assoc =3D false;
>  		atomic_set(&op->state, FCPOP_STATE_IDLE);
>  		op->flags =3D FCOP_FLAGS_AEN;	/* clear other flags */
>  		nvme_fc_ctrl_put(ctrl);
>  		goto check_error;
>  	}
> =20
> -	__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> +	if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
> +		terminate_assoc =3D false;
>  	if (!nvme_try_complete_req(rq, status, result))
>  		nvme_fc_complete_rq(rq);

[Severity: High]
Does this still leave a use-after-free of ctrl at check_error when an op
completes with a transport error during controller deletion?

__nvme_fc_fcpop_chk_teardowns() only returns true when opstate is
FCPOP_STATE_ABORTED and FCOP_FLAGS_TERMIO is set.  If an op fails with a
non-zero freq->status (or a bad ERSP IU), nvme_fc_fcpio_done() swaps
op->state to FCPOP_STATE_COMPLETE before __nvme_fc_abort_op() runs, so
nvme_fc_delete_association() does not track it in ctrl->iocnt and
terminate_assoc stays true.

CPU0 (delete)                       CPU1 (fcpio_done)
                                    nvme_fc_fcpio_done()
                                      atomic_xchg(&op->state, COMPLETE)
                                      /* freq->status !=3D 0 */
nvme_fc_delete_ctrl()
  nvme_fc_delete_association()
    __nvme_fc_abort_op() /* skips */
  cancel_work_sync(&ctrl->ioerr_work)
                                      nvme_fc_ctrl_put(ctrl)
  nvme_uninit_ctrl()
  nvme_put_ctrl() -> kfree(ctrl)
                                    check_error:
                                      nvme_ctrl_state(&ctrl->ctrl)
                                        <-- use-after-free

The same happens for ops aborted by nvme_fc_error_recovery() while in
NVME_CTRL_CONNECTING (where FCCTRL_TERMIO is not set) and for the
nvme_fc_timeout() aborts noted below the tear-off line.

Even when ctrl is not yet freed at check_error, the state check only
excludes NVME_CTRL_RESETTING, so NVME_CTRL_DELETING still queues
ctrl->ioerr_work after cancel_work_sync(&ctrl->ioerr_work) has returned and
lets nvme_fc_ctrl_ioerr_work() run on a freed ctrl.

Would it be safer to check the controller state and queue ctrl->ioerr_work
(restricted to NVME_CTRL_LIVE and NVME_CTRL_CONNECTING) before completing
the request and dropping the op's ctrl reference?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226183644.3669=
7-1-soumyadipsaha1990@gmail.com?part=3D1

