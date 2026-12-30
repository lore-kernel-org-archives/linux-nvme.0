Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23CE606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 20:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HetMRJiO;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=eNVRef2t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/QjBY1vk2pP69vA9uWq8vZzDS4oyNGyjTNFpwMelbkI=; b=HetMRJiOvpBuBfGXDk1xzn8Qj7
	Sj5jTpkrjiUoD1SSdO7myYNTVPNa3L87qEE03btV0HDXe3dmr8VJiMYEJmGvWSU15z+ugCCvkXRVP
	exOYL7mlVHLR8wOUA75Fe7umbrh2HIzk/GRxmwMMXKeDpLvntmHtDzddi+VrurZLazaMArxkN+5R4
	fRGbsLTZOeWlcEWW3MXUBkGfReFvE7Q4YEa69fvdqpiFyC3qAJGE2ZZN1SSZJDprxRU43fw+EjIuL
	vUWAJ3qYKvABcKplYmMn/VZO782im4bND6uPis7ySq3MagdOe6pAPchB6zrohWZDL9to6s9MIozUr
	KoG2onLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj01E-00000006Lil-3IpQ;
	Wed, 30 Dec 2026 20:11:32 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj01B-00000006LiM-0I1w
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 20:11:31 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-3282db206d3so12944065eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 12:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798661487; x=1799266287; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QjBY1vk2pP69vA9uWq8vZzDS4oyNGyjTNFpwMelbkI=;
        b=eNVRef2tiKk34NUCBv71z2cLx3Ylc6WEJfNWjyxH3fcpKnmMpj1IWIU84yledgqTIG
         5aEexz3ZXttRd0IzmOUqnINL612YIxv10POV8Um4EM/rQfKgXqf6SmX4lEN4YW44875y
         gkUu9ev8zTSvEUyEHud9CcsEXyOMJ9r8uyn4BHmCC1Pr2+v2gJ9MCtGe/2jqoeO+zTwy
         1JkEyYgMpmRb6r3Z6+FLTRGY7gkqmyUZKXchRpPEwWhG8dRpgLEsveJyDuIUOgDFRNkb
         Tgi1qOjLK8X6hpCjdgHQwCIhtQAp1Q0lAK7ZQmBvT3hRErIZBV5t6MOzeCBsDbwi/ubv
         RQ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661487; x=1799266287;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/QjBY1vk2pP69vA9uWq8vZzDS4oyNGyjTNFpwMelbkI=;
        b=Ev9zRQyGgaunHadQOPB53Lw1yLQyqUuz3eyA8YK1fApUneDGQrgPQxPaH/1TgIzRqA
         E/qnJp9evST0Gj/XAfwpnElWNG4AOj9FuXzJea1m9RgB8Ur5xqjjGLMbLv6jrZIJobL+
         g700enah4HTyaMDbTbml0NEA6zVAXixipxHd0qwD4xLTjw4KYvqxxpMQauL2m8rbrHTR
         n78RcryPB5SKj9CsoQ2pTLGCxVjsVew0o+MZIXuYhJ2XOP9KCMpeDjjqgLbLGUH/j+uK
         gCaL0qHd3WDCxw9cECjRn3/wvc/DhIMA6m0MFMO1217jY4ERgEDghL++hktDGNSolTwn
         lSIQ==
X-Gm-Message-State: AB4q+uGSCbOFe3D8wHPMWeloRG/2WcGz8D6JlKTHZrobGZ+E75IwA55T
	gMPgMNJR0znyhV/aY70JlPCw3hnt+WlbPO4nOBOnsR91hn87nkVIkJ+Gk3b/4sEMa2aiLerg6f8
	vC6z5
