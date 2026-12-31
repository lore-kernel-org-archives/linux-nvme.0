Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2435606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 11:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v8sCOMzs;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=CQL28bn5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:From:Cc:References:
	Content-Transfer-Encoding:Mime-Version:Subject:Content-Type:Message-Id:
	In-Reply-To:To:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yz3pz4NBNimhjCU6FH4Ezlrs7qEsTibqOKaTELYBATs=; b=v8sCOMzs1RUzRiLXHAVYYlI2TJ
	95+yyaEG32irDTqvIn2uu7qs3CXQGSEBmeFyBzxcOjasn/CCNikiizHd6tuh/Dq7G81hNAtQJ8SFf
	dlKHt5VcHzrF7tZHEQhdb2Buu+x/A7F48iB9M89PXQhbLSSM/++1Q0dCB6B2tVGg38nK1um3Nei54
	vCIzdDkmM7uEsUAWgs0JZ4lzrf3oQHJ+njrnnjjG9MxyeUloJ+7ubr1ASiBz3IYu5S16lizkSM+H4
	atQ5DD7MSDDoV+JxDS5Bab2IwKYN0vs9F4uTcWU6AiNUUhUnMkYgLpAOkYehrwvYITo9N49KQX+oM
	QilOxf4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEab-000000003Dk-0UUs;
	Thu, 31 Dec 2026 11:45:01 +0000
Received: from va-1-115.ptr.blmpb.com ([209.127.230.115])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEaY-000000003D8-23zQ
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 11:44:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798717494; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Yz3pz4NBNimhjCU6FH4Ezlrs7qEsTibqOKaTELYBATs=;
 b=CQL28bn5gDHqhQAVYTC3Em0njvPnLBmbjLXxGus5HCd+xiPllZ7/R8MOvmky/LLTvgiUT6
 nG/sM/WYTdxXNS8qMRTyFvBVMj4C6GRTa0aBcrwre3kzVnnYGKaAyF41c//j7yGVev6aw4
 VtCQa0pOkaHIJtAKzWe+X9Yqf2dyVyP+hc4ODkThtIPm3KRStoN2FnsfM4ktTti8Vl1DOA
 SPe4FgqbWPtibAp0F7l/Ehix8/4CnE5HVdxxO4niN2NMCQ+eBdZM582dE83Flr1kqGYTj8
 8+qzbMfmegxXU+gfguhR3/xYDyb50x10Z6P0hgd6uBe4xoilsCoNPNdBSW9zkw==
To: "Priyank Rathod" <rathodpriyank@google.com>, 
	"Diangang Li" <diangangli@gmail.com>, <kbusch@kernel.org>, 
	<axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>
In-Reply-To: <20261231052407.3603797-1-rathodpriyank@google.com>
Message-Id: <e74a87bf-46fd-42da-a2bd-1add09d5f6e3@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Language: en-US
X-Original-From: Diangang Li <lidiangang@bytedance.com>
Subject: Re: [PATCH] nvme-pci: tear down controller on pci_channel_io_perm_failure
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
User-Agent: Mozilla Thunderbird
References: <20261230100616.927035-1-diangangli@gmail.com> <20261231052407.3603797-1-rathodpriyank@google.com>
Cc: "Lukas Wunner" <lukas@wunner.de>, <linux-nvme@lists.infradead.org>, 
	<linux-pci@vger.kernel.org>
From: "Diangang Li" <lidiangang@bytedance.com>
Date: Thu, 31 Dec 2026 19:44:38 +0800
X-Lms-Return-Path: <lba+26b364034+7ea0df+lists.infradead.org+lidiangang@bytedance.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_034458_586880_732F1F16 
X-CRM114-Status: GOOD (  15.83  )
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/31 13:24, Priyank Rathod wrote:
> Hi Diangang,
> 
> Leaving the controller stuck in NVME_CTRL_RESETTING on permanent failure
> is definitely a real hang. A few edge cases I noticed in this patch:
> 

Hi Priyank,

Thanks for the review.

> 1. `!pci_channel_offline(pdev)` misses a failed reset on non-fatal errors:
>     report_perm_failure_detected() in drivers/pci/pcie/err.c does not update
>     pdev->error_state. On a non-fatal error (pci_channel_io_normal),
>     nvme_error_detected() returns PCI_ERS_RESULT_CAN_RECOVER with error_state
>     still normal. If a sibling votes PCI_ERS_RESULT_NEED_RESET and
>     reset_subordinates() fails, pcie_do_recovery() jumps straight to
>     report_perm_failure_detected() without calling nvme_slot_reset(). Since
>     error_state is still pci_channel_io_normal, the early return skips
>     teardown even though a secondary bus reset was attempted and failed.
> 

On a non-fatal error, the controller stays NVME_CTRL_LIVE with unfrozen
queues and error_state remains pci_channel_io_normal, so nvme_timeout()
is not blocked. Once an I/O times out on an unreachable device after a
failed bus reset, CSTS reads ~0 (CFS set) and nvme_should_reset() drives
it through reset failure into NVME_CTRL_DEAD rather than hanging
indefinitely.

Dropping the pci_channel_offline() check would also tear down a healthy
or recoverable LIVE drive if recovery fails without a reset or during
another sibling's ->slot_reset().

So I plan to keep the pci_channel_offline() check in v2. Separately, I
can look into a PCI/ERR patch to mark subordinate devices disconnected
when an attempted bus or link reset fails so pci_channel_offline()
reflects that directly, and a follow-up patch so nvme_slot_reset()
resets LIVE controllers after a successful bus reset.

> 2. Race with an already-running ctrl.reset_work:
>     If reset_work is already in flight (for instance in NVME_CTRL_CONNECTING
>     or NVME_CTRL_RESETTING) when pci_channel_io_perm_failure arrives with
>     pci_channel_offline() true, nvme_error_detected() moves the controller to
>     NVME_CTRL_DEAD and re-queues reset_work while the active instance is still
>     running nvme_pci_enable() / nvme_setup_io_queues(). That active instance
>     can touch the dead device (and overwrite saved_config_space) before hitting
>     out: and running out_dead: a second time.
> 

Yes, that is a real race. In v2, I will call nvme_dev_disable(dev, true)
synchronously in nvme_error_detected() before queueing reset_work,
re-check NVME_CTRL_RESETTING under dev->shutdown_lock before
nvme_pci_enable(), and jump straight to out_dead when the controller is
already NVME_CTRL_DEAD. Running out_dead again on the re-queued work is
harmless since the teardown steps there are idempotent.

> 3. In-flight scan_work from NVME_CTRL_LIVE (e.g. s390/EEH):
>     If perm_failure arrives directly while NVME_CTRL_LIVE without a prior
>     frozen transition, setting NVME_CTRL_DEAD in nvme_error_detected() causes
>     nvme_dev_disable() in out_dead: to skip nvme_start_freeze(), leaving
>     NVME_CTRL_FROZEN clear. Since out_dead: doesn't flush ctrl->scan_work, an
>     in-flight nvme_alloc_ns() can add a namespace after
>     nvme_mark_namespaces_dead() already ran.
> 

Agreed. Flushing scan_work before marking namespaces dead can deadlock
on frozen queues, so in v2 I will check nvme_state_terminal() in
nvme_alloc_ns() (under namespaces_lock and again after
synchronize_srcu(&ctrl->srcu)) instead.

Best regards,
Diangang

> Thanks,
> Priyank

