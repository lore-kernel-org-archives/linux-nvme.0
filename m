Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88222606A68C
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 07:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ARpKUDiL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GS4KNjZe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VEF6oVje
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vL8hJV526kEx19S+SY0GqAuNSzGLWzqSG7BrS/0IMaM=; b=ARpKUDiLUOAD9PwjMFuD+pECXe
	bYTp3V3gIkwvVozzI9A6rnVqfNiiYq6Tz5Dp0qR31a66alrDNRgjjxjuzk6UCiQsdBsCViCxATHv9
	5wPzcyctkzeX869jeOWv4ITme15KfR2uP9MWOjFdPxYARyyUAUAOKAb5qr5Cx0kXTqIwSumuw38QQ
	Qi/JwRI89k8PqfX9OjakVizeGh4T0z7QQmReWLHedzjey0ZKHQS+F+UdYvrXa4JsGRfIsP9to/1Vu
	L18nTf+VZ4tr0OvQ2P7sf+arf/Lm12O0LJAD3FGgT+WLVEOZkoLPYBwXvSVrE5bbTukTH3AH4nTQv
	X1GMCUhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDo-00000007OdT-3c3o;
	Mon, 21 Dec 2026 07:54:16 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDn-00000007Ocf-3JhU
	for linux-nvme@bombadil.infradead.org;
	Mon, 21 Dec 2026 07:54:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Cc:Content-ID:Content-Description;
	bh=vL8hJV526kEx19S+SY0GqAuNSzGLWzqSG7BrS/0IMaM=; b=GS4KNjZeWPDdFvUOHW9PfDvXt2
	SR4IQYvZ7zuHAgqerL5D7H0II9kZMB1wQ5v3qxYqcMNzsJzAVIjHrFYhh7JTHTMjP/2j3OMU6uDjl
	jqzrQ3CApM2O7On7QIZlKXqFL1fMJ3+BC6OBePNDJN+uw+vUjA8g4rQfwdv2Nm0LhAaL4vyuNUc6C
	xiO/n2r65JiFTZeFah+J4pioO5E2dH2vmTh6uixA3ZYcGkE3KELf0u0tZlWZnSvhHU/xMQ4fqjuom
	8Cg29+ZuBe/vjPLHA/pEzaNCVkN4CebW7xtnJ8Q/l/ar99DInUQzkogV0nhVwaMMjEUSLGmkEwpaK
	B+kXECOw==;
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDk-0000000AG8r-2Wl9
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 07:54:14 +0000
Received: by mail-yw1-x1131.google.com with SMTP id 00721157ae682-8b5c0d8a835so35642997b3.2
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 23:54:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797839648; cv=none;
        d=google.com; s=arc-20260327;
        b=DEWaO2lZURL/okyx/x2kQtHG4uOx6a9lyUF0gU5CKasv0rEzqW9JPGTY3xLQCInN/Y
         dw6f4sKj2TLxECej0yUpVcWNWUo3X0H8/vSsacpSb6xMOYfD1EJR6Ze1vNgtyinENx3u
         GFVAp2psOpx81LTYNyxDRoKo/3yZQ0mnxWgDv/QwSH8HFQo5PV6nMN5qE1zWPz0FaikV
         +Y9JmFluZemOZALFP8c9E+Gzx9UJo/ywd8qVOxz4oECBpYmFvVRdmcwNKCyehCekXtrx
         RZI3HrFqM0acLdv24kSLPo04HR/t2YYCnUr/D00Gp8BZQfegZB1Up1Ouz62y4SXq/3rF
         rKjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vL8hJV526kEx19S+SY0GqAuNSzGLWzqSG7BrS/0IMaM=;
        fh=F4m/U4jUA6qYXmnO+1KR9EE8CxIUHVx5yj7rlfmBQRc=;
        b=r7kH9CUh63OBy6VtjQQYvTLcTeYVSzcDILbOimJ0FwiuGh24BvJivy/iLPwzJg1ajR
         /rXY6oIsy2vBVp1DPlQdtEhL/cDVIAh9CHOQ2KzHfJTEm0sLOsruhBaCL0+MMt67jq9s
         VVkQaPRR/FgtIRAnBfKwVi54m4WKCTidIYsp9WsrMpGXo7DCwdTJOq2Z8NzxBQqJ5whw
         AQxWVLG6e4+SoPwAb1hrvUTEn6fKYzFlPjntYQ13VvNvs6+4x32nlLGUksi3vrluzlwF
         qhp6YgF2iPV3nw1CDcY5NKSi9HNw0/MQiRhOJxWqRpPnYmVSHyaU+ddkLbguDUoOOH7X
         J6/Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839648; x=1798444448; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vL8hJV526kEx19S+SY0GqAuNSzGLWzqSG7BrS/0IMaM=;
        b=VEF6oVjer9RId7U2RuC6Yuuk1E9KOwXuUnnUCIWRQ0jVS/t3b5tEp/4VPAyE2P+hMX
         h/WWBY5TJADT7l7RS+CPQbrcJMJ3cwZOrbKQBpvkWVJbALPM9iL6/iOGiLHdKNRBpvgV
         0RCzLBP0W0gifG75rHOQmYaskVaTd0db7UjnwJja75bm+UJvXUcTMuqEz3nVhkCv2f8u
         /B3QMcBWJ9uc/x4VPvbcb4PPIQAfVFcEdyG5ccbGSyCJGSgZ71+GIhsNtVI1mg/s5Owo
         mgTTio2ing6oGgq1+HKsxM5IbqC9pnCdyd9OU3igt6bEG+Tx3bHrPyBXnMWJMya+0d2L
         FJHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839648; x=1798444448;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vL8hJV526kEx19S+SY0GqAuNSzGLWzqSG7BrS/0IMaM=;
        b=PlZxcqW1QEBwCZ0T7OQmFgKyiexMWr52fkrsaCDFy6b36P8WcwezZX0n3KQrt2z3wj
         zH9U32hl6e8vuHSWazJc2cEPDi7F+CV2uE+P9NWw6Zbq1UIzZtJ9kTNCKs+JtKJR4N0s
         WZ8HNaLCdebByW6wL2tCpX0LafBjDeaX83mOVV++t3jOxLgtOyOAmDX5HNaCQQenvWO/
         9b97Wnyy+HSxSsZ8HKSRpLY/BzskWNcBlDyFPVvtdeo+R31Vks+nUMuEORwFpvAeiVmI
         c9ZfE8cTJ7+LZC2kryNS49c5Sc+iNigdyjMyHh8+Wtj62fpp8aDilUWWaJ9zS2XNjdJ+
         tPNw==
