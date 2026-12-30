Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EEB2606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 03:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U3PzHLDL;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=GhSzsWZh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IL7GzhQ3XSnyIrSip450JyRV+7K0btK5CLHI40htv58=; b=U3PzHLDLl/VoJP
	Rfz/vxsqtFn93/E9OcGAnimqJAvGnRasoZew7Z5zT6RFh3xDVU+QZ8Xc28masJn/0dXrhNPOIMdgB
	4yYgp7G2ZMWH894U541OH6ohj934g48MA0ybbyIb6GN4n+6BejiHSfHV2veWumq+N/Zl9rEncQggq
	jHfFJ2IOJFHyoRlgx2EsCFF0QBRg1DbdEYb3HsowzeF4nKOZIf00mhWlY/nMSYGoEHINeU2vE7TW9
	fKGEzDe0DHpkWOUea88Qay6sbBSFBZCwzAAyOf3QMoVkFTB0IfMTsvEJtB4I6UfHE1jeRnQBsJa1J
	Ck31j91+ZCzLz4teC/zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xik86-00000004ypp-0Kma;
	Wed, 30 Dec 2026 03:13:34 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xik82-00000004ypO-22wo
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 03:13:31 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2972242eec.1
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 19:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1798600409; x=1799205209; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IL7GzhQ3XSnyIrSip450JyRV+7K0btK5CLHI40htv58=;
        b=GhSzsWZhgTdIZCLVyNDXdyLooSmrjL0y2nfqoT+gPhMtgbCPOlnY3l+IHMdnvY6DN/
         6WBx6EIA6+lUahpaq72BeRgGSmQV5pd/mjHjI2xeafhdcexB4tGmh87klgb+qwcnOptl
         vk9R640vdaiMswGTKZNoyvSP9EZJPWbe+runW42ndH6K1bnLCIi60Bs46mWyrw8QYVz/
         g/7rul0a8XJeJaxfviSuNl0rNAcToKOq1WiUsDa2ac4/FkDdOlaOxIW3CKVevmeqW7mq
         lomhS3k54BLxxrl17qLIkLp1OsNlH8qLXA8h6hefloinxZYYH6KGWy0c9Ma1r2P7Q7Sy
         GBNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600409; x=1799205209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IL7GzhQ3XSnyIrSip450JyRV+7K0btK5CLHI40htv58=;
        b=usVez3NouDxhbOQL4oQRlT3lBpeKX7DI79YGCS/cHSE0JYrNvXqAkS1Ueeq6VESzfo
         glupyGmy6lGFhnSIrVKnWlEuHmjUbFedEqfWXDIeoDlhrkd54Jtr4BXahpNe30Hil7gl
         ciGGilbih+haicDXRY6fVe4ntiZcGP030idlClGhlfhAIxmDCg1KXcp85O339KYZ2w/k
         SQvjZYbPvmjppB0ApbY5WyedMXL9kSCfgY/VRvf8BW+CPdid9YOSggIponTxYeAE0Qxm
         2DVLKyaf5+PU10DuQ1v5o7QSk+0mZ3e5pI/2uU11XH41ZMOEcDX5phYA6DCgL96alYck
         BTwg==
X-Forwarded-Encrypted: i=1; AL+hErGf0fwI2CoP+CSJGgdMXWPNOwgD5cKH7spRc+oEc0o/xqRTNRBDQOANO6VpsDob39q7XIk/dc49FaxB@lists.infradead.org
X-Gm-Message-State: AB4q+uEjEEjD9gj7Iij1sm8vVJ0dlVl5XeaSYGIoWP+LSXK8F+w56APr
	1gsIbuJwPelHNYsi8BcLaDUrSvmQQjU+m7N05hj3BZ8DHZFQfifjE58O/F41Ep4kY7A=
