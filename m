Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D86606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 08:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eUvM1dgM;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P/GD59S/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tg7BF3NbDmka7I4bJ/uALW3D9gElSFACcgoYMal5c1w=; b=eUvM1dgM/CtCkgPnDz6soOBVOE
	D1n3YOx5Y6pkfAY37Hv6cXdJASDOvTaogh+Nctw5w30GnDGsw7E9tKwSgyNin9VE3ba3saVegtFpM
	N2lsnJL5IvKtAcD8IczYWnh+M/ExhPT64tZeTuBX1Z2IB2IAqW9KSQ88p1VtqpZ3NtiBZBVTm5G4C
	EYx248nT7v55QgMRF8LyqMalKcF8/NIfhS463qASBAuWHokE3glZElhY1LCaBGdJa3GyNNV56k4Xp
	CyZdjhuyJF6J6upb+LA4X2BUoVPa/uaI+jQKewUwHdqotRT5acYqpCy/ntCyGlxjKWJeyw3N5axk1
	9jAi/4Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSuF-00000001WoI-3Bvy;
	Fri, 18 Dec 2026 08:01:35 +0000
Received: from mgamail.intel.com ([192.198.163.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSuC-00000001Wny-47FO
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 08:01:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797580894; x=1829116894;
  h=date:from:to:cc:subject:message-id;
  bh=tg7BF3NbDmka7I4bJ/uALW3D9gElSFACcgoYMal5c1w=;
  b=P/GD59S/d4BAyBur4eGnBDzecy/kD/Y5cGkoznmAOZEgDQy8bLmSJiXQ
   /pV3E/8OjpoNwNGx7XXuAbj5udSfh35Ms1aG0vjj9uZknqheN1E+dGHBA
   ItPFgKfFhtb9ZoN2T8v94VUO5Na5cEWStp3XWu2ozx7HfCDyuPHkt9c3m
   3dtHDuZJDQ09Yf3dqBhJSaRfABt8s8ShbEG2jhxc9lZoLDSmp0s+cXs63
   lglrxZCn60J2BvHCGirK2GtcN1Q3TEyiGs5wC9ffMQyT8dkNtuZ4iCPJQ
   cjgrA9S57QYTDQxfdOS0ciZEt6w0LztSNhuD3D5zgvAxhsPNuQYolj0LA
   Q==;
X-CSE-ConnectionGUID: UmlW0BZTQ+eTY80iC3sJ3Q==
X-CSE-MsgGUID: OZ1+A9ICRoqATGtTit8trg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6704872"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6704872"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:01:33 -0800
X-CSE-ConnectionGUID: Q2GMRn37T5K+7sajnqknzA==
X-CSE-MsgGUID: +RTKOj1pSKmqldHv0lrruQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18216561"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 18 Dec 2026 00:01:31 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeSu8-00000000Pvb-227q;
	Fri, 18 Dec 2026 08:01:28 +0000
Date: Fri, 18 Dec 2026 16:01:01 +0800
From: kernel test robot <lkp@intel.com>
To: Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org
Subject: [linux-nvme:nvme-7.5-staging] BUILD SUCCESS
 58c6010493582146636235dc9c555798601f6ec2
Message-ID: <20261218160101.ncXvOc1s-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_000133_680926_B5B707AA 
X-CRM114-Status: UNSURE (   4.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.4 (-----)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: git://git.infradead.org/nvme.git nvme-7.5-staging
branch HEAD: 58c6010493582146636235dc9c555798601f6ec2  nvmet: reject an overflowing SLBA in the bdev I/O commands

elapsed time: 4866m

configs tested: 44
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
arc                     allmodconfig    clang-24
arc                     allyesconfig    gcc-16.2.0
arm                     allyesconfig    clang-24
csky                    allmodconfig    gcc-16.2.0
i386        randconfig-1000-20261217    gcc-14
i386        randconfig-1001-20261217    gcc-14
i386        randconfig-1002-20261217    gcc-14
i386        randconfig-1003-20261217    gcc-14
m68k                    allmodconfig    gcc-16.2.0
m68k                    allyesconfig    clang-24
microblaze              allyesconfig    gcc-16.2.0
mips                    allmodconfig    gcc-16.2.0
mips                    allyesconfig    gcc-16.2.0
nios2                    allnoconfig    clang-19
openrisc                 allnoconfig    clang-19
parisc                  allmodconfig    gcc-16.2.0
parisc                   allnoconfig    clang-19
parisc                  allyesconfig    clang-24
powerpc                 allmodconfig    gcc-16.2.0
powerpc                  allnoconfig    clang-19
riscv                    allnoconfig    clang-19
riscv                   allyesconfig    clang-24
s390                    allmodconfig    clang-24
s390                     allnoconfig    clang-19
s390                    allyesconfig    gcc-16.2.0
sh                       allnoconfig    clang-19
sh                      allyesconfig    clang-24
sparc                    allnoconfig    clang-19
um                      allmodconfig    clang-24
um                       allnoconfig    clang-19
x86_64                   allnoconfig    clang-19
x86_64                         kexec    clang-23
x86_64      randconfig-1000-20261217    gcc-14
x86_64      randconfig-1001-20261217    gcc-14
x86_64      randconfig-1002-20261217    gcc-14
x86_64      randconfig-1003-20261217    gcc-14
x86_64                      rhel-9.4    clang-23
x86_64                  rhel-9.4-bpf    clang-23
x86_64                 rhel-9.4-func    clang-23
x86_64           rhel-9.4-kselftests    clang-23
x86_64                rhel-9.4-kunit    clang-23
x86_64                  rhel-9.4-ltp    clang-23
x86_64                 rhel-9.4-rust    clang-23
xtensa                   allnoconfig    clang-19

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