X-Gm-Message-State: AB4q+uHuZcuYyVW923THt+STvzQ4+u+L7E4kfCoyYV9saTEzobuSCbp9
	4n/A8lJw1ibTDNI8u0YFVtGxNHYNveqvrU/ygfAtFKMjNoyJQYHy9QPVzZiWKUdBZrrCxdQEKuE
	fWTCf0A6jcmwnlXiOApPrw6xvpsh5ZceAwvwWmcU=
X-Gm-Gg: AZFdTZcs2GPKm6qMuwLY2ChahgqqCfL3SxhcWcGflH9Eb+1T5vqYieOKMElr1fSX5r7
	XgieS9fGA8QX9cBqp+6BtQcSM96pkfGWHF8TOdGH2RNz9593oH9XWmbk6Rb1bgG8txMuNNG25lx
	ts7ep/o6qAjKGB0QVQpH8bF6ZMPPYqpQi7V6KnnrBzXXvwtC2XSFttAPu6KxVFeERGg9iDxjrwu
	CEvPula9+8nEpT4LEkSeshTL/Ep2Fge8I7wzqUDbgXFBAbNRTQT6gVkSa1cPF3WChd1J0fj6Kw7
	bdAG5yuBgY5doUSRrkiEg0wHj9n6Cx0/WwZ91Wm8bHtw/lbJXK+SF8onEU3LH8WA103TvVW8xfy
	7WFyLC3saD+LmxPydIRMTIFuC8HR+v2pBwCV3wSjAkSpyEyfryPpl8BZRNjrq7VaWfiWjvVADs3
	NnSbF8plRScbTXfsLOHmxmWpEzZbgOn/d2MCC8KtTCyQFXhBVUCPOc9/2ZN+mdcJ3tAuybVjwk2
	nHka4KCvA==