X-Gm-Gg: AZFdTZc7NSaFrypXNczgyjQARV9uxbeNxnduLhE4PMgK8ZRTG1o65NvN0mE31kMKvM3
	rYZwu1mUkGlTphxpLGwtwr/nWSbEbWzWb2LJNu3EBjwN3cHQqR8vi5qaBVOt6QdzPtlkXksmyDM
	sIho2dR+1ast0hB/E7IJL/lQpfORhdhgB9YUz6coHIeb4hAF5VMVRqakqn0MKH2qCqJMypreykb
	h5PfNJYaoCz3KCoXA5er9KiXcO7PY2mKD6Kd+ndSgTWM8iCbVHPi64ybsTWOJr8QySkn01ei+0R
	U3KEiwBqU5MiLkl/zoP2dWkb9FemaFJU2FFloqxfTrusYz22gEJCHPx3zyVR7pOhH9yQWhm9rrO
	5kabWuCILQYvD0aIVCIg2YywqKHarG18Lm0kmpzAiEYzm8atYUmuSSUL6vpMGriXt8hL6B/qdLM
	E+HwrJ9MHqrqZYKWmca6ya9TcfBTIFdsOeY7rGmkgXWbqbn3LcXkoZV4RmI5CbbfPH/OQR+Q3Cn
	WKsWZ8NNjPQmAE2cA6fnuyGyRSAcJZlGFJdV1lLCi0JSBU8OEepBh2WdDtBVLM7KDBecH/ws4fg
	h7+5lmbsLlaJP+vqPw/Qq8hwbWGdv8Ak4bek0CYyoZfl7/mFBtKX0U5uewZXiwNa1NmbQSM=
X-Received: by 2002:a05:7301:2c89:b0:38d:7823:3aaa with SMTP id 5a478bee46e88-38d78233cdbmr5912191eec.26.1798661486962;
        Wed, 30 Dec 2026 12:11:26 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm129479445eec.24.2026.12.30.12.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:11:26 -0800 (PST)
Date: Wed, 30 Dec 2026 12:11:24 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 13/17] nvme-fc: perform error recovery directly from
 ioerr_work
Message-ID: <20261230201124.GJ1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-14-mkhalfella@purestorage.com>
 <sashiko-outbox-286874@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286874@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_121129_327561_7C96A078 
