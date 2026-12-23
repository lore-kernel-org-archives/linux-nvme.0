Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D64606A31A
	for <linux-nvme@archiver.kernel.org>; Wed, 23 Dec 2026 18:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BVMD6cuS;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=UEX1Q35C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LX22DLuEBEK8e/FFnrTdCwmIqTRwuaQreIPuqYcOUdY=; b=BVMD6cuSjxcNkrSlHU6D8cEVTY
	4TZlQet26yHvb7M6RpetiHXzMEzMNVsG8pLQbxlIsT6O3DgOnKaV6qKpzIQWnMw5MV8E5s7tWbXx1
	AdnSc3Fg/47DKQxstXj7LVPbOC3xW3740BNAOepx4lrVEqgfr8d9Kija8Q0C0eCmVm7avN1GPpR32
	p7IivnLQoMJnp2uKlKI9X2NtXBrsb/CjmiLpbHo+CaBpNp08aKLYB0BVbhlxrTp9HaGjysNRaMQ90
	xRjs3C1yWVNe9tgdgdtvlgdOvIjptw+0xaO3/uAzQZ9qAF7qKjbHUZrv7zDOG8CZFQVBrXUBuN3h1
	ZAnhYxLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRYY-0000000E1Iw-3EUl;
	Wed, 23 Dec 2026 18:59:22 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRYU-0000000E1I9-2qVx
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 18:59:21 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38acbc73b74so2315104eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 10:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798052358; x=1798657158; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LX22DLuEBEK8e/FFnrTdCwmIqTRwuaQreIPuqYcOUdY=;
        b=UEX1Q35C3cdSP9qjhanN2IoC37bEd3NSijo16MgWTz3KhoBntmz7NETzXxv9sCPUw4
         drJEEHgH0w5hzhduYLcsCtM26m3xxsEHU1RFI12Aw7H4Yjlk7X9C4l1NS5UNMpPzkQJI
         r0O1zMpgWsacwfMs2fo8PdRhrEFnLWwhQxUjp3T9z4t8J9+T46bvoaFKW6a4VHXJgu6J
         IeOrsF+ol+qCLSSP32x+FMNQtX+ENUhfxcRvWYLh4sEbPzUVWsjjs5gQsnbFcgFE1MF1
         eIinervOPZ+4FyzUsW6G4M28pSDVaX7AMNPfRZ7hHzwaVKTcoNRICvJq/DhOGGZo5HOq
         9iqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052358; x=1798657158;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LX22DLuEBEK8e/FFnrTdCwmIqTRwuaQreIPuqYcOUdY=;
        b=YoKIsTmSth3bYkMVnAMH147R8IIbi4zxT8xYWXpFwqGJ0VePNY672DP1gVH/xRi+Ym
         xYpcne9ebfgv8UjdODgpuDyAKpprti5KjcusUdjiKaZi4hsXiROCwdz8RaX/kNNL/0WA
         vERFD5g2Q5W8hV1Pfn3qAHhzEdtEj9qsA/HajoldBrwFHaBlYbvypn1sDVDNCcoNrM7m
         MwpW74l5q9FQrwvZ5gnaDP3JW1lGALbKD8L4a/KwSytP3DnhZsOQcMJRQqmHM2CaVRtg
         OyRhfgC0hAsmXvaHvcC5s5ig5CBT9qWcOxbEZOaaaH9opzCP/Y1Oo8WM6ibREDOM1b+3
         gnvQ==
X-Forwarded-Encrypted: i=1; AL+hErF8omNJS7KL5+FxBQfX7PL/T1WnG42kg3z+fcFN+QEX0tor7P2jPO0HFFMY10Su1tEloASkHGeW+7rs@lists.infradead.org
X-Gm-Message-State: AB4q+uFkhDIkm0dAipiBq2+4Ldr16WJmnUgLejCSeEIcQUKb2U27hNME
	rKi2TuldEL+ZjVTfExsVxDqUCegQmEXuux9QGdYSbDRjrEutP+vHCpEIK8x+rhC+TLc=
X-Gm-Gg: AZFdTZeWFzEfBH0K/ZRzTMGLPBVRwyw5E2DBcfFa3DX5Du+Qol5xFfcLWQ63FcwYdG7
	ANY9cS36RCdPZLxnsAQ0L66HiDTk81433hxNKgaRD0Fy7k+J0+m8Vzcz1DMLb5Zi+h27XckQUo1
	eiYTR8s09ry1PERSrPjYajakeRAMLLxHlRtz5O1U5bbpqzyzCe7m0i9mG/bvwi2NETPTHtM8IUG
	9j0GopFOIoFGvbVrs6/GOgunEi05q85+KUYmqnGbyzEDli1ppIIpNyKfPqRrU9DstJgHBwBqiMe
	pEoFGD3PTyal4y7/A9TKgVYHdU6PAUjfjc1wbhs4Fi4cEw7CXApDv0ElV1Smir2Ltw1yYw4CK/a
	mlbbQcaj7k2G4Sd70UZIpztHBFKNHwqFG5eVPKcNdqDlAqr9bqm7tJPQKeHvSsoAwhi+XZ56GZ8
	WrQpV6M01EWyCzvTloddk11HgAFb42gOpkOqFX+34mi6znj2FmxESeO7igLUnaKszobHsI2jNX6
	NefRR3qfqf/5IP345u3MbXNrdyVTTV7PHflA9IVVB42RnFYMxGwe7vAGw+qYBOHLrhiutSpzNYK
	WTqcBOoRgEnILE3nERMD9AoGIt7X9xEc/FBe4sNNe9rfyx5GuR0cn0GKO7fMm1/cHcpDEzk=
