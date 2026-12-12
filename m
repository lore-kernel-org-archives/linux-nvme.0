Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1259606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 16:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xD4ipIX7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnn8yczs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qBoG+U0RCJmPOvnM5FFPLdwdFzkYfWn/zASt/uiTQ8I=; b=xD4ipIX7VzvgQFcAtDQsIHlBYq
	MWabTvSSFUQcRvnaga1EfPCZJlEzSZfdYTuzQsRLb5WTI9rmdIcyz/baxrmKjAB/pLERpe7ZQvQNX
	6lpykxKhkbNGVzUCxoz/nlrZmkTQAeZjvgJGBX9S0MHIchB4wRiJCXNyqrKld5KbZ+bDYjhyJsPeL
	kz9+C6FiA0G7yG1PGyDlAaoITTrpDGbOS0fv5leKP+Iy/jp+sGsLJ+p4m8wOiZCU08bIM+MsmpegX
	VKZYcNxMU5IkJgS6rH78ZFW65LBU+YEEL8fC80qR1pxSasa+upWIOdSjeC3otjnoRqKrhUW3PmnvO
	0mKgZxww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQQY-00000003LLY-0ekG;
	Sat, 12 Dec 2026 16:58:30 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQQW-00000003LLF-0h9o
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 16:58:29 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1090817f8f.1
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 08:58:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797094706; cv=none;
        d=google.com; s=arc-20260327;
        b=OaAt/vHYYp5MVT6xEoiFp+V4l2tG02ONHLksvdlB736N4dnxOqUnpokP1vRC3qn9aO
         s6PxlX7Y8jDT5Wv/53XZxV2VIuPXZ7BBGcUs/th9H8yp+XWpaD17A4+J5d7C6NmzSKGn
         ZYh8/mAgRB6gJon/yNReDcRRdO6raDPvEA2KCq+Pf7CoQj6xHb09mJA6fUZ7IMEocXGd
         24codSaS0gpjfNG1arlkVR2c+jgfg9/OB7SUQu2vq+Xm0y1Kh0FGiO3gvuE17Rx+R0qU
         1FWW+sZLQwonaDeGlWMoeK0F6rEaBvQnHK3j7uqm1Xy42aih1hxIOezZub6lX7fqvE1V
         Pzyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qBoG+U0RCJmPOvnM5FFPLdwdFzkYfWn/zASt/uiTQ8I=;
        fh=F4m/U4jUA6qYXmnO+1KR9EE8CxIUHVx5yj7rlfmBQRc=;
        b=b60GcvaNVHPcA+SP806ndrmdDXhYx2Bp50EL9M+fjL5Zpb7AO7D+fcvq0FMnYho35v
         ouQOdvMvX6wT9jINr0k4ueuJxhDfnlS5w+Jz84MQUWlKQPRE6V9OXx/w49gZm5XSd1Xh
         DzBM/wwMT4RaNFOW5Z3lMqcyeveFVRCkz6OvAuaxOsP7ghAfrw516ublxpW53mr3x6IA
         PJxjkcVW3Qk4ieyot30XwuPpnO5NOw1phP5d2GhviVbRx/LmzlZGinm3cZ24uxKL6u1g
         6Wpz9tCNuUbGn/3d+P2aBF8Dmr779iMJVZwP2xHNHoe2TfKTDKt7M6vhsNJljMPrJ2AV
         vi8w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797094706; x=1797699506; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qBoG+U0RCJmPOvnM5FFPLdwdFzkYfWn/zASt/uiTQ8I=;
        b=jnn8yczsOhLPVdVkSytmyWW/vNu4I27bULFRJY8+DAkO3XA4sLBX4/MfO5fbQxdhIJ
         SXpBzfYEl9XccWJRaNtckN8N5NVuVxDVzeex5xWcfqZKtvN3xdJHAvMI5WmGWk8mSYZh
         oVGWv7/6bwy5nbJrKVVSAkutwe+P8t8KRe3yi0ZdVS0AZgUp0HaqdCHNcKxEQfu2t5ci
         H1SrW9frLsw4088Bvw5xabp0LRURizj4rYcoj/C4q0wbrKmZlpCv6KKy2+XgXPENH4Zd
         xFgvXBShqkmDiwivMNTy5hBGhPBl82reuu5A2J2vmjBmoj7slmfSZwTIORczbWreMT8l
         d9Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094706; x=1797699506;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBoG+U0RCJmPOvnM5FFPLdwdFzkYfWn/zASt/uiTQ8I=;
        b=ORwDqgbkdjzGTEqun7wGZ3FtOeU6llL6989A0M/qURSKnXCrEHq/spn7W4FM0OF/fB
         Jvuz28nArBey1pbDYltVVktjSMuRsTt0EwIUD95iPjOXcy3swef8Gg2/efC6mvJvaktO
         WY3EfTKnx6Joi47EZ91kw9GqW6LOPscAyp7vUFUP6hZUK21QezdTLG8biHVoCYMXuthC
         vDHwhvzr1Quvdbf4aO/QwpszA1zEW37jvNTmmkmpS5dgViyYkFD1DteasqGT6EiupiWI
         PuRWnTp89mZ+VpkSmdrYEX2IFPEJIoRWGseKhbXYicbNe+2E0pt/AMbzqFUbi4njkrjL
         /VQw==
