Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D2B606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 03:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Iq/UYqmK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovuUe/YK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eTGjbAjpApXg7+RBo9Z4Z1aB3yx23Lr32WYOIBXkt4s=; b=Iq/UYqmK8zxvkq
	X8wvAU7kAeiLJq9itYtXZe3CCoHabALPoGtHz/WjFSUC/gyS/66rIsm5FOiGzCypkjpTXPjatbx4h
	kNGba8y46p/zTg75w9g6Nm25K82CWnpnFosH8v5G1g6EO7MnAeGVnrfr469dWMA9nhluWVU9oUhCH
	ElxhM/9G2fvRGjDEGRtV0PQy8Fib/wBV60AAa8h+dzB1VIjxlFzxhMApDIIQF06jNDzpaHD3V4Rhi
	LoUZkX6FoYaPimr6akVzjK7ycEPD0Iqcz9jluXSD/fMdpfKSU2Q7k4WDg5zsS3mJ2Zdw7xZIzv2Sn
	SPsHUHLatLSeKR5xTiLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6br-00000006oKa-48R2;
	Thu, 31 Dec 2026 03:13:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6bq-00000006oKQ-23rN
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 03:13:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 90DD5605E0;
	Thu, 31 Dec 2026 03:13:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 372F71F000DB;
	Thu, 31 Dec 2026 03:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798686825;
	bh=eTGjbAjpApXg7+RBo9Z4Z1aB3yx23Lr32WYOIBXkt4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ovuUe/YK8Gvp89j8F4F8+OWFMOy48t+ovhpd/zI1plnvss4i/BFVbCkI6kX0tr5a7
	 Mtf+zANnL64AXaAyeqbdD1Wb1STDDgyrhIo1zRYdbMFoe9ikfVMOYmljOnAeUZpgDR
	 g262UrzuBnichFJvycpjH4Z19NtbikSfTX6D9InSL2nVDNa1r8JdUgBPi67EI8QlIw
	 NIr/r8xBcCxpe9pp3HR4MwpeYhasAyFL3fRKGyVWKPk+d/tk9S6wHg05fSiRMEd24A
	 XkIYzZQ+u6rJItqIsbs0JZpfyYZ/uPcqQOUOmSbvFLhYdrptHjRywTG9yquPpqwaEG
	 T25zCVaRoe2Zg==
Message-ID: <sashiko-outbox-293518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH blktests v3] nvme/086: test the per-queue io_cpu sysfs
 attribute
To: "Saravanan D" <saravanand@crusoe.ai>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261230031329.7870-1-saravanand@crusoe.ai>
References: <cover.1794015622.git.saravanand@crusoe.ai>
 <20261107095350.98072-1-saravanand@crusoe.ai>
 <7a2bcf1c-990f-46fa-badd-dc1b14dfa96f@linux.ibm.com>
 <20261110115005.47367-1-saravanand@crusoe.ai> <avglC5DZBx6_P0M5@shinmob>
 <20261230031329.7870-1-saravanand@crusoe.ai>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 03:13:44 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme/086: test() misclassifies setup and queue-dir failures
  as skipped
--

commit 46637b880db770fe7ba90dc330266bb63f4f7b07
Author: Saravanan D <saravanand@crusoe.ai>

nvme/086: test the per-queue io_cpu sysfs attribute

This commit adds blktests test nvme/086 to exercise the nvme-tcp per-queue
io_cpu and managed sysfs attributes across reads, writes, controller resets,
queue count changes, and controller removal.

> diff --git a/tests/nvme/086 b/tests/nvme/086
> new file mode 100755
> index 0000000000000..0bda9887375bb
> --- /dev/null
> +++ b/tests/nvme/086
> @@ -0,0 +1,208 @@

[ ... ]

> +test() {

[ ... ]

> +	_nvme_connect_subsys --keep-alive-tmo 1 --reconnect-delay 2 \
> +		--nr-io-queues 2
> +	_nvmf_wait_for_state "${def_subsysnqn}" "live"
> +	nvmedev=3D$(_find_nvme_dev "${def_subsysnqn}")
> +	qdir=3D"/sys/class/nvme/${nvmedev}/queues"
> +	cpu=3D$(last_online_cpu)
> +
> +	if [[ ! -d "${qdir}" ]]; then
> +		SKIP_REASONS+=3D("missing per-queue sysfs directories")
> +		skipped=3Dtrue
> +	elif [[ ! -f "${qdir}/1/io_cpu" ]]; then
> +		SKIP_REASONS+=3D("missing per-queue io_cpu attribute")
> +		skipped=3Dtrue

[Severity: Medium]
Can setup or queue-directory failures in test() be misclassified as skipped
tests?

If _nvme_connect_subsys fails or _find_nvme_dev returns empty, qdir expands
to /sys/class/nvme//queues, so the [[ ! -d "${qdir}" ]] branch populates
SKIP_REASONS and test() returns 1 as a skip instead of a failure.

Similarly, if _nvmf_wait_for_state fails before I/O queues start or
nvme_tcp_add_queue_sysfs() fails to create the queue directory, ${qdir}
already exists while ${qdir}/1 does not, so [[ ! -f "${qdir}/1/io_cpu" ]]
skips the test instead of letting expect_queue_dirs fail.

Checking the return status of _nvme_connect_subsys and _nvmf_wait_for_state,
verifying nvmedev is non-empty, and separating a missing ${qdir}/1 directory
from a missing io_cpu attribute before setting SKIP_REASONS would keep real
failures from being reported as skips.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230031329.7870=
-1-saravanand@crusoe.ai?part=3D1

