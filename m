Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B4A606A32F
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 14:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gd4+mSed;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I22NHnt8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/ufdpBrBeozla09f1bSkovk3fOh7UwJiIZ2k2J9gXQw=; b=Gd4+mSedIMouswlMdQTdMxei2f
	uvfA95hWXOnUrRYrm6JoZ8YUD6rmrOlo4Vbxh7ZCv+3v4kEplA4bZqkx1+5GCuLgEEpY4klqfCeY+
	HCqFGXJUKuTi0Z9d0EMgKhQrRPWqvTSpvqcmIADxvmZyDa021Mht1GJZTH1R+wxgZHfXMmCA5BOc/
	78hfPFdZr4wDQBVqg6x7J/3GomnlQqJdyW97F5jejWT7KkmytWZV+JxXoF1NiwhlWY1dtIG4spDXt
	1MDnK2Y7aJnh9NNkgVI2omTPzACafp75gvSPgAL0BT3BhCmgb6mpMrpBCyDiiWmJIVxKX/3RVCUUx
	0lEHLbRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfA0-0000000FX04-2i5x;
	Thu, 10 Dec 2026 14:30:16 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf9x-0000000FWzi-3wUC
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 14:30:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796913014; x=1828449014;
  h=date:from:to:cc:subject:message-id;
  bh=/ufdpBrBeozla09f1bSkovk3fOh7UwJiIZ2k2J9gXQw=;
  b=I22NHnt8GxMQzcOe71mUDUWuYrQ4sRYkcaBesNF1spyam103DuSfaowP
   K3zqnEce2jSguhmzf02po7swdJ6ICOK4tLt3hG4EcAfSu7sd2kCxwZe8k
   FfVqP0zU2NOx+AR3O0AziJlCvS7gfOxXHP1aAwFZ9qvhFBZpcnDCzJ6EB
   JnNX5HlQHVb/RyfPhtOm/wD1AmMA77pmIP5kJGEhp0lYySWQZzT1tIfGI
   wbXsvZyMr4eZ1G6Ki6A2BT+CPG0x6dRDIxv8rq0u00fnM5/eFhwQpcUWg
   8XnPVG/aUCjJAjcbGDppdObJtDNoZODL6+nXVz4mAhz15lsninBmcRSZU
   A==;
X-CSE-ConnectionGUID: OH6e5XtFTj6sz4u2jd7MEg==
X-CSE-MsgGUID: yLUTzpoWSV+N2HksPSsY9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5815591"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5815591"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:30:13 -0800
X-CSE-ConnectionGUID: 29o5Bz5xQvSELwyJJhyoIA==
X-CSE-MsgGUID: OiPSlkOlTqiOps1o/QHUHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15614433"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 10 Dec 2026 06:30:12 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbf9t-000000006J7-30D8;
	Thu, 10 Dec 2026 14:30:09 +0000
Date: Thu, 10 Dec 2026 22:29:09 +0800
From: kernel test robot <lkp@intel.com>
To: Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org
Subject: [linux-nvme:nvme-7.4] BUILD SUCCESS
 13af0fe8022a9cf906af214600e885f3bf9e9676
Message-ID: <20261210222909.LxER8C8b-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_063014_014306_6969FB34 
X-CRM114-Status: UNSURE (   4.47  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.2 (-----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: git://git.infradead.org/nvme.git nvme-7.4
branch HEAD: 13af0fe8022a9cf906af214600e885f3bf9e9676  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Micron 2200

elapsed time: 1346m

configs tested: 76
configs skipped: 12

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-19
arc                               allyesconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
loongarch                         allmodconfig    clang-19
loongarch                          allnoconfig    gcc-16.2.0
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-19
nios2                              allnoconfig    clang-24
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-19
openrisc                           allnoconfig    clang-24
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-19
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-19
powerpc                            allnoconfig    clang-24
riscv                              allnoconfig    clang-19
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-19
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-19
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sparc                              allnoconfig    clang-19
sparc                              allnoconfig    clang-24
sparc64                           allmodconfig    clang-20
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-19
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
x86_64                             allnoconfig    clang-19
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261210    gcc-13
x86_64      buildonly-randconfig-1001-20261210    gcc-13
x86_64      buildonly-randconfig-1002-20261210    gcc-13
x86_64      buildonly-randconfig-1003-20261210    gcc-13
x86_64      buildonly-randconfig-1004-20261210    gcc-13
x86_64      buildonly-randconfig-1005-20261210    gcc-13
x86_64                                   kexec    clang-22
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-19
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

