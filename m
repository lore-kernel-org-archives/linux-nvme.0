Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6872606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 09:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q9qwUFm1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HeZ0xj0D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q4AIaTcp5uUmqDmRpgCRYdxUOcmSJMO0jrcoFSRqvtQ=; b=q9qwUFm1OwPIuF
	Ec5KJWgol6TTmEeNNAfs5sf7gC2rq05bujYd0LmLv5qZaHRBbBYm+Iyu23tTfADlGxpdWgx0CHkkd
	3Gz9YkVtvl7fQ5aIgWSVoqVbSUZI2Rm6zt+8RBD2fP50aXUpFaWxtbuWZ84yrBP8XR2cN01RShOiU
	OPCYEArePJjsO9Ae4h5JW2kdbIJ+7qdnDOe6tVCVEvtdSyM3EZNhapwAEowxjeoRhxUhms3kCDsHi
	klER98/2LGrcj18PCuFJ9J8eJb+3TO5HuW+JFzP6Pyde/xLqCqLBIsJwuA4+edN+I4FFrgWmmdNMP
	MwUske3mfeXIKlExwS4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwPv-0000000AIyb-1acY;
	Tue, 22 Dec 2026 09:44:23 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwPs-0000000AIxk-1d4w
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 09:44:22 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38431138772so768220eec.1
        for <linux-nvme@lists.infradead.org>; Tue, 22 Dec 2026 01:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932659; x=1798537459; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q4AIaTcp5uUmqDmRpgCRYdxUOcmSJMO0jrcoFSRqvtQ=;
        b=HeZ0xj0DCYPkAyiIIxSk07cyCz1eK8ha4oLpLnN/Mxd98CqzhedXmtY/Sk2O2Qm8Ec
         lDYkpXZWU3nXHBD4VK3nbU+mfOg+rNQf6PUU0knDgkxJ7Pcqk5oaihNwHDIYshMLCEi6
         u/1DpzbEbIEC9ftdbbAxQkQZKCOhCkxBSDqfQPBCbSU1Q68eWFj1wvRmtE11xUuYQpnB
         Brb03TOS8lXUH0FuVyxTAkdw/HiX3N1zbBKpyTZ8dI52wF+9ENw4T6WCHcJdK7Kb4BNz
         /yxru4vijNlTNS2OkvNTBAPMQnw2qz1AULNZ1TWpBk71tffrUHFH2b8pA13h3vZiVDRO
         E95Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932659; x=1798537459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q4AIaTcp5uUmqDmRpgCRYdxUOcmSJMO0jrcoFSRqvtQ=;
        b=zLufduLUpkLgCLdy2fUKA4S4HCuZLSxucHxVVd6rY/qEi4f/ce0ZotuRBXOOp/ZClE
         qBM5Qzj4QLnj7OOaxnSCsRm16MS2WPm6n9oqwFIVPKWNwssuraRJE5MdvnGAbQBJ9X58
         HidahRHmOj/ZfoFOCliXKUo26xZZAxYgrF2TZLvG5eUNCSeJbByBvqVJ6CU6AaS00mZr
         PpKZfrHubmPx0f4boC9vxTZD59KKY7KqLmMxfBmBJLNc9zyky4+BfQFwzhhEzkMoBf7+
         OWX5gZwsXE5vDGdf8ZCSOch+gse70PNdRYQ/xnHBvX7Awvj/NbJTpRIoLRMp9ZnZ7KxA
         NYRQ==
X-Forwarded-Encrypted: i=1; AL+hErHr58pPvvv60Q9eOSa3e4lP6huCyU8xg8XKcoRpKnd/MFpkhXz0sa9Mo0/DpviQc9C2e3I9r1V30XGe@lists.infradead.org
X-Gm-Message-State: AB4q+uFk0DHEkJ+24cgFFdRuapk0YUzXbyy+JpCPPNXENBEqdEkPf8/u
	to+1PLdfX3D36DoGWeDM5kWRyGsCyGKaeZfap++MnNbB5VByL12hWGXLs5p+ejjs