X-CRM114-Status: GOOD (  45.46  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 2026-12-24 04:43:43 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 9 potential
> issues to consider:
> - [High] nvme-fc: missing nvme_auth_stop() in nvme_fc_ctrl_ioerr_work()
> - [High] nvme-fc: connect_work can re-arm anatt_timer after
>   nvme_mpath_stop()
> - [Medium] nvme-fc: commit message contradicts diff and sibling error
>   recovery
> - [Medium] nvme-fc: nvme_fc_ctrl_ioerr_work() queues connect_work
>   without state check
> - [Medium] nvme-fc: Disconnect Association LS ignored during CONNECTING
>   state
> - [Medium] nvme-fc: UAF from unlocked queue_work() in
>   nvme_fc_start_ioerr_recovery()
> - [Medium] nvme-fc: missing nvme_mpath_stop() in ioerr_work races ANA
>   log buffer free
> - [Medium] nvme-fc: flush_work() on ioerr_work from reset_work on same
>   nvme_reset_wq
> - [Low] nvme-fc: splitting ioerr_work recovery from parent commit breaks
>   bisect
> --
> 
> commit 5c66085439eb97c806927c26c7625fd4fc5bb48f
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: perform error recovery directly from ioerr_work
> 
> This commit performs error recovery directly inside nvme_fc_ctrl_ioerr_work()
> instead of calling nvme_fc_error_recovery(), and adds nvme_fc_stop_ctrl() to
> flush ioerr_work and cancel connect_work during controller stop.
> 
> > Now that nvme_fc_start_ioerr_recovery() moves the controller to
> > RESETTING before queueing ioerr_work, the nvme_reset_ctrl() call in
> > nvme_fc_error_recovery() fails with -EBUSY and no recovery runs.
> 
> [ ... ]
> 
> > The work is only ever queued right after a successful transition to
> > RESETTING, so when it runs it owns the controller: a reset or a
> > firmware activation holding RESETTING cannot be in progress at the
> > same time, and the work does not need to re-check the state.
> >
> > The reset used to run in reset_work, which nvme_do_delete_ctrl()
> > flushes before it tears the controller down. ioerr_work is not covered
> > by that, so add a ->stop_ctrl that flushes ioerr_work and then cancels
> > connect_work, as rdma and tcp do. nvme_stop_ctrl() runs before the
> > namespaces are removed, so a delete waits for the recovery to finish,
> > and a reconnect queued by it cannot run on a controller that is being
> > torn down. ioerr_work does not call nvme_stop_ctrl() itself, as that
> > would now make it flush itself; like the rdma and tcp error recovery
> > work it only stops the keep-alive and the AEN work.
> 
> [Severity: Medium]
> Are these descriptions in the commit message accurate?
> 
> Both nvme_rdma_error_recovery_work() and nvme_tcp_error_recovery_work()
> also call nvme_auth_stop() (and tcp revokes TLS keys when needed), rather
> than only stopping keep-alive and AEN work.  Relying on that premise here
> leads nvme_fc_ctrl_ioerr_work() to omit nvme_auth_stop(&ctrl->ctrl).
> 
> In the removed nvme_fc_error_recovery(), the guard checking
> state != NVME_CTRL_LIVE returned before nvme_reset_ctrl() was ever called,
> so nvme_reset_ctrl() did not fail with -EBUSY.
> 
> At this commit, nvme_fc_init_ctrl() also exposes ctrl on rport->ctrl_list
> while in NVME_CTRL_NEW before transitioning to NVME_CTRL_CONNECTING, and
> nvme_change_ctrl_state() allows NEW -> RESETTING -> CONNECTING, so
> nvme_fc_unregister_remoteport() can queue ioerr_work concurrently with the
> initial connect.  Later commit "nvme-fc: Use CCR to recover controller that
> hits an error" closes that NEW transition by moving to NVME_CTRL_FENCING.

Right, the commit message was not accurate. I fixed it, and added the
missing nvme_auth_stop() call to nvme_fc_ctrl_ioerr_work().

The NEW -> RESETTING transition is closed by the next patch, which moves
the controller to FENCING instead. FENCING is only allowed from LIVE.

> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 2f2bd6371b3c8..002a0f8d46a68 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> 
> [ ... ]
> 
> > @@ -1878,7 +1879,24 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work)
> >  	struct nvme_fc_ctrl *ctrl =
> >  			container_of(work, struct nvme_fc_ctrl, ioerr_work);
> >  
> > -	nvme_fc_error_recovery(ctrl, "transport detected io error");
> > +	nvme_stop_keep_alive(&ctrl->ctrl);
> > +	flush_work(&ctrl->ctrl.async_event_work);
> > +
> > +	/* will block while waiting for io to terminate */
> > +	nvme_fc_delete_association(ctrl);
> 
> [Severity: Low]
> Does splitting this change from commit "nvme-fc: start error recovery
> instead of aborting timed out IOs" break git bisect?
> 
> That preceding commit moves the controller to NVME_CTRL_RESETTING before
> queueing ioerr_work while leaving ioerr_work calling
> nvme_fc_error_recovery(), which returns immediately when not LIVE and
> leaves NVMe-FC controllers wedged in RESETTING on any error.  Combining the
> two patches or reordering them would keep error recovery working across
> every commit.

This is not a real issue, this patch completes the change started in
patch 12. They were one change, I split them to make the review easier.
The commit message of patch 12 mentions that.

> 
> [Severity: High]
> Does omitting nvme_auth_stop(&ctrl->ctrl) here let DH-HMAC-CHAP
> re-authentication race with reconnect authentication?
> 
> Previously, error recovery ran nvme_reset_ctrl() -> nvme_stop_ctrl() ->
> nvme_auth_stop().  If nvme_ctrl_auth_work() passes its NVME_CTRL_LIVE check
> before error recovery starts, it continues running on nvme_wq concurrently
> with connect_work -> nvme_fc_create_association() ->
> nvmf_connect_admin_queue() / nvmf_connect_io_queue().
> 
> Both paths access ctrl->dhchap_ctxs[] unlocked and call
> nvme_auth_reset_dhchap(), causing use-after-free, double free, or NULL
> pointer dereference on chap->buf and key buffers, or clearing chap->error
> before nvme_auth_wait() reads it.  Calling nvme_auth_stop(&ctrl->ctrl)
> after nvme_fc_delete_association(ctrl), as rdma and tcp do, would prevent
> this race.

Good catch. nvme_fc_ctrl_ioerr_work() now calls nvme_auth_stop() after
nvme_fc_delete_association(), as rdma and tcp do.

