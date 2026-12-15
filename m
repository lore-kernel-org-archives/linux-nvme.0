Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C27606A336
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 08:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EhMkgfvP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTweZhTt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Z54JEsN0tcosFr1bYxd3chpHvl0n8EWRColn2v3uO9A=; b=EhMkgfvPHcL9/s2AJ8P5tvptZh
	Iec8ihPW+d7P10lndm6gx3bjVmzyQk/FNcyMyrL/Ks74UGGJYdFGEOuJ4hG8OmR74F/CIkQXp35ca
	OyPUV9xnZ5eV0oSJtTiJYGm1bvi6T5lPdg4qdPKxmN4RGiOISOSrtK9MTZihem6I94mY9Zi578f8M
	/xseeRDZnbB0pj6d6jcGRG4sgkdXKbc339hdFR1WfFO6oSG5i2dEWSeWi3j5Jq9gTdXmzqpLmHfBL
	zm+y38V8zqcRm/xr0P5d4FI4kAv4dZy2bQmhKQQQNYAJsWVK2Cj40Xor2EORly4lWnSntaji3/p69
	0Cf1r+5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNhq-00000009sf4-1cma;
	Tue, 15 Dec 2026 08:16:18 +0000
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNhn-00000009seU-1SEj
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 08:16:16 +0000
Received: by mail-yx1-xb12c.google.com with SMTP id 956f58d0204a3-67da564d9f2so543434d50.1
        for <linux-nvme@lists.infradead.org>; Tue, 15 Dec 2026 00:16:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322574; cv=none;
        d=google.com; s=arc-20260327;
        b=O3HvRVRXRjoBWgR5slaKNU8zdVIeDZwlYBqzIfMqq2XLPdgWMnrHzmS6KfGiBt1P3d
         5Djh3ZEO/9GscPzP07hHPbfmvAtEQ6ENnFrvRnpaDt4hJPCrJJNSSzbXNnl4mhnVBxeI
         3fbForV61tp3QUnvtBtIoBLJZm5iu17JC7hBcL6uNvmQZ4jmUpmWd5MHj1tTiKdYK1r4
         L7yKOISlkCal5XUiRglvMbBwvB2GjpEVD5Ma/pmAnJkjcqAx3HNkB4n8VuKDy3e5JgYP
         Rd41CIkzvax7KJBWwBTEHh4ge96ocxHPEUgxWSm4Fr2l6zBDH7sRcDKlyqGMN9VdBtAH
         +BSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Z54JEsN0tcosFr1bYxd3chpHvl0n8EWRColn2v3uO9A=;
        fh=F4m/U4jUA6qYXmnO+1KR9EE8CxIUHVx5yj7rlfmBQRc=;
        b=JbuisQIXZBVzg/g22GnKndkDXnF339xmLKH9DprAIRKR3a2Bhqf3p1QG1mAbY4v1Ds
         JeR+X7lZP8cj4S3p7Vn1QURr9tobqoOSHZGFbEo6rc+0Kbb3eXSoTg0GsjnzuEDaALTQ
         kpQmKquS7MB2Dbr9UE9hHUGgpm5iMys69DQXRtYjmEklERF5ah6k/m49bZPbESMAYYya
         R8UZIyeY/Bx+g7nZ1Z3N5OAJ4gKckvw/4Ika620RedGDGDjirkouE8t3SQuU2TfNSkpw
         WlKEwlEHedxaRtXNMZ7oq5FIUiN0NUdH7N18/n/pXNH2KJwoPT+CCCiJttRClrmWyxBN
         Kq7w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322574; x=1797927374; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Z54JEsN0tcosFr1bYxd3chpHvl0n8EWRColn2v3uO9A=;
        b=CTweZhTtxWSCYRBIpGGh+JQFuE5N/MNXTMK82tli4KGQPhem1s02Gom9l1qMFdCyh5
         Ru5nYCh1FYC5mEkYr76xW/m39uF97TKg6uzXXaA7zZFjdtuKXQK3dcPI5EqQWu2k3mm/
         DpbaZY1JIqcK0UgIzCxcDlytlvpItHDIgvvRGo+I2WBMXRb/DEQVLyGeo9LvrxqzCyyL
         SQ22gSMaWVE8h0gcgWHHCIXoTiwVAvG1QgFn9j5bqH3ZtI6CKyuErTXkDVpMm4VCx+hE
         8qKy5DOoyIoUxmDabXkvNt/F+dpLHZkz5m7kRh/IFY0W+YWb3xyq0ggT8UxyQt3iY39o
         2+FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322574; x=1797927374;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z54JEsN0tcosFr1bYxd3chpHvl0n8EWRColn2v3uO9A=;
        b=GPap0bR72nYhLSYutOehF11h69T9haTFDSjITLLl2bzVuYp2Bxkx2WTNasrvxnOPJt
         Ml0O9mK0RZb4Nea8XFu5LFuGVM7cHZKo09VW6vUFYZa5IOQlFTqF7FDp3ySxC9UmtvNw
         rfDIWUWt+JvzuHf5NBbE9Wb63BOT2GgFJH2yKFIgDvcPl8zj3hSImmU4ukmscPdDDeWe
         h4LNik1DzFEu34bx//ZtGd71Ec4ERET9Stp7RmaoZg7pJaqKaciI14/roYKem1OOnifG
         12QXgTdiJnDZj/mkIZnDgnTIJCPS6D34v/LCy4j+UB017hOWHZjfU8r4859QsWh2Yvx/
         sDCQ==
