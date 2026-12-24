Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90B9606A687
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cwHlU36N;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Ed+a/ZSj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SvU0EgA88W/FLw0q1sB881E4M71KPVf2O7evzEpeu+Y=; b=cwHlU36N56TIpPJd3NHhCs7UBa
	ia3ZAvl3sj6JlP/YuRDAPvfBgJs6d1p3r3PR5/hGIf48fBOmt0BYmFDP59N38NFXersv+/ZBS1JZY
	ZUs/EwD9RkkUIV8lDG7V9v5dU9DSMeFzbdqmi76vfmIS9ew98JL4EGR64FFbx1aQznVgKMW3K0B7x
	Y3rhvboQWDWMiTVg6A/4UXgKmMt4ug+K+HjdEh7CXoNqM/mYDPuEZlfexNkr+jj6leHpX1r06c39m
	It+YpyG93ZjhXEoYjXTiM5HhWqpwaxY0siR8QO6tnhdMqdBl3pq4hI31NmxfCo2lAdpggqtii4qfT
	t8mrZL+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDZ-0000000EPQ2-1qF7;
	Thu, 24 Dec 2026 04:14:17 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDX-0000000EPP9-0Kcn
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:16 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38a2a394335so3439136eec.1
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085654; x=1798690454; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SvU0EgA88W/FLw0q1sB881E4M71KPVf2O7evzEpeu+Y=;
        b=Ed+a/ZSjGejcBlIOM2R4Wq4mBCInw1w4PCmE9kimsWcx8BDmNKhRVDlUrk+bR1BCTx
         NPgGhFcweb3xOlxqlsva2xjDGEZ2RZzjAZKtvtZT8hvkeBfv6ZBadkB5LTZNLWblAV0Z
         bo0TuQOpbncYm2QA9Hu3hDMwJ+Ivd80W+dmcPV9JG48H5kpceiabKvU5Eua6H3Z4ssdQ
         7YCGhgn+p4K6S9anGi4g2U/B+UKQ0PoxS2n7zlfu1jqsRJe8Bz0tjvTVLS2VQ/SrcMFf
         jufBLCpVzSO75gZwXC/UPxAD1i2TEU3G/z8YA6Ai3DeYgCkE3+DqV2UZAk8O0cWuOFfD
         lI+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085654; x=1798690454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SvU0EgA88W/FLw0q1sB881E4M71KPVf2O7evzEpeu+Y=;
        b=fWfsKrcn1xCC+/PsxbHlJvY2cDvSEenld1TKHU3mE1T3TnndsxJrJ2nRxRrHPRO4vS
         fPREs3HWmB+mUL4KWSwzoz+V93ggViBHq4F+kGvLSqpC7IjlAVInCziL4JcHsbzH/ivR
         O5667PQ/JgMkAhHv3GEHMpSpR5r169CAwvRI1qNuAwxNLE5SKB+x+quvHZ90TysXKOFe
         vd1y3iNKnyfEQt/9HfrQc9HjZR37Hc9+6Ow6PFeenQ0aVmYkFQHLNr3PT4wkfnC4HSiT
         XvGcbu0+j1V/gMf3Ql3ysyEFt4M5xO+9dIFWsLd8GMhWykToC+dSW9XjFVnhLP6W+uPs
         Vl5A==
X-Forwarded-Encrypted: i=1; AL+hErEG3RcB7WW6Kw46GqvsbV9U+7ZMzpYrj1gdBqC2bmh05/3/scWVYtNAbuhlIXvkuwuGYYGq/AlH1oA/@lists.infradead.org
X-Gm-Message-State: AB4q+uGwVuRzykNArVThRAKiIX8NqN+LzkCO5DvP7BTCOGTVp0vK9xKX
	0NQ6naNALUEB2lD91J4Iw2QLsTjcmTrI3huQzMoeK3W59cJNNMPLIaZQHR2e8A1FQaA=
