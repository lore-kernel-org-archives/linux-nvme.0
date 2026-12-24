Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B257F606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MRdEFdsB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXEghB9Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xFkYqYUxlLXTm5jRtxoYkiDRwVbREhC3Qpc5rGFeUUU=; b=MRdEFdsBdY+66g
	LqupRwkv4+4EcEnEFS07M3i9ypWTbj+TE31FZW1eFUa9a7g2VednAVvdK6MU/S588rFM0G8Xi8CkW
	7HqQXT3Bg1/juzUUtkAGLo45N4f44IGV9cK9D2zrfQxVLXuPeNs0LXT+stcUQeZ22S0Uxy/mkRKjE
	8SUNpER0fUOz/rApowsmuDnlFZCPrUP7dlmPKHfXsEHQbbmE9ffd0/XHCI5DMUX4N9Cn9HToW7zvI
	byXORKiTWo/AxOAXOlhEUTSqPDBpQgLDVX6JOI+ffYNu7Bl1PWT9uW3nxnpNDtOWYLs9DNUT4ZeGT
	IvXdDAQKwuA3a5Lp8fcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgacB-0000000ETwP-3H8M;
	Thu, 24 Dec 2026 04:39:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgacA-0000000ETwF-2PTK
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:39:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E8057413A2;
	Thu, 24 Dec 2026 04:39:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B87B41F000D9;
	Thu, 24 Dec 2026 04:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087181;
	bh=xFkYqYUxlLXTm5jRtxoYkiDRwVbREhC3Qpc5rGFeUUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kXEghB9Z2duxR++AbThjJGL0pdG3sdXOBl6sWBEBOcVu8uMivweJ+Ykcoi2nwuhHd
	 m2CcU4ks+/ueQGnzKp1xwHpjUKUVyfUVnfaPcvj2+DxkIaZf8yl7UF5IRDmh6pJCw7
	 7U/m05WzC/Uh+xbybGRpLliUUBMXUJVv39b0X8ypl1JgG91yM8XzIYWOw8n75Y/6tf
	 u8WzPNDQAnhbDtIZx/OfsRd7JLPyXjcN0yycXaBOvFF3Cr2WCjqU7h0rlvDtfiNj+K
	 Y3kk6uMZ6LiMQNQ63V28rlmfzJVyIMFep8mQ+g/3/GH2VtsSguh/qZAAE6ST+Eqym9
	 SLWHxe8TAOW+w==
Message-ID: <sashiko-outbox-286869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 17/17] nvme: Add support for CQT to nvme host
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-18-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-18-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:39:41 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvme: flush_delayed_work() in stop_ctrl() bypasses CQT recovery
  delay
- [High] nvme-fc: missing fencing_work/fenced_work cancel on delete
  causes UAF
- [Medium] nvme: nvme_fence_timeout_ms() returns CQT timeout when kato
  is zero
- [Medium] nvme: 32-bit overflow in nvme_fence_timeout_ms() and
  msecs_to_jiffies()
--

commit 0549793f8a0aee2f2723001c7dd9ed10216a9d7a
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvme: Add support for CQT to nvme host

This commit reads CQT (Command Quiesce Time) from the Identify Controller
response, exposes it via sysfs, and includes it in nvme_fence_timeout_ms().
It also adds a fenced_work delayed work item to the fc, rdma, and tcp
transports to perform time-based recovery when CCR fails and CQT is
supported.

> diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> index e2174eb45607b..67ab33cbdb327 100644
> --- a/drivers/nvme/host/fc.c
> +++ b/drivers/nvme/host/fc.c

[ ... ]

> @@ -1884,6 +1885,19 @@ __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl =
*ctrl,
>  	return ret;
>  }
> =20
> +static void nvme_fc_fenced_work(struct work_struct *work)
> +{
> +	struct nvme_fc_ctrl *fc_ctrl =3D container_of(to_delayed_work(work),
> +					struct nvme_fc_ctrl, fenced_work);
> +	struct nvme_ctrl *ctrl =3D &fc_ctrl->ctrl;
> +
> +	dev_info(ctrl->device, "Time-based recovery finished\n");
> +	nvme_fc_flush_held_requests(fc_ctrl);
> +	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> +	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> +		queue_work(nvme_reset_wq, &fc_ctrl->ioerr_work);
> +}
> +
>  static void nvme_fc_fencing_work(struct work_struct *work)
>  {
>  	struct nvme_fc_ctrl *fc_ctrl =3D
> @@ -1904,9 +1918,22 @@ static void nvme_fc_fencing_work(struct work_struc=
t *work)
>  		__nvme_fc_teardown_association(fc_ctrl);
> =20
>  	rem =3D nvme_fence_ctrl(ctrl);
> -	if (rem)
> -		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> +	if (!rem)
> +		goto done;
> =20
> +	if (!ctrl->cqt) {
> +		dev_info(ctrl->device,
> +			 "CCR failed, CQT not supported, skip time-based recovery\n");
> +		goto done;
> +	}
> +
> +	dev_info(ctrl->device,
> +		 "CCR failed, switch to time-based recovery, timeout =3D %ums\n",
> +		 jiffies_to_msecs(rem));
> +	queue_delayed_work(nvme_wq, &fc_ctrl->fenced_work, rem);
> +	return;
> +
> +done:
>  	nvme_fc_flush_held_requests(fc_ctrl);
>  	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
>  	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))

[Severity: High]
Can nvme_fc_fencing_work() and the newly added fenced_work cause a
use-after-free of fc_ctrl and its tagsets if controller deletion races with
nvme_fc_start_ioerr_recovery()?