X-Gm-Message-State: AB4q+uHCMjMjEvJaPM+s6xf59rGQhl60pJh+bCOSIuFNMenIIKCJFOMm
	o45bypV1/vHFroClTwxBHEDL7jpUhGLzifjdy779BltSIxBjvXWIYSJrys9Fipl/McU3OudM/n6
	ia0GuPjpmhWrONwECvcGLYD1eiFnkXX8ehAu9qm0=
X-Gm-Gg: AZFdTZcUzcJqMN9qKHmN9nEHYLpwTUnugNi+S7rh2/QRFKrJUOr+k/4OQ6eHM48KL+J
	fxSSd2Jbbw69q+/UGQYgNCS9ny2zdmGQ042y9QtToaYHEG4x8HwDAMFlEiqZkFW+LyNoi4QQ7kM
	fkjfhFZJXxiAmy1rxykWqWHwhZlori65ow66wmhQbAsvrAhVnYtdg8Hdoj8eaLB6+OMakIux2py
	jCJKIAd8VagxcwX2G+ywok2mRqH3NBDksF05CweCaFcc4ItQWJjD2QMTxso9C2cXEi2qDGm7oCw
	m2lNTRh5lsu7PIRjGdqvLWRXnW8Gb2fOsQhuVz0e1XiP6WDVivFe7SmSYaUUoZibPUCoLGztApK
	qYNPDehhr6GHQSa82jEOZ8mksY2E72bzD8schZJbFv8x8kupC8N8WuGoVrtdWIcskN8iFxjpCZs
	RAfSQ2Zhgf5Rdd74GnpQ+53L5XgEziBb+Q799Jid3LbPgSHYnfQ2OED0KDw8b/EmxlsWfVacYh+
	RFs0D5t+g==
X-Received: by 2002:a05:690e:1686:b0:675:47ba:2183 with SMTP id
 956f58d0204a3-68067e2283fmr3814172d50.53.1797322573653; Tue, 15 Dec 2026
 00:16:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Crypto Ninja <cryptoninja2008@gmail.com>
Date: Tue, 15 Dec 2026 16:16:02 +0800
X-Gm-Features: Aa3M54rAWj2Y8qyrV1b5KGxXyPJ2CDqxvAeYloZma-4HXVoilQ2Tb1jrgZppVho
Message-ID: <CAPf6GdHALWxFRiQVJzMYFKRfvrizdbB6tVO=E0_hL2WtYSQ9TQ@mail.gmail.com>
Subject: [BUG] nvme-pci: nvme_pci_setup_data_simple() ignores sgl_threshold=0
 (sc 0xf on Solidigm D7-PS1030)