> 
> [Severity: Medium]
> Can omitting nvme_mpath_stop(&ctrl->ctrl) here cause a use-after-free on
> ctrl->ana_log_buf during reconnect?
> 
> Previously, error recovery called nvme_stop_ctrl() -> nvme_mpath_stop() to
> stop ctrl->ana_work before reconnecting.  Without it, a queued
> nvme_ana_work() that passed its NVME_CTRL_LIVE check before recovery starts
> can run nvme_read_ana_log() concurrently with reconnect's
> nvme_mpath_init_identify().
> 
> If nvme_mpath_init_identify() takes its out_uninit path (for instance when
> nvme_read_ana_log() fails on reconnect with
> ana_log_size <= ctrl->ana_log_size), nvme_mpath_uninit() frees and nulls
> ctrl->ana_log_buf without stopping ana_work or holding ctrl->ana_lock,
> leaving nvme_ana_work() to use a freed or NULL buffer.

This is fixed by commit 9b657c565984 ("nvme: stop asynchronous event work
before ANA teardown"). nvme_mpath_uninit() now cancels ana_work before it
frees ana_log_buf. The commit is not in the branch this series is based
on yet.

> 
> > +	/* Do not reconnect if controller is being deleted */
> > +	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_CONNECTING)) {
> > +		dev_err(ctrl->ctrl.device,
> > +			"NVME-FC{%d}: error_recovery: Couldn't change state "
> > +			"to CONNECTING\n", ctrl->cnum);
> > +		return;
> > +	}
> > +
> > +	if (ctrl->rport->remoteport.port_state == FC_OBJSTATE_ONLINE)
> > +		queue_delayed_work(nvme_wq, &ctrl->connect_work, 0);
> > +	else
> > +		nvme_fc_reconnect_or_delete(ctrl, -ENOTCONN);
> 
> [Severity: Medium]
> Can queueing connect_work here without re-checking that the controller is
> still in NVME_CTRL_CONNECTING start association creation on a deleting or
> re-tearing-down controller?
> 
> If nvme_delete_ctrl() moves CONNECTING -> DELETING between
> nvme_change_ctrl_state() and queue_delayed_work(), nvme_fc_stop_ctrl()
> blocks in flush_work(&ioerr_work) while ioerr_work queues delay-0
> connect_work.  nvme_fc_connect_ctrl_work() -> nvme_fc_create_association()
> does not check CONNECTING at entry and can run on a DELETING controller
> before cancel_delayed_work_sync(&connect_work) runs, leaking hardware I/O
> queues on the out_term_aen_ops failure path.

nvme_fc_connect_ctrl_work()                  delete (sysfs delete_controller)
  state is CONNECTING
  nvme_fc_create_association()
    sets ASSOC_ACTIVE                 3197
    creates admin hw queue            3215
    nvmf_connect_admin_queue() ok     3225
    nvme_fc_recreate_io_queues()      3297
      nvme_fc_create_hw_io_queues()
        LLDD allocates a handle
        for each I/O queue
      nvme_fc_connect_io_queues() ok
      returns 0
    ASSOC_FAILED is not set           3299
                                             nvme_delete_ctrl_sync()
                                               state: CONNECTING -> DELETING
                                               queues delete_work, waits
                                             nvme_do_delete_ctrl()
                                               nvme_stop_ctrl()
                                                 nvme_fc_stop_ctrl()
                                                   flush_work(ioerr_work)
                                                   cancel_delayed_work_sync(
                                                     connect_work)
                                                   waits for connect_work
    change to LIVE fails              3304
    goto out_term_aen_ops             3306
      aborts requests, waits          3329
      deletes admin hw queue          3341
      <-- I/O hw queues not deleted
      clears ASSOC_ACTIVE             3344
    returns -EIO
  nvme_fc_reconnect_or_delete()
    not CONNECTING: return
  returns
                                                   done waiting
                                               removes namespaces
                                               nvme_fc_delete_ctrl()
                                                 nvme_fc_delete_association()
                                                   ASSOC_ACTIVE is clear:
                                                   return
                                                   <-- I/O hw queues skipped
                                                       here too
                                             controller is freed,
                                             the I/O handles are leaked