X-Gm-Gg: AZFdTZc36d0SIANYQgzOpiu4SUvN9defobD8ndFkSRyLfWXQqbw0IjgXS2IKBxXbPB3
	rLDXSj/MuHaonnhTEWl4R7z/Jon8110gHGahFK2R6bcKF2cQXZkg2mSskBG6sdsAwUW65/rEUpp
	ELUKPy28FF4nFUWjG5SF7txVlDox+ViIJ6fPluFqbvfZ9TZiZZnc7HJwhnXPz/GFlPNR3Quud0+
	r3ajOW0wZYn7g9y0jzP3BiHgF8ttAZK/8aipYcoYOu3pjoxtcq6EW4QxT6iPOPckbq+JnkLSDKJ
	BiMjkxd7SJcTHVWnPoCNhR2zNBgoFdYSZfvKInXL4MbB6uJCBwyyEK0jIyZ9Fsh/HJKyWbMhou9
	E8nr1S6ldF6kA50BTJuJnfkQpEwhPDrA664uHef437zN+FSkWnLoFgi0++96FGhyLLTmFKrFAli
	yHKC+2B3tuKzXtn5AouAIK6Wgy52UmyRWgauGyGQgUf8yfwbVrra0gM0NDeIDvFX6MPm6Ax63sp
	JfZejgWSvYUWwiZ8XwfBM7uiKRmF+9oKTpWpQOirDh0EfyGwULrW8pB/oHpM9pRSq9oOw4CrMVS
	PGukp4jr6dxe4qtTw9CYtPm+eWv3EUciM8SOwrU+cl38ECThS4kPYWPO6C9TraSwJR42XPFUucG
	or5biGqqnFgEAm848Nz8tBg/cApS7QrtUWwT60dWXnZX6wz3EazL9
X-Received: by 2002:a05:693c:2211:10b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38b2790ab01mr1400982eec.20.1797932659309;
        Tue, 22 Dec 2026 01:44:19 -0800 (PST)
Received: from greatness.localdomain ([117.205.38.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm31113080eec.22.2026.12.22.01.44.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:44:18 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: devnull+me.7xz.dev@kernel.org
Cc: hare@kernel.org,
	hare@suse.de,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	linux-nvme@lists.infradead.org,
	me@7xz.dev,
	mykola@meshstor.io,
	sagi@grimberg.me,
	stable@vger.kernel.org,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: Re: [PATCH] nvmet: check the TLS PSK identity against the Connect data
Date: Tue, 22 Dec 2026 09:44:00 +0000
Message-ID: <20261222094400.206089-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221-nvmet-psk-identity-fix-v1-1-917fc58ced1d@7xz.dev>
References: <20261221-nvmet-psk-identity-fix-v1-1-917fc58ced1d@7xz.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_014420_429985_EFB94044 
X-CRM114-Status: UNSURE (   9.01  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested in QEMU/virtme-ng on nvme-7.5 (aa83af9da4f6), with this patch on
top of "nvmet: tie I/O queues to the admin queue's authentication" v3.

Setup: one nvmet-tcp port requiring tls1.3 with two subsystems, each
allowed to a single host, both hosts' PSKs inserted into the .nvme
keyring, tlshd from ktls-utils 1.3.0, hosts connecting over 127.0.0.1.

Without the patch, a host that holds host-b's PSK can send a Connect with
host-a's NQN, gets a controller for subsys-a and reads its namespace:

  nvmet: Created nvm controller 1 for subsystem ...:subsys-a for NQN
    ...:host-a, TLS.

With the patch:
  - host-a with its own PSK -> subsys-a: connects, I/O works.
  - host-b with its own PSK -> subsys-b: connects, I/O works.
  - host-b's PSK claiming host-a -> subsys-a: rejected at Connect:

    nvmet: connect by host ...:host-a for subsystem ...:subsys-a: TLS PSK
      identity does not match

This exercises the nvmet_alloc_ctrl() check on the admin Connect. As you
noted, the nvmet_execute_io_connect() path is not reached in this test,
since the host is rejected at the admin Connect first; I did not find a
way to exercise the I/O-queue check independently either.

Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>