X-Received: by 2002:a05:693c:a8c2:20b0:38a:9d80:b4c4 with SMTP id 5a478bee46e88-38ad34a9506mr7362381eec.0.1798052357397;
        Wed, 23 Dec 2026 10:59:17 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm3601657eec.5.2026.12.23.10.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:59:16 -0800 (PST)
Date: Wed, 23 Dec 2026 10:59:15 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Dmitry Bogdanov <d.bogdanov@yadro.com>
Cc: Mohamed Khalfella <linux-nvme-bounces@lists.infradead.org>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 07/17] nvme: Introduce FENCING and FENCED controller
 states
Message-ID: <20261223185915.GI724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-8-mkhalfella@purestorage.com>
 <20261203173102.GA19520@yadro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203173102.GA19520@yadro.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_105919_514612_B320749E 
X-CRM114-Status: GOOD (  35.20  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 2026-12-03 20:31:02 +0300, Dmitry Bogdanov wrote:
> Hi Mohamed.
> 
> On Fri, Nov 13, 2026 at 07:04:21PM -0800, Mohamed Khalfella wrote:
> > 
> > Introduce two new controller states, FENCING and FENCED, and the state
> > machine transitions needed to support them. Transports will move a LIVE
> > controller into these states when an error is encountered; this patch
> > only adds the states themselves.
> > 
> > FENCING is entered from LIVE. While in FENCING the queues remain alive
> > but new requests are not allowed to be sent, and the controller cannot
> > be reset, since a reset cancels inflight IOs that must be held until
> > either CCR succeeds or time-based recovery completes. A new request
> > issued to a controller in FENCING or FENCED is failed with a host path
> > error, so a multipath request is retried on another path.
> > 
> > FENCED is a short-lived state entered from FENCING once fencing is
> > over. It is the only state from which RESETTING is reachable, so a
> > manual reset cannot take effect while the controller is in FENCING.
> > 
> > Deletion is allowed from both states. Callers of nvme_delete_ctrl()
> > assume deleting a live controller cannot fail, and they cannot wait for
> > the fence either. RDMA device removal and the TCP/RDMA module exit
> > paths hold the transport's controller list mutex, which ->free_ctrl
> > needs when the fence drops the last reference on another controller.
> > Instead the transport's ->stop_ctrl flushes the fencing works, so the
> > delete path waits the fence out without holding any lock.
> > 
> > A controller deleted while fencing does not keep the fence's hold on
> > its inflight requests. Once the state leaves FENCING they complete as
> > in any other delete and may be retried on another path before the
> > fence would have ended. This is a known limitation, to be addressed
> > separately.
> > 
> > Update nvme_available_path() to treat a controller in FENCING/FENCED
> > as an available path, both states are non-terminal, add the state
> > names to the sysfs state attribute and document them in
> > Documentation/ABI/stable/sysfs-nvme.
> 
> For the case when the the last path is in FENCING state the new request
> will be added to requeue list and will hang there until the inflight IO 
> has been failed by nvme_failover_req(), i.e. until RESETTING state. 
> That might be unexpected behavior for some applications.
> 
> fail_fast_tmo might help here, but it does not take FENCING state into
> acccount in your patchset.
> Could you, please, include FENCING time into fail-fast timer logic?

Good point. Before fencing, the error path went straight to RESETTING
and CONNECTING, so the fail-fast timer effectively started at the error.
With fencing in between, the fence time is added on the top and not
accounted for, just like mentioned above.

--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -190,8 +190,15 @@ static void nvme_failfast_work(struct work_struct *work)
        struct nvme_ctrl *ctrl = container_of(to_delayed_work(work),
                        struct nvme_ctrl, failfast_work);

-       if (nvme_ctrl_state(ctrl) != NVME_CTRL_CONNECTING)
+       switch (nvme_ctrl_state(ctrl)) {
+       case NVME_CTRL_FENCING:
+       case NVME_CTRL_FENCED:
+       case NVME_CTRL_RESETTING:
+       case NVME_CTRL_CONNECTING:
+               break;
+       default:
                return;
+       }

        set_bit(NVME_CTRL_FAILFAST_EXPIRED, &ctrl->flags);
        dev_info(ctrl->device, "failfast expired\n");
@@ -836,8 +843,9 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
                if (old_state == NVME_CTRL_CONNECTING)
                        nvme_stop_failfast_work(ctrl);
                nvme_kick_requeue_lists(ctrl);
-       } else if (new_state == NVME_CTRL_CONNECTING &&
-               old_state == NVME_CTRL_RESETTING) {
+       } else if (new_state == NVME_CTRL_FENCING ||
+                  (new_state == NVME_CTRL_CONNECTING &&
+                   old_state == NVME_CTRL_RESETTING)) {
                nvme_start_failfast_work(ctrl);
        }
        return changed;


The diff above should address the issue. Queuing fail-fast delayed work
when entering FENCING state. If the delayed work runs and we are still
in FENCING, FENCED, RESETTING, or CONNECTING it means we are still
either in fencing or connecting stage, and in both cases we go ahead and
fail queued bios.

> 
> 
> BR,
>  Dmitry