X-Received: by 2002:a05:690c:c604:b0:8b7:6a85:50d4 with SMTP id
 00721157ae682-8b8e339e555mr16241547b3.25.1797839647771; Sun, 20 Dec 2026
 23:54:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAPf6GdHALWxFRiQVJzMYFKRfvrizdbB6tVO=E0_hL2WtYSQ9TQ@mail.gmail.com>
In-Reply-To: <CAPf6GdHALWxFRiQVJzMYFKRfvrizdbB6tVO=E0_hL2WtYSQ9TQ@mail.gmail.com>
From: Crypto Ninja <cryptoninja2008@gmail.com>
Date: Mon, 21 Dec 2026 15:53:56 +0800
X-Gm-Features: Aa3M54od8sH3EPKhtxGcurgOxK5KWdfPUU5HQIFMKgOXvH0WUg0ylH72mKSBmEc
Message-ID: <CAPf6GdF3GiobtL6Jh5xabMEODk7E1YhH4nbptaa8+x_u27SACA@mail.gmail.com>
Subject: Re: [BUG] nvme-pci: nvme_pci_setup_data_simple() ignores
 sgl_threshold=0 (sc 0xf on Solidigm D7-PS1030)
To: linux-nvme@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_075413_050833_18D32721 
X-CRM114-Status: GOOD (  18.90  )
X-Spam-Score: 0.1 (/)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A quick follow-up: commit cd71b52a559d (=E2=80=9Cnvme-pci: merge the simple
PRP and SGL setup into a common helper=E2=80=9D) looks like the change that
introduced this regression. It removed the explicit sgl_threshold
check from the single-segment fast path, so ordinary I/O that doesn=E2=80=
=99t
fit the simple PRP path can still use an inline SGL with
sgl_threshold=3D0. The check is present in v6.16 and absent in v6.17.
This is based on source inspection; I haven=E2=80=99t bisected it at runtim=
e.