X-Gm-Gg: AZFdTZe3D3FKGhHXiqtVSToDHuWa6dIv5XoSfnWDiJWgKDog64FxSqxZbHE148k8IdG
	Tt6r6ikcZj38g7zxOtLQQw1SkFgJ9cZj/PZUrtpkxGrEqMW3Ld53UldHbY44NcO93XibaFOaL7h
	8czP7gfU2zYq1HAaZN6z1woQvUpzd/ebmX6Rohs1gfdwkK494XcNm3D7dwg62Kpqbc9K+9NgxU9
	PJeHJpVM7QveexiymsstrnAj/mzd8VaHcBMLPbFoLU6AiDjDeLbfCiKH7Rdfq0/3W5REPy0ROFA
	CShFdZQosm0Rx+0CmpxcbTxig/v7AXe8EZnPcNaOSf0tZ5UOklYX7YxP65sMbzVX7RGyJhUdrhn
	c7sHUteZXbN1p0Y0RfXtqAdmJWT0ABBJLVTXc7wmPErP3smxGGm2yvsyHmUd/1eeOMsXhXb6RJh
	tmRyrI3X+HIKLoRLZ8gzfEZkDq0s48WFtoaZnPNnEflGjLu+pUQ08JCrG7pOQE6vWk1+jRP3b7R
	bnVysUj6z2wo9ArTCPsWn5nzlouE51X7i/u0rufXWWxN/7E4Lu0KsPOB4Yn52AojznjefuaucIg
	qR24Jy5IDPAQ+kS1e4KU5zOefg+HIAhyZ2gimtYlRkcbR/Y73eMXeC7XE481bIpNVajkwb1Y8O+
	3Wx4=
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr10671613eec.15.1798085653569;
        Wed, 23 Dec 2026 20:14:13 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:13 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 00/17] TP8028 Rapid Path Failure Recovery