Right, this can result in hardware IO queues leaking. But is it only
memory leak, there is no other side effect. I happens only in lpfc and
ibmvfc. This is a pre-existing issue. I was able to reproduce it on
fcloop with debug change without this series.

--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -3337,6 +3337,10 @@ nvme_fc_create_association(struct nvme_fc_ctrl *ctrl)
        spin_unlock_irqrestore(&ctrl->lock, flags);
        if (disls)
                nvme_fc_xmt_ls_rsp(disls);
+       if (ctrl->ctrl.tagset) {
+               nvme_fc_delete_hw_io_queues(ctrl);
+               nvme_fc_free_io_queues(ctrl);
+       }
 out_delete_hw_queue:
        __nvme_fc_delete_hw_queue(ctrl, &ctrl->queues[0], 0);
 out_free_queue:

The fix is straight forward. Since I am touching this code I will add it
to this series.

> 
> Similarly, if nvme_fc_resume_controller() moves the controller to LIVE and
> a subsequent error starts teardown while ioerr_work is preempted before
> queueing connect_work, nvme_fc_create_association() can run concurrently
> with nvme_fc_delete_association() and corrupt ctrl->queues[] and
> ctrl->association_id.

ioerr_work (old)               connect_work                    fencing_work

state -> CONNECTING    1956
<-- preempted

port comes back:
nvme_fc_resume_controller()
queues connect_work     569
                               nvme_fc_create_association()
                                 sets ASSOC_ACTIVE     3197
                                 state -> LIVE         3304
                               returns

new error:
nvme_fc_start_ioerr_recovery()
state -> FENCING
queues fencing_work
                                                               nvme_fc_fencing_work()
                                                                 clears ASSOC_ACTIVE
                                                                 teardown starts
                                                                 aborts requests
--> continues, port is ONLINE
queues connect_work    1965
                               nvme_fc_create_association()
                                 ASSOC_ACTIVE is clear,
                                 so it sets it again   3197
                                 creates hw queue 0    3215
                                 sets association_id
                                                                 disconnects the
                                                                 new association
                                                                 association_id = 0
                                                                 deletes hw queue 0
                                 still using hw queue 0
                                 <-- BUG

ioerr_work moves the controller to CONNECTING and is preempted before it
queues connect_work. The remote port comes back at this point, and
nvme_fc_resume_controller() sees the controller in CONNECTING and queues
connect_work itself. connect_work creates the association, sets
ASSOC_ACTIVE and moves the controller to LIVE. Then a new error happens.
nvme_fc_start_ioerr_recovery() moves the controller to FENCING and queues
fencing_work, which clears ASSOC_ACTIVE and starts to tear down the
association. While fencing_work is waiting for the aborted requests,
ioerr_work continues, finds the port online and queues connect_work again,
without checking that the controller is still CONNECTING.
nvme_fc_create_association() relies on ASSOC_ACTIVE to know that there is
already an association. fencing_work has cleared it, so connect_work goes
on and creates a new association while the old one is still being torn
down. Both use the same ctrl->queues[] and ctrl->association_id, so
fencing_work can disconnect the new association and delete the admin
hardware queue that connect_work is still using. On LLDDs that free the
queue handle in ->delete_queue, such as lpfc and ibmvfc, this can be a
use-after-free. To fix this, make nvme_fc_connect_ctrl_work() return if
the controller is not CONNECTING. The new recovery queues connect_work
again after the teardown is done.

This is very unlikely to happen, but the fix is to check if state is
still CONNECTING in connect_work, which is logical.

--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -3598,6 +3598,10 @@ nvme_fc_connect_ctrl_work(struct work_struct *work)
                        container_of(to_delayed_work(work),
                                struct nvme_fc_ctrl, connect_work);

+       /* Error recovery or delete may have started since this was queued */
+       if (nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_CONNECTING)
+               return;
+
        ret = nvme_fc_create_association(ctrl);
        if (ret)
                nvme_fc_reconnect_or_delete(ctrl, ret);

I will add the check above to address the issue.

