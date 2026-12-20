Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB93606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 06:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OHhjC+2u;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EJc0W/B2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KCNsMMHo93hurCIO4K8TWNLnGCmoBzrHQlRChCPZj5w=; b=OHhjC+2uIVcIuLXOszv+6faGa0
	VhRmec+lvMgu6ThEP2tzxIcn3TdOeXNK4EhPBESmaxIQUHSvOi745DBJ99+OrZFQuYBXk3uiyx0wx
	SwtKfVwPSMaNWBoAcNlmrr5NM+fcMlb+Gwen97Vy1/gnNWLO7PO2aOUe7tby7j4Ys1dZ0N7U+5n/s
	+QxmI1GRJY76rmlvNaCESThwQZOz8cENCqyHBh6Jx/tgn3TABudO/xID+Ql5lN+w6pYEsb9SUO6oF
	oIMPtzh8OBu01l/AilD95d6Ok1S7L1W4j4Hcu9/0mErjvUcsMjfCGi0vZ19i25yyNaVoWr3CNg7U1
	WRbb3BnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfAiv-00000005lCv-0qEk;
	Sun, 20 Dec 2026 06:48:49 +0000
Received: from mgamail.intel.com ([192.198.163.6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfAis-00000005lCc-32wL
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 06:48:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797749327; x=1829285327;
  h=date:from:to:cc:subject:message-id;
  bh=Ij6B0pI5mHVA7Cui87Ccf7MB/5GprJz9A5B2M+xI5fE=;
  b=EJc0W/B2DT9+CddADxaGJUNVRCSfQ3LB8VHuriAozxXVw6I2Bh5HjQHa
   0GBFDtYxxZfKGYCRhh0Xj8qvJ1CKBYbg9b2Kiv9u0LvqEtKRtLu+Vx/rd
   CWFP4YUpooWqalPFFrEux8rlRstF3ICPjd/jfDrfaNoJWnhsMxvb5bPE2
   GlgUclfBph0kGd+B8ah9O4JIeslXbR/M7Y5ajH7po4vE681O7E23n01Mr
   14BdMNNZM3wFvAJ27fByEOdd5pWxqmE/p3LtT0bWSIbZZaWn4mJyaVFp4
   UERAEtmioZODVz7TtSuxfCJBeYIlc6+TnszzqaaIjf1zTLE+xR2Nss4Er
   g==;
X-CSE-ConnectionGUID: EXCez+4STpSu63AS17suDA==
X-CSE-MsgGUID: pM20dTXtSNerAG9wRKACyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="201699"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="201699"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 22:48:46 -0800
X-CSE-ConnectionGUID: j5XqZiWuRMam00zvnn0dWw==
X-CSE-MsgGUID: k4s0uFlqSMOsb78KJXSbww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18921498"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 19 Dec 2026 22:48:45 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfAio-00000000UWr-1zuN;
	Sun, 20 Dec 2026 06:48:42 +0000
Date: Sun, 20 Dec 2026 14:47:58 +0800
From: kernel test robot <lkp@intel.com>
To: Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org
Subject: [linux-nvme:nvme-7.5] BUILD SUCCESS
 ea6873f4f0140a629038b9a8c6bc4f9b8aa3a22d
Message-ID: <20261220144758.e8qpRVK9-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_224847_162651_4DC2AB0D 
X-CRM114-Status: UNSURE (   4.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: git://git.infradead.org/nvme.git nvme-7.5
branch HEAD: ea6873f4f0140a629038b9a8c6bc4f9b8aa3a22d  nvmet-rdma: avoid reading the command buffer after reposting it

elapsed time: 4561m

configs tested: 40
configs skipped: 0

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                   allyesconfig    gcc-16.2.0
arc                     allmodconfig    clang-24
arc                     allyesconfig    clang-24
arm                     allyesconfig    clang-24
arm64                   allmodconfig    clang-24
csky                    allmodconfig    gcc-16.2.0
hexagon                 allmodconfig    gcc-16.2.0
i386                    allmodconfig    clang-23
i386                    allyesconfig    clang-23
i386        randconfig-1000-20261217    gcc-14
i386        randconfig-1001-20261217    gcc-14
i386        randconfig-1002-20261217    gcc-14
i386        randconfig-1003-20261217    gcc-14
loongarch               allmodconfig    clang-24
m68k                    allmodconfig    gcc-16.2.0
m68k                    allyesconfig    clang-24
microblaze              allyesconfig    gcc-16.2.0
mips                    allmodconfig    gcc-16.2.0
mips                    allyesconfig    gcc-16.2.0
nios2                   allmodconfig    gcc-16.2.0
openrisc                allmodconfig    gcc-16.2.0
parisc                  allmodconfig    gcc-16.2.0
parisc                  allyesconfig    clang-24
powerpc                 allmodconfig    gcc-16.2.0
riscv                   allmodconfig    clang-24
riscv                   allyesconfig    clang-24
s390                    allmodconfig    clang-24
s390                    allyesconfig    gcc-16.2.0
sh                      allmodconfig    gcc-16.2.0
sh                      allyesconfig    clang-24
sparc64                 allmodconfig    gcc-16.2.0
um                      allmodconfig    clang-24
um                      allyesconfig    gcc-16.2.0
x86_64                  allmodconfig    clang-23
x86_64                  allyesconfig    clang-23
x86_64      randconfig-1000-20261217    gcc-14
x86_64      randconfig-1001-20261217    gcc-14
x86_64      randconfig-1002-20261217    gcc-14
x86_64      randconfig-1003-20261217    gcc-14
xtensa                  allyesconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

