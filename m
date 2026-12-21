Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43095606A684
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 05:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jiecoyOG;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AFoXzdmR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jmI/+QXIbympAoquGujpBDdUQFekZ71WTaai1q/B+Sc=; b=jiecoyOGUtJOAE2QmgBS0pLmSD
	kwmmhzu7lc6QhhbHXICsR3iwH0EQdJO4uaIWMZxDoX8oQu4Yz/lIlApgE9R+G4jzuktXNTfZPCzS4
	usqhJh0FIm7k7I9jK/pSCkeTxS/nOFN7zVDYP5bT588ku5UoH1c3vtYml8rf02ltYotilXg+2QoZN
	vZr17L48UJTHSYpeOuVpKjEhJiyseDW36k9fSrvVc22i9PV53U4v0oVaItCTtEPd08vrH5V6NBTEP
	97g/2LEg+MBdR5FgDhV51UN92naGrGNskRbMLiqFC0EDd3BdHGr0VEJm3cpGekUnYLi/ORIJMKuGv
	MxkcQ5PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWMT-00000007ETb-3IJQ;
	Mon, 21 Dec 2026 05:55:05 +0000
Received: from mgamail.intel.com ([198.175.65.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWMQ-00000007ET6-10cE
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 05:55:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797832503; x=1829368503;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=jmI/+QXIbympAoquGujpBDdUQFekZ71WTaai1q/B+Sc=;
  b=AFoXzdmRHgpQvCqRABNMiWKlFggBAXFCrq7nGnDNjJQTrfP+I81ZK5QB
   d8EBfrusW1fieWRKatm7sS/iVe6KyM546fzXW2T9rVKfPZ1jiQHQvIz3y
   JbNrWZzZLZuiFrzUuawkF4GmWhO1zxgbKgCuTgihGoQD7lkWl8VNIxCAP
   JBRfgMDnUqy2BRX9K/f0Cmohnc0IEzUWQX6mzg0BfI0YJSrqlzIE7aTnh
   Lo5GDIdbuFnw1IGgQiIkZcG0Z/CqhwamCSgQgr1Fmwk/NaPHVINs0kOON
   Z5V0iyYDAl/wlIJasv/+Udwqw68fLFyMmVs5f67f6zd1K9SD1Q3MN1rhU
   w==;
X-CSE-ConnectionGUID: hqnV9j8lS0CId84TAkWNvg==
X-CSE-MsgGUID: MGWuXs7NTdiWaCVYNeKGdg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6871509"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6871509"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:55:02 -0800
X-CSE-ConnectionGUID: pxjOtzWVSaGYwkk88F3kxQ==
X-CSE-MsgGUID: otSsyoM6QCGKxOjGuGlaEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18921230"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 20 Dec 2026 21:54:59 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfWML-000000000KZ-0NnI;
	Mon, 21 Dec 2026 05:54:57 +0000
Date: Mon, 21 Dec 2026 06:54:09 +0100
From: kernel test robot <lkp@intel.com>
To: =?iso-8859-1?Q?Ram=F3n_Jes=FAs?= Miranda <ramonjesusmiranda@gmail.com>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>
Cc: oe-kbuild-all@lists.linux.dev, "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org, linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH 1/2] nvme-pci: do not shut the controller down before a
 hibernation restore
Message-ID: <20261221065023.sb0P3e8h-lkp@intel.com>
References: <20261220075435.1269722-2-ramonjesusmiranda@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261220075435.1269722-2-ramonjesusmiranda@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_215502_373524_FFD6427E 
X-CRM114-Status: GOOD (  13.49  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ramón,

kernel test robot noticed the following build warnings:

[auto build test WARNING on next-20261218]
[also build test WARNING on linus/master v7.4]
[cannot apply to linux-nvme/for-next v7.4-rc7 v7.4-rc6 v7.4-rc5]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ram-n-Jes-s-Miranda/nvme-pci-do-not-shut-the-controller-down-before-a-hibernation-restore/20261220-075434
base:   next-20261218
patch link:    https://lore.kernel.org/r/20261220075435.1269722-2-ramonjesusmiranda%40gmail.com
patch subject: [PATCH 1/2] nvme-pci: do not shut the controller down before a hibernation restore
config: i386-randconfig-2200-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221065023.sb0P3e8h-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221065023.sb0P3e8h-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221065023.sb0P3e8h-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/nvme/host/pci.c:4187:13: warning: variable 'nvme_pm_restoring' set but not used [-Wunused-but-set-global]
    4187 | static bool nvme_pm_restoring;
         |             ^
   1 warning generated.


vim +/nvme_pm_restoring +4187 drivers/nvme/host/pci.c

  4182	
  4183	/*
  4184	 * Set between PM_RESTORE_PREPARE and PM_POST_RESTORE, i.e. while the boot
  4185	 * kernel quiesces devices before jumping to the hibernation image.
  4186	 */
> 4187	static bool nvme_pm_restoring;
  4188	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