> 
> [ ... ]
> 
> > @@ -2418,6 +2436,13 @@ nvme_fc_ctrl_get(struct nvme_fc_ctrl *ctrl)
> >  	return kref_get_unless_zero(&ctrl->ref);
> >  }
> >  
> > +static void
> > +nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
> > +{
> > +	flush_work(&to_fc_ctrl(nctrl)->ioerr_work);
> > +	cancel_delayed_work_sync(&to_fc_ctrl(nctrl)->connect_work);
> > +}
> 
> [Severity: High]
> Can connect_work re-arm ctrl->anatt_timer after nvme_mpath_stop() has
> already run during controller deletion, causing a use-after-free when the
> timer fires?
> 
> nvme_stop_ctrl() calls nvme_mpath_stop() before ctrl->ops->stop_ctrl():
> 
> CPU0 (delete_work)                CPU1 (nvme_reset_wq / nvme_wq)
> nvme_do_delete_ctrl()
>   nvme_stop_ctrl()
>     nvme_mpath_stop()
>       timer_delete_sync(&anatt_timer)
>     nvme_fc_stop_ctrl()
>       flush_work(&ioerr_work)
>                                   nvme_fc_ctrl_ioerr_work()
>                                     queue_delayed_work(&connect_work, 0)
>                                   nvme_fc_connect_ctrl_work()
>                                     nvme_fc_create_association()
>                                       ... -> nvme_read_ana_log()
>                                         mod_timer(&anatt_timer, ...)
>       cancel_delayed_work_sync(...)
>   nvme_uninit_ctrl()
>     ... -> nvme_mpath_uninit()
>     kfree(ctrl)                   <-- freed with anatt_timer armed
> 
> When an ANA group is in NVME_ANA_CHANGE, nvme_read_ana_log() re-arms
> ctrl->anatt_timer.  nvme_fc_create_association() then fails the transition
> to LIVE without calling nvme_mpath_stop(), and nvme_mpath_uninit() does not
> delete anatt_timer, so nvme_anatt_timeout() dereferences freed memory.