X-Gm-Message-State: AB4q+uE/cfo9o7e9wc8jex/TsjCnSj2wIg/OqiIyj5ynrXA49pO0BqTk
	yO+DH0ZBIZgBuAvglPIJjlsfwxyZgwpURSSgqZx39CpHjhsqafHyHR569lXmiJyj4S1BdjUK9ki
	v8p9lnZClWIYu1En+sQgT7fPxgQoszalL4tFW8qLjsQ==
X-Gm-Gg: AZFdTZcPRXbZNUuzttG610zBHSmFE51Kv7KPsSRBOmZAxzopienNYQk8UAZ7FrKWdQP
	oibCOf36jYs30VxurpbfspuCFP2b04qilxQUXpksWkUbV/7+RMWvXIH8xAODcAd9g45h5nQnNW6
	gJaIv20vwQU18/avJPpCK5hhp1om+mUfEKZOI9Xkcv65hNuVMZnvJb02gc1AzYuEljFhL09twZd
	IphUnKyIAbPrG7lP1lavYV1JFfWTRDjFQ6WY7RPFKq1bwsjBBQ0kxEyZhfcpZPS6pkIfxhIB3WJ
	S08dTzYF5Qbquk2McGQBIievtYQgM0bUVpW4auzNNOWgP+nDHdWXZWwFg7ZFm47F8lhntYQtXE8
	VEVbLEVzweBWCjZGdZkdh6VjtDeUG4+ftZAfwTicjm2Lcp8xglfH1Un7PCw==
X-Received: by 2002:a5d:5d07:0:b0:4a7:ed95:7c95 with SMTP id
 ffacd0b85a97d-4e4e87544aemr4718357f8f.51.1797094706506; Sat, 12 Dec 2026
 08:58:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Stanislav Kobolev <anonaboba@gmail.com>
Date: Sat, 12 Dec 2026 18:58:14 +0200
X-Gm-Features: Aa3M54pDXcYqWZd3oDqiSgywEbvxknETYl9b7JA1nNnO_nu1iCFgb5j_zyJ8jcI
Message-ID: <CAB96pQX2z7z9_LR8E0-hq1vX4juU_ZXe=O1Mj8wJHBgG1nF8yA@mail.gmail.com>
Subject: [BUG] WD SN5000S (34230100): NVMe timeouts, resets and I/O errors
To: linux-nvme@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_085828_243044_321D7C1E 
X-CRM114-Status: UNSURE (   7.23  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

My WD PC SN5000S repeatedly times out and resets during normal use. I've
also had a couple of desktop freezes, but I don't have timestamps to
match the freezes to specific resets.

System:
- ASUS TUF Gaming F16 FX608JPR, Intel platform
- WD PC SN5000S SDEQNSJ-1T00-1002, firmware 34230100, PCI ID 15b7:5036
- Direct PCIe at 0000:6f:00.0; not behind Intel VMD
- Seen on stock Arch and CachyOS kernels, from 7.2.3-arch1-2 through
  7.3.7-3-cachyos-eac

From 2026-09-06 through 2026-12-09, I counted 13 timeout-triggered
controller resets in the kernel journal. Block-layer I/O errors were
logged at 11 of them. Both read and write commands timed out. The drive
sometimes appears as nvme0 and sometimes as nvme1; the boot log maps
all 13 resets to the same PCI address, 0000:6f:00.0. Most affected boots
had no suspend entry logged before the reset.

Example from 2026-12-09 (UTC+02:00), on 7.3.7-3-cachyos-eac:

23:46:28 nvme nvme1: I/O tag 808 (3328) opcode 0x2 (Read) QID 19
    timeout, aborting req_op:READ(0) size:131072
23:46:58 nvme nvme1: I/O tag 808 (3328) opcode 0x2 (Read) QID 19
    timeout, reset controller
23:46:58 I/O error, dev nvme1n1, sector 505557048 op 0x0:(READ)
    flags 0x80700 phys_seg 4 prio class 2

A similar timeout/reset sequence was reported with the same SSD model
and firmware on an AMD system with direct PCIe. I posted my findings
in that thread:
https://github.com/CachyOS/linux-cachyos/issues/1083#issuecomment-7655534117

I don't have a reliable reproducer or an APST/ASPM comparison yet.
I haven't collected the drive's SMART or NVMe error log. Which logs
or tracepoints would you recommend capturing at the next occurrence?

Thanks,
V9EQ