Unlike nvme_rdma_delete_ctrl() and nvme_tcp_delete_ctrl(),
nvme_fc_delete_ctrl() does not cancel fencing_work or fenced_work before
removing the tagsets and dropping the controller reference.
nvme_fc_fencing_work() also does not check for NVME_CTRL_FENCING on entry:

CPU0                                CPU1
nvme_fc_ls_disconnect_assoc()
  nvme_fc_start_ioerr_recovery()
    nvme_change_ctrl_state(FENCING)
                                    nvme_delete_ctrl()
                                      nvme_change_ctrl_state(DELETING)
                                      nvme_do_delete_ctrl()
                                        nvme_fc_stop_ctrl()
                                          flush_work(&fencing_work)
                                          flush_delayed_work(&fenced_work)
    queue_work(&fencing_work)
  nvme_fc_ctrl_put()
                                        nvme_fc_delete_ctrl()
                                          nvme_remove_io_tag_set()
                                          nvme_remove_admin_tag_set()
                                        nvme_uninit_ctrl()
                                          ...
                                            kfree(ctrl)
nvme_fc_fencing_work()
  queue_delayed_work(&fenced_work)  <-- use-after-free

Because neither work item holds a kref on fc_ctrl, arming fenced_work leaves
an active timer in freed slab memory, and nvme_fc_flush_held_requests()
dereferences freed ctrl->tagset, ctrl->admin_tagset, and ctrl->admin_q.
Cancelling fencing_work and fenced_work in nvme_fc_delete_ctrl(), guarding
nvme_fc_fencing_work() on NVME_CTRL_FENCING, and synchronizing callers that
can outlive nvme_fc_delete_ctrl() would close this window.

[ ... ]

> @@ -2524,6 +2551,7 @@ static void
>  nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
>  {
>  	flush_work(&to_fc_ctrl(nctrl)->fencing_work);
> +	flush_delayed_work(&to_fc_ctrl(nctrl)->fenced_work);
>  	flush_work(&to_fc_ctrl(nctrl)->ioerr_work);
>  	cancel_delayed_work_sync(&to_fc_ctrl(nctrl)->connect_work);
>  }

[Severity: High]
Does flush_delayed_work() here (and in nvme_rdma_stop_ctrl() and
nvme_tcp_stop_ctrl()) bypass the remaining CQT delay during controller
deletion?

flush_delayed_work() calls timer_delete_sync() and immediately queues
fenced_work rather than waiting for rem to elapse.  If deletion runs while a
controller with CQT support is in NVME_CTRL_FENCING (for example from
nvme_fc_unregister_remoteport() when dev_loss_tmo =3D=3D 0 or via
delete_controller), fenced_work runs immediately and logs "Time-based
recovery finished" prematurely.

In addition, if deletion begins while fencing_work is still inside
nvme_fence_ctrl(), fencing_work does not recheck the controller state before
queueing fenced_work, which flush_delayed_work() then fires with zero delay.
Held inflight requests are cancelled before KATO + CQT has elapsed, allowing
multipath to resubmit writes on another path while the old controller may
still be executing them.

[ ... ]

> diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
> index b27a099ce1155..6ebd697a8618b 100644
> --- a/drivers/nvme/host/nvme.h
> +++ b/drivers/nvme/host/nvme.h

[ ... ]

> @@ -1423,8 +1424,8 @@ static inline bool nvme_multi_css(struct nvme_ctrl =
*ctrl)
>  static inline unsigned long nvme_fence_timeout_ms(struct nvme_ctrl *ctrl)
>  {
>  	if (ctrl->ctratt & NVME_CTRL_ATTR_TBKAS)
> -		return 3 * ctrl->kato * 1000;
> -	return 2 * ctrl->kato * 1000;
> +		return 3 * ctrl->kato * 1000 + ctrl->cqt;
> +	return 2 * ctrl->kato * 1000 + ctrl->cqt;
>  }
> =20
>  #endif /* _NVME_H */

[Severity: Medium]
Should nvme_fence_timeout_ms() return 0 when ctrl->kato is 0?

When Keep Alive is disabled (for example via NVME_FEAT_KATO Set Features
passthrough with cdw11 =3D=3D 0 in nvme_update_keep_alive()), adding ctrl->=
cqt
unconditionally turns a 0 fence timeout into ctrl->cqt ms.
nvme_issue_wait_ccr() then computes tmo as min_t(unsigned long,
secs_to_jiffies(ictrl->kato), deadline - now) =3D=3D 0, causing every CCR a=
ttempt
to time out immediately with -ETIMEDOUT, after which the transports schedule
fenced_work for up to 65.5 seconds even though Keep Alive is disabled and
the target will not detect communication loss via KATO to trigger CQT.

[Severity: Medium]
Can this arithmetic overflow 32-bit unsigned int when ctrl->kato is large?

Although nvme_fence_timeout_ms() returns unsigned long, ctrl->kato is
unsigned int and ctrl->cqt is u16, so 3 * ctrl->kato * 1000 + ctrl->cqt is
evaluated in 32-bit unsigned int arithmetic.  Since nvmf_parse_options() and
nvme_update_keep_alive() accept large ctrl->kato values, a large KATO plus
ctrl->cqt (for instance kato =3D 1431655 with TBKAS and cqt =3D 2296) wraps=
 to
0 ms and bypasses CCR and time-based recovery.

Even if widened to unsigned long, nvme_fence_ctrl() passes timeout to
msecs_to_jiffies(), which narrows to unsigned int and returns
MAX_JIFFY_OFFSET whenever (int)m < 0 (timeout >=3D 2^31 ms).  When CCR fails
to find a source controller, fenced_work is then queued with a
MAX_JIFFY_OFFSET delay, stalling time-based recovery indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D17