This is fixed by commit 083775310ce4 ("nvme-multipath: delete the ANATT
timer after draining ana_work"). nvme_mpath_uninit() now deletes
anatt_timer before the controller is freed. The commit is not in the
branch this series is based on yet.

> 
> [Severity: Medium]
> Can nvme_fc_ctrl_ioerr_work() run after ctrl is freed because
> nvme_fc_start_ioerr_recovery() queues ioerr_work without holding a
> reference or synchronizing with nvme_fc_stop_ctrl()?
> 
> nvme_fc_start_ioerr_recovery() releases ctrl->ctrl.lock after moving to
> RESETTING, logs via dev_warn(), and then calls queue_work() without holding
> a ctrl->ref for ioerr_work:
> 
> CPU0 (lsrcv_work)               CPU1 (delete_work)
> nvme_fc_ls_disconnect_assoc()
>   nvme_fc_start_ioerr_recovery()
>     nvme_change_ctrl_state(...)
>     dev_warn(...)
>                                 nvme_delete_ctrl() (RESETTING -> DELETING)
>                                 nvme_do_delete_ctrl()
>                                   nvme_fc_stop_ctrl()
>                                     flush_work(&ioerr_work)
>                                   nvme_fc_delete_ctrl()
>                                     cancel_work_sync(&ioerr_work)
>                                   nvme_uninit_ctrl() -> nvme_put_ctrl()
>     queue_work(nvme_reset_wq,
>                &ioerr_work)
>   nvme_fc_ctrl_put(ctrl)
>     kfree(ctrl)
>                                 <nvme_reset_wq>
>                                 nvme_fc_ctrl_ioerr_work()  <-- use-after-free
> 
> Because ioerr_work is not queued yet when flush_work() and
> cancel_work_sync() run, both return immediately and ctrl can be freed as
> soon as nvme_fc_ls_disconnect_assoc() drops its transient reference.

Same as the comment on patch 12. This window is not new. nvme_reset_ctrl(),
which was called here before, also changes the state first and then queues
reset_work, so it can race with delete the same way. To hit this, the whole
delete has to finish between the state change and queue_work(). I will
leave this as is.

> 
> [Severity: Medium]
> Does calling flush_work(&to_fc_ctrl(nctrl)->ioerr_work) here trigger a
> lockdep recursive-locking warning when invoked from nvme_fc_reset_ctrl_work()
> on nvme_reset_wq?
> 
> Both ioerr_work and reset_work run on nvme_reset_wq, which is allocated
> with WQ_MEM_RECLAIM:
> 
> Worker 1 (nvme_reset_wq)          Worker 2 (nvme_reset_wq)
> process_one_work(ioerr_work)
>   nvme_fc_ctrl_ioerr_work()
>     nvme_change_ctrl_state(CONNECTING)
>     queue_delayed_work(&connect_work)
>   (connect_work -> LIVE, reset queued)
>                                   process_one_work(reset_work)
>                                     lock_map_acquire(nvme_reset_wq)
>                                     nvme_fc_reset_ctrl_work()
>                                       nvme_stop_ctrl()
>                                         nvme_fc_stop_ctrl()
>                                           flush_work(&ioerr_work)
>                                             touch_wq_lockdep_map(...)
>                                               <-- recursive lockdep warning
>   hash_del(&worker->hentry)
> 
> If the controller reconnects to LIVE and starts a reset before Worker 1
> leaves pool->busy_hash in process_one_work(), start_flush_work() sees
> Worker 1 active on nvme_reset_wq and re-acquires nvme_reset_wq->lockdep_map
> while Worker 2 already holds it.


Right, lockdep can warn here if reset starts while ioerr_work is about to
return. rdma and tcp have the same issue today. Their err_work also runs on
nvme_reset_wq and is flushed from ->stop_ctrl, which reset_work calls.
It is not a real deadlock. Reset can only start after ioerr_work has queued
connect_work and the controller is LIVE again, so ioerr_work does not wait
for reset_work. If this needs to be fixed, it should be fixed for all three
transports in a separate patch. I will leave this as is.

> 
> [ ... ]
> 
> > @@ -2526,39 +2551,6 @@ __nvme_fc_abort_outstanding_ios(struct nvme_fc_ctrl *ctrl, bool start_queues)
> >  		nvme_unquiesce_admin_queue(&ctrl->ctrl);
> >  }
> >  
> > -static void
> > -nvme_fc_error_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> > -{
> > -	enum nvme_ctrl_state state = nvme_ctrl_state(&ctrl->ctrl);
> > -
> > -	/*
> > -	 * if an error (io timeout, etc) while (re)connecting, the remote
> > -	 * port requested terminating of the association (disconnect_ls)
> > -	 * or an error (timeout or abort) occurred on an io while creating
> > -	 * the controller.  Abort any ios on the association and let the
> > -	 * create_association error path resolve things.
> > -	 */
> > -	if (state == NVME_CTRL_CONNECTING) {
> > -		__nvme_fc_abort_outstanding_ios(ctrl, true);
> > -		dev_warn(ctrl->ctrl.device,
> > -			"NVME-FC{%d}: transport error during (re)connect\n",
> > -			ctrl->cnum);
> > -		return;
> > -	}
> 
> [Severity: Medium]
> Does removing this NVME_CTRL_CONNECTING handling leave a Disconnect
> Association LS unanswered when it arrives during association setup?
> 
> nvme_fc_ls_disconnect_assoc() saves lsop in ctrl->rcv_disconn, calls
> nvme_fc_start_ioerr_recovery() (which is a no-op in NVME_CTRL_CONNECTING),
> and returns false without setting ASSOC_FAILED.  In-flight connect commands
> are no longer aborted, stalling until timeout.
> 
> If the Disconnect LS arrives after the last connect command completes
> before CONNECTING -> LIVE, nvme_fc_create_association() only checks
> ASSOC_FAILED and not ctrl->rcv_disconn, moving a target-disconnected
> association to LIVE while pinning the LLDD receive exchange and DMA mapping
> indefinitely.

Same as the comment on patch 12, this was discussed on v7 [1]. If the
Disconnect LS arrives while connecting, the next connect command fails or
times out and the connect fails. If it arrives after the last connect
command, the controller goes LIVE, the first command or keep-alive fails,
and that starts error recovery.

The Disconnect LS response is not held indefinitely. It is sent when the
association is torn down, in both cases. I will leave this as is.

[1] https://lore.kernel.org/all/20261221232830.GB724369-mkhalfella@purestorage.com/

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=13