To: linux-nvme@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_001615_398042_88016D8D 
X-CRM114-Status: UNSURE (   6.90  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

Hi linux-nvme maintainers,

We hit two related issues on Linux 7.0 (Ubuntu 7.0.0-44.44-generic /
7.0.14, x86_64):

1. Kernel bug in drivers/nvme/host/pci.c:
   nvme_pci_setup_data_simple() (inlined into nvme_map_data()) ignores
   `sgl_threshold=0` for single-segment I/Os exceeding 2 * PAGE_SIZE
   (8 KiB) and continues emitting inline 1-descriptor SGLs
   (NVME_CMD_SGL_METABUF), contradicting:
   MODULE_PARM_DESC(sgl_threshold, "... Use 0 to disable SGLs.");

2. Hardware/firmware interaction on Solidigm D7-PS1030 (SB5PH27E032T):
   PCI 025e:2b59 (Subsystem 025e:0108, initial FW G70YG100, mdts=8,
   sgls=0x000f0001) rejects 128 KiB (256-block) READ SGLs and
   multi-segment SGLs with NVME_SC_SGL_INVALID_DATA (sct 0x0 / sc 0xf).
   Two Micron 7450 drives (E2MU200, sgls=0x000f0001) on the same host
   show zero errors.

Symptoms & SMART Status
-----------------------
On two SOLIDIGM SB5PH27E032T 3.2TB U.2 drives in a 512 KiB chunk mdadm
RAID-0 (ext4, max_hw_sectors_kb=128, max_sectors_kb=128,
read_ahead_kb=2048):

- ~4,000 dmesg errors and 25,042 / 18,246 SMART Error Log entries
  (`Status Field 0x401e: Data SGL Length Invalid`).
- SMART overall-health is PASSED, Critical Warning 0x00, 40-41 C,
  Available Spare 100%, Percentage Used 1%, Media and Data Integrity
  Errors 0. Zero EXT4-fs, md, or PCIe AER errors.
- 100% of errors are 256-block (128 KiB) READ requests
  (`I/O Cmd(0x2)`, flags 0x80700 / 0x84700 REQ_RAHEAD).

dmesg excerpt (scrubbed):
  nvme3n1: I/O Cmd(0x2) @ LBA 2772230912, 256 blocks,
           I/O Error (sct 0x0 / sc 0xf) MORE
  I/O error, dev nvme3n1, sector 2772230912 op 0x0:(READ)
           flags 0x80700 phys_seg 1 prio class 2

Root-Cause Trace (nvme.ko Disassembly on 7.0.0-44-generic)
----------------------------------------------------------
1. Setting `/sys/module/nvme/parameters/sgl_threshold=0` at runtime
   immediately dropped all `phys_seg > 1` errors to zero (cutting
   error rate from ~392-486 to ~106-224 per 10-minute bucket), yet
   `phys_seg 1` (128 KiB) sc 0xf errors continued.
2. Disassembly of `nvme.ko` confirms `sgl_threshold` is referenced
   only once in the module, at `nvme_map_data+0xca` (multi-segment
   path -> `nvme_pci_setup_data_prp`).
3. On the `blk_rq_nr_phys_segments(req) == 1` fast path
   (`nvme_pci_setup_data_simple`):
   - Computes `first_dma_len_above_2pages = (offset + len > 0x2000)`.
   - Checks only `sgl_support != 0` (`dev->ctrl.sgls & 0x3`), ignoring
     `sgl_threshold == 0`.
   - Emits `cmd.common.flags = 0x40` (`NVME_CMD_SGL_METABUF`) with an
     inline 1-descriptor SGL instead of falling back to a PRP list.

Snippet from `objdump -dr --disassemble=nvme_map_data nvme.ko`:
    35dc: cmpw   $0x1,0x7c(%rbx)      ; nr_phys_segments == 1
    35e1: je     37ef                 ; single-segment fast path
    ...
    ; multi-segment path checks sgl_threshold:
    363a: mov    0x0(%rip),%ecx       ; .data+0x6d0 (sgl_threshold)
    3640: test   %ecx,%ecx
    3642: je     3911                 ; -> nvme_pci_setup_data_prp
    ...
    ; single-segment fast path ignores sgl_threshold:
    3834: cmp    $0x2000,%edx         ; offset_in_page + len > 8192
    383a: seta   %r10b
    383e: test   %r12d,%r12d          ; sgl_support != 0
    3841: jne    384c
    ...
    38d3: cmp    $0x2,%r12d
    38d7: je     39de
    38dd: test   %r10b,%r10b
    38e0: jne    39de                 ; sets NVME_CMD_SGL_METABUF (0x40)

Empirical Mitigation Test
-------------------------
With `sgl_threshold=0`, capping `/sys/block/nvme{2,3}n1/queue/max_sectors_kb`
and `md1` from `128` down to `64` stopped all errors immediately:
- Baseline right before change: errors occurring continuously (~10-25/min,
  latest 2s prior).
- Over 143s after capping to 64 KiB: >12.24M read I/Os (~440 GiB read
  across both Solidigm drives) completed with 0 new sc 0xf errors.

This indicates Solidigm D7-PS1030 FW G70YG100 handles 64 KiB inline
1-descriptor SGLs without error, yet rejects 128 KiB (256-block) READ
SGLs (and multi-segment SGLs) with `Data SGL Length Invalid`.

Questions / Suggestions
-----------------------
1. Should `nvme_pci_setup_data_simple()` skip inline SGLs (returning
   false / falling back to `nvme_pci_setup_data_prp()`) when
   `!sgl_threshold && sgl_support != SGL_REQUIRED` (or when segment length
   doesn't qualify under `sgl_threshold`), so runtime writes to
   `sgl_threshold=0` behave as documented?
2. Is a `NO_SGL` quirk (either per-firmware/device or module parameter
   quirk name) worth adding for controllers with buggy SGL firmware
   such as 025e:2b59 (G70YG100), so admins don't have to clamp
   `sgl_threshold=0` globally across all NVMe controllers in a host?

Thanks for your time.