On Tue, Dec 15, 2026 at 4:16=E2=80=AFPM Crypto Ninja <cryptoninja2008@gmail=
.com> wrote:
>
> Hi linux-nvme maintainers,
>
> We hit two related issues on Linux 7.0 (Ubuntu 7.0.0-44.44-generic /
> 7.0.14, x86_64):
>
> 1. Kernel bug in drivers/nvme/host/pci.c:
>    nvme_pci_setup_data_simple() (inlined into nvme_map_data()) ignores
>    `sgl_threshold=3D0` for single-segment I/Os exceeding 2 * PAGE_SIZE
>    (8 KiB) and continues emitting inline 1-descriptor SGLs
>    (NVME_CMD_SGL_METABUF), contradicting:
>    MODULE_PARM_DESC(sgl_threshold, "... Use 0 to disable SGLs.");
>
> 2. Hardware/firmware interaction on Solidigm D7-PS1030 (SB5PH27E032T):
>    PCI 025e:2b59 (Subsystem 025e:0108, initial FW G70YG100, mdts=3D8,
>    sgls=3D0x000f0001) rejects 128 KiB (256-block) READ SGLs and
>    multi-segment SGLs with NVME_SC_SGL_INVALID_DATA (sct 0x0 / sc 0xf).
>    Two Micron 7450 drives (E2MU200, sgls=3D0x000f0001) on the same host
>    show zero errors.
>
> Symptoms & SMART Status
> -----------------------
> On two SOLIDIGM SB5PH27E032T 3.2TB U.2 drives in a 512 KiB chunk mdadm
> RAID-0 (ext4, max_hw_sectors_kb=3D128, max_sectors_kb=3D128,
> read_ahead_kb=3D2048):
>
> - ~4,000 dmesg errors and 25,042 / 18,246 SMART Error Log entries
>   (`Status Field 0x401e: Data SGL Length Invalid`).
> - SMART overall-health is PASSED, Critical Warning 0x00, 40-41 C,
>   Available Spare 100%, Percentage Used 1%, Media and Data Integrity
>   Errors 0. Zero EXT4-fs, md, or PCIe AER errors.
> - 100% of errors are 256-block (128 KiB) READ requests
>   (`I/O Cmd(0x2)`, flags 0x80700 / 0x84700 REQ_RAHEAD).
>
> dmesg excerpt (scrubbed):
>   nvme3n1: I/O Cmd(0x2) @ LBA 2772230912, 256 blocks,
>            I/O Error (sct 0x0 / sc 0xf) MORE
>   I/O error, dev nvme3n1, sector 2772230912 op 0x0:(READ)
>            flags 0x80700 phys_seg 1 prio class 2
>
> Root-Cause Trace (nvme.ko Disassembly on 7.0.0-44-generic)
> ----------------------------------------------------------
> 1. Setting `/sys/module/nvme/parameters/sgl_threshold=3D0` at runtime
>    immediately dropped all `phys_seg > 1` errors to zero (cutting
>    error rate from ~392-486 to ~106-224 per 10-minute bucket), yet
>    `phys_seg 1` (128 KiB) sc 0xf errors continued.
> 2. Disassembly of `nvme.ko` confirms `sgl_threshold` is referenced
>    only once in the module, at `nvme_map_data+0xca` (multi-segment
>    path -> `nvme_pci_setup_data_prp`).
> 3. On the `blk_rq_nr_phys_segments(req) =3D=3D 1` fast path
>    (`nvme_pci_setup_data_simple`):
>    - Computes `first_dma_len_above_2pages =3D (offset + len > 0x2000)`.
>    - Checks only `sgl_support !=3D 0` (`dev->ctrl.sgls & 0x3`), ignoring
>      `sgl_threshold =3D=3D 0`.
>    - Emits `cmd.common.flags =3D 0x40` (`NVME_CMD_SGL_METABUF`) with an
>      inline 1-descriptor SGL instead of falling back to a PRP list.
>
> Snippet from `objdump -dr --disassemble=3Dnvme_map_data nvme.ko`:
>     35dc: cmpw   $0x1,0x7c(%rbx)      ; nr_phys_segments =3D=3D 1
>     35e1: je     37ef                 ; single-segment fast path
>     ...
>     ; multi-segment path checks sgl_threshold:
>     363a: mov    0x0(%rip),%ecx       ; .data+0x6d0 (sgl_threshold)
>     3640: test   %ecx,%ecx
>     3642: je     3911                 ; -> nvme_pci_setup_data_prp
>     ...
>     ; single-segment fast path ignores sgl_threshold:
>     3834: cmp    $0x2000,%edx         ; offset_in_page + len > 8192
>     383a: seta   %r10b
>     383e: test   %r12d,%r12d          ; sgl_support !=3D 0
>     3841: jne    384c
>     ...
>     38d3: cmp    $0x2,%r12d
>     38d7: je     39de
>     38dd: test   %r10b,%r10b
>     38e0: jne    39de                 ; sets NVME_CMD_SGL_METABUF (0x40)
>
> Empirical Mitigation Test
> -------------------------
> With `sgl_threshold=3D0`, capping `/sys/block/nvme{2,3}n1/queue/max_secto=
rs_kb`
> and `md1` from `128` down to `64` stopped all errors immediately:
> - Baseline right before change: errors occurring continuously (~10-25/min=
,
>   latest 2s prior).
> - Over 143s after capping to 64 KiB: >12.24M read I/Os (~440 GiB read
>   across both Solidigm drives) completed with 0 new sc 0xf errors.
>
> This indicates Solidigm D7-PS1030 FW G70YG100 handles 64 KiB inline
> 1-descriptor SGLs without error, yet rejects 128 KiB (256-block) READ
> SGLs (and multi-segment SGLs) with `Data SGL Length Invalid`.
>
> Questions / Suggestions
> -----------------------
> 1. Should `nvme_pci_setup_data_simple()` skip inline SGLs (returning
>    false / falling back to `nvme_pci_setup_data_prp()`) when
>    `!sgl_threshold && sgl_support !=3D SGL_REQUIRED` (or when segment len=
gth
>    doesn't qualify under `sgl_threshold`), so runtime writes to
>    `sgl_threshold=3D0` behave as documented?
> 2. Is a `NO_SGL` quirk (either per-firmware/device or module parameter
>    quirk name) worth adding for controllers with buggy SGL firmware
>    such as 025e:2b59 (G70YG100), so admins don't have to clamp
>    `sgl_threshold=3D0` globally across all NVMe controllers in a host?
>
> Thanks for your time.