X-Gm-Gg: AZFdTZcpYc6HF74Y0ZLC6hLQz2tmGuYJ7EFudiLCFhzMcbTfJEKNz/xOUc8pkbObKLS
	fMSUJKaPJv9ROZyulz6G9pnTEq03yVavxoTPXeIT9aQJ++OPnCCw0e6oKWVTr51azfXE6z0jalg
	9qLEOiMpjKXr83rvmEG8JDmR3QiR8UBx51eH311VrAEc/uoFVSMTPEHdxyyrGhvJsmMd+tK3mZ6
	h3O4L4GWghx91nHh0fxPiB1d+qPCX88kzBAEcoePUFlmCZGpxbtxX26criK8E6PM+Y8rlccADfK
	wMUeBt/8Y+7cKEqPDwXFqwv4odLnaXCvz6d6MCv3uClmOBz9uqiomk1G8SVCnUGJf8x9GBtIoC8
	DFT7nPXp2R8c55TxlYFYr4ughXXvQ9zxwSMY8SPX5z2C0T5ZJtFFNRud7ze/ilaMsE8nYPkbtW/
	AIxchW2cm5VyLboOOGBEeP9OPucisQnWybfbXRDLIdwluHuF0hfluN3TTwXjQhjVAX5vx8GMC63
	Q+wNcaLKrmnpbt/2Il8xbs+QiLDvboO8rg/fbsWE4uTbZoP9WaXy3JFNYw/lwWATSx9uOwNnh7E
	rF2ELohkLPsDzfbqDv/vRr4VWkx9PlXqT3VVTIKBPigAyk8CiRK4+QsE4FjLW59yg+VVLt9Q0WV
	tzlGzGQ/rTQy47XWuqXHv
X-Received: by 2002:a05:7301:2f85:b0:38a:9ce4:6c9 with SMTP id 5a478bee46e88-38b27905209mr42932633eec.8.1798600408863;
        Tue, 29 Dec 2026 19:13:28 -0800 (PST)
Received: from MBP-Saravanan-D.civet-hops.ts.net ([67.208.231.220])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm47614504eec.26.2026.12.29.19.13.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 19:13:28 -0800 (PST)
From: Saravanan D <saravanand@crusoe.ai>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	nilay@linux.ibm.com,
	linux-nvme@lists.infradead.org,
	dwagner@suse.de,
	hare@suse.de,
	sagi@grimberg.me,
	kbusch@kernel.org,
	iyamahata@crusoe.ai,
	kiyer@crusoe.ai,
	ganbalagane@crusoe.ai,
	sjpark@crusoe.ai,
	bchen@crusoe.ai
Subject: Re: [PATCH blktests v2] nvme/081: test the per-queue io_cpu sysfs attribute
Date: Tue, 29 Dec 2026 19:13:01 -0800
Message-ID: <20261230031312.7696-1-saravanand@crusoe.ai>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <avglC5DZBx6_P0M5@shinmob>
References: <cover.1794015622.git.saravanand@crusoe.ai> <20261107095350.98072-1-saravanand@crusoe.ai> <7a2bcf1c-990f-46fa-badd-dc1b14dfa96f@linux.ibm.com> <20261110115005.47367-1-saravanand@crusoe.ai> <avglC5DZBx6_P0M5@shinmob>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_191330_541292_74F1FDDF 
X-CRM114-Status: GOOD (  10.31  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 14, 2026 at 06:10:24PM +0900, Shin'ichiro Kawasaki wrote:
> Thanks for the patch. It looks good to me. I would like to wait for the
> corresponding kernel side patches get applied. Please ping me when the
> kernel patches land on the Linus master branch,

Both kernel patches are now in Linus' master branch. They were merged
on December 22 for v7.5-rc1.

  1545ae39e2c2 ("nvme: add per-queue sysfs directories")
  524994430562 ("nvme-tcp: allow setting per-queue io_cpu through sysfs")

nvme/081 has been taken by the tbkas test since I posted v2, so I will
send a v3 in this thread. It is rebased on the current master and
renumbered to nvme/086, because 084 and 085 are used by patches already
on the list.

Thanks,
Saravanan D.