Date: Wed, 23 Dec 2026 21:12:47 -0700
Message-ID: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201415_150419_9CF003C8 
X-CRM114-Status: GOOD (  31.58  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patchset adds support for TP8028 Rapid Path Failure Recovery for
both the nvme target and initiator. Rapid Path Failure Recovery brings
Cross-Controller Reset (CCR) functionality to nvme. This allows an nvme
host to send an nvme command to a source nvme controller to reset the
impacted nvme controller, provided that both source and impacted
controllers are in the same nvme subsystem.

The main use of CCR is when one path to the nvme subsystem fails.
Inflight IOs on the impacted nvme controller need to be terminated
first before they can be retried on another path. Otherwise, data
corruption may happen. CCR provides a quick way to terminate these IOs
on the unreachable nvme controller, allowing recovery to move quickly
and avoid unnecessary delays. In case CCR is not possible, inflight
requests are held for a duration defined by TP4129 KATO Corrections
and Clarifications before they are allowed to be retried.

On the target side:

* New struct members have been added to support CCR. struct
  nvme_id_ctrl has been updated with CIU (Controller Instance
  Uniquifier), CIRN (Controller Instance Random Number), and CQT
  (Command Quiesce Time). The combination of CIU, CNTLID, and CIRN is
  used to identify the impacted controller in the CCR command.

* The CCR nvme command implemented on the target causes the impacted
  controller to fail and drop its connections to the host. A CCR for
  an impacted controller ID outside the subsystem's cntlid range is
  rejected, so that on a distributed subsystem the host tries another
  controller instead of treating the impacted controller as reset.

* The CCR log page contains the status of pending CCR requests. An
  entry is added to the log page after a CCR request is validated.
  Completed CCR requests are removed from the log page when the
  controller becomes ready or when requested in the Get Log Page
  command.

* An AEN is sent when a CCR completes to let the host know that it is
  safe to retry inflight requests.

* CQT is a subsystem attribute in configfs, attr_cqt, and defaults
  to 0. Changing it disconnects the existing controllers of the
  subsystem so that hosts read the new value.

On the host side:

* CIU, CIRN, and CQT have been added to struct nvme_ctrl and exposed
  in sysfs. CIU and CIRN can be used to construct and manually send
  admin-passthru CCR commands.

* New controller states FENCING and FENCED have been added to make
  sure that inflight requests do not get canceled if they time out
  during the fencing process. FENCED exists so that the controller
  state machine does not have a transition from FENCING to RESETTING.
  Instead, FENCING -> FENCED -> RESETTING. This prevents a controller
  being fenced from getting reset. Only after fencing finishes is the
  impacted controller reset.

* The fast I/O fail timer starts when a controller enters FENCING, so
  the time spent fencing counts towards fast_io_fail_tmo.

* Controller recovery in nvme_fence_ctrl() is invoked when a LIVE
  controller hits an error or when a request times out. CCR is
  attempted first to reset the impacted controller. If it fails,
  inflight requests are held until it is safe to retry them.

* Updated the nvme fabric transports nvme-tcp, nvme-rdma, and nvme-fc
  to use CCR recovery.

* A controller can be deleted while it is fencing. The transport's
  ->stop_ctrl flushes the fencing works, so the delete path waits for
  the fence without holding any transport lock.

Ideally, all inflight requests should be held during controller
recovery and only retried after recovery is done. However, there are
known situations where that is not the case in this implementation.
These gaps will be addressed in future patches:

* A manual controller reset from sysfs of a LIVE controller will
  result in the controller going to the RESETTING state and all
  inflight requests being canceled immediately, and they may be
  retried on another path. A reset issued during a fencing window is
  rejected by the state machine.

* A manual controller delete from sysfs of a LIVE controller will also
  result in all inflight requests being canceled immediately, and they
  may be retried on another path. A delete issued during a fencing
  window waits for the CCR attempt to finish, but ends time-based
  recovery early: inflight requests are released when the delete
  starts and may be retried on another path before CQT has expired.

* In nvme-fc, the nvme controller will be deleted if the remote port
  disappears with no timeout specified. For a LIVE controller this
  still results in immediate cancellation of requests that may be
  retried on another path. A controller that is already fencing is
  handled like the manual delete above.

* In nvme-rdma, if the HCA is removed, all nvme controllers will be
  deleted. Deleting LIVE controllers still cancels inflight IOs, and
  they may be retried on another path. Controllers in a fencing window
  are handled like the manual delete above.

* Resets started by the nvme core rather than the transport, on an
  ANATT timeout, a persistent AER error, or a keep-alive allocation
  failure, move a LIVE controller to RESETTING without fencing it.

Changes from v7:

- Rebased onto nvme-7.5-2026-12-18

- nvmet: Rapid Path Failure Recovery set controller identify fields
  - Clear CIU, CIRN and CCRL in the passthru Identify Controller
    override

- nvmet: Implement CCR nvme command
  - Reject a CCR whose impacted controller ID is outside
    [cntlid_min, cntlid_max], so that the host tries another controller
    on a distributed subsystem

- nvmet: Implement CCR logpage
  - Reject a Get Log Page whose transfer length does not match the size
    of the CCR log page

- nvme: Rapid Path Failure Recovery read controller identify fields
  - checkpatch fixes in sysfs.c

- nvme: Introduce FENCING and FENCED controller states
  - Start the fast I/O fail timer on entering FENCING and let it expire
    in FENCING, FENCED and RESETTING, so the fence time counts towards
    fast_io_fail_tmo
  - A request issued while FENCING or FENCED is no longer always failed:
    a multipath request still fails with a host path error and is
    retried on another path, any other request is requeued
  - Update the commit message accordingly

- nvme: Implement cross-controller reset completion
  - Do not read the CCR log page unless the controller is LIVE

- nvme-tcp / nvme-rdma: Use CCR to recover controller that hits an error
  - Error recovery only claims FENCING; the RESETTING fallback is gone
  - fencing_work returns early if the controller is no longer FENCING
  - Cancel fencing_work in ->delete_ctrl

- nvme-fc: start error recovery instead of aborting timed out IOs
  - Mark every request aborted by __nvme_fc_abort_op() as cancelled, so
    a synchronous caller sees -EINTR. A timed out Set Features could
    otherwise let nvme_set_queue_count() bring the controller LIVE
    without I/O queues
  - On an association setup failure, abort the outstanding requests and
    wait for ctrl->iocnt to drop to zero before deleting the hardware
    queues, as the association teardown does
  - __nvme_fc_abort_op() uses cmpxchg(ACTIVE -> ABORTED) here, moved
    from "nvme-fc: Hold inflight requests while in FENCING state", and
    no longer returns a value
  - Update the commit message. Hannes's Reviewed-by is kept; the two
    items above were added after his review

- nvme-fc: perform error recovery directly from ioerr_work
  - Add ->stop_ctrl, which flushes ioerr_work and cancels connect_work,
    so that a delete cannot race with error recovery re-arming
    connect_work. ioerr_work no longer calls nvme_stop_ctrl()
  - Log a failed transition to CONNECTING
  - Update the commit message

- nvme-fc: Use CCR to recover controller that hits an error
  - nvme_fc_start_ioerr_recovery() only claims FENCING, like nvme-tcp
    and nvme-rdma

- nvme-fc: Hold inflight requests while in FENCING state
  - Hold a controller reference across the ctrl->iocnt wakeup, since
    completing the request drops the op's reference
  - Count an AEN op down only after the op has been reset
  - Remove FCCTRL_TERMIO and the ctrl->lock around it; nothing needs it
    once every abort is counted
  - Update the commit message

- nvmet: Add support for CQT to nvme target
  - Clear CQT in the passthru Identify Controller override

- nvme: Add support for CQT to nvme host
  - Move cancelling fenced_work in the nvme-tcp and nvme-rdma
    ->delete_ctrl here from the earlier patches, where fenced_work did
    not exist yet

- Collected Hannes's Reviewed-by on patches 7, 9, 11, 12, 14 and 17

v7: https://lore.kernel.org/all/20261114030454.2836543-1-mkhalfella@purestorage.com/
v6: https://lore.kernel.org/all/20260920182936.2317916-1-mkhalfella@purestorage.com/
v5: https://lore.kernel.org/all/20260712022437.3743117-1-mkhalfella@purestorage.com/

Mohamed Khalfella (17):
  nvmet: Rapid Path Failure Recovery set controller identify fields
  nvmet/debugfs: Export controller CIU and CIRN via debugfs
  nvmet: Implement CCR nvme command
  nvmet: Implement CCR logpage
  nvmet: Send an AEN on CCR completion
  nvme: Rapid Path Failure Recovery read controller identify fields
  nvme: Introduce FENCING and FENCED controller states
  nvme: Implement cross-controller reset recovery
  nvme: Implement cross-controller reset completion
  nvme-tcp: Use CCR to recover controller that hits an error
  nvme-rdma: Use CCR to recover controller that hits an error
  nvme-fc: start error recovery instead of aborting timed out IOs
  nvme-fc: perform error recovery directly from ioerr_work
  nvme-fc: Use CCR to recover controller that hits an error
  nvme-fc: Hold inflight requests while in FENCING state
  nvmet: Add support for CQT to nvme target
  nvme: Add support for CQT to nvme host

 Documentation/ABI/stable/sysfs-nvme |  26 +-
 drivers/nvme/host/constants.c       |   1 +
 drivers/nvme/host/core.c            | 252 +++++++++++++++++-
 drivers/nvme/host/fc.c              | 385 +++++++++++++++++++++-------
 drivers/nvme/host/multipath.c       |   2 +
 drivers/nvme/host/nvme.h            |  26 ++
 drivers/nvme/host/rdma.c            |  73 +++++-
 drivers/nvme/host/sysfs.c           |  26 ++
 drivers/nvme/host/tcp.c             |  73 +++++-
 drivers/nvme/target/admin-cmd.c     | 133 ++++++++++
 drivers/nvme/target/configfs.c      |  36 +++
 drivers/nvme/target/core.c          | 122 ++++++++-
 drivers/nvme/target/debugfs.c       |  22 ++
 drivers/nvme/target/nvmet.h         |  20 +-
 drivers/nvme/target/passthru.c      |   1 +
 include/linux/nvme.h                |  70 ++++-
 16 files changed, 1141 insertions(+), 127 deletions(-)


base-commit: aa83af9da4f65d3b75e0c7c1012d1423918c45ce
-- 
2.56.1


