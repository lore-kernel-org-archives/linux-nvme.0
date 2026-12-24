Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5307D606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 07:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qpr+Eauv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:From:Subject
	:Message-ID:Date:MIME-Version:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HQ3ThWQPzdUEVc/ec2o24wceT2t3VpYH4KFrbljSPIc=; b=Qpr+Eauv64Vq5cXmMp45pRn6LH
	c26z5MBwbdSEvs8vlAIxaW8orNyXDZpXh+ECMtxaClbrXPS9PGgSSP+u2kC+vd2KaYKv2JvxY13Q2
	vxyOQoy+5RjeArjd1rAU1vgeMzTIKRdldrywicnSioRF9kJm2UUal5SSV+gtHG3AYTF4+MdnkIkfK
	kGE5dQdlA4GLSPfPlSl1r8PIJq78di1kxAevxS1ef0teE6msyeHvrNTJJ4dWH/YJOSpT9nS7G6eUK
	ICON4KEi+umenRG2C6ga+IZFktiVI+QAbYAJHf8n3dBQnp5huxSD2ewgCtN1rzNot+1RL+1Yh/1/T
	IMvbAERA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdDj-0000000Ebyy-0H64;
	Thu, 24 Dec 2026 07:26:39 +0000
Received: from mail-oi2-f8.google.com ([74.125.231.200])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdDf-0000000EbyL-2krd
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 07:26:37 +0000
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-586319a7a83so1119142b6e.0
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 23:26:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097194; x=1798701994;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQ3ThWQPzdUEVc/ec2o24wceT2t3VpYH4KFrbljSPIc=;
        b=gPeGLOYUxyiML2JRfRDOJd2wO2muV8lxPNSq2cs5TXoaJa76HyWPaAcjwHOJxK4vT6
         1IpBsFHZNcwLFgsgkU/8uG3SuY6lQ2bOlnt6W+R/N90CmY/BfhFr3eYDGlbm2QogOmz/
         MynWC+ImQS8xJBHQ6uT8raPS8PpE7x7YCAFTpXCzeuNSu7TLsk6IY8L9bbSkUVrtIpJQ
         POpDpicfXD/QtV0VL5tQ8U70WTZh+EFRBS2X+l7tsRWefnpfD6ZL8b0PeRPRooWo/b/S
         /RMw5zNGI3BQ2me4E1Y+M8ISNAb9doRcLu/7huOWSXQpIcfg0RTHbgZbwHdKUUjpAnOH
         K2CQ==
X-Forwarded-Encrypted: i=1; AL+hErFtnKlqZ32mErl6R/l5qbC6cLXUB5lVikHASdFQKWQPB7PxriWDO0PkDRPMEsFfL5cypQHqgPQThIQJ@lists.infradead.org
X-Gm-Message-State: AB4q+uHsFXhHru+7lu+8ffdwroBZRS+j7RfTehGiqCRFrTxu6L2htFKI
	8aeKubWfHzbaSzbrjs/4LSCVRoDOEjqI4/TpWpvj6KsFiPcemy6tRxQtajyt28B6LvHcciUgncs
	1ymUeB0deOCYJwrjRyXH6AOTiffIDpBWuAR45QFFxilPm/gYvxURBzJRiF9s=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1905:b0:57f:446f:836d with SMTP id
 5614622812f47-589a2d3c51bmr6914867b6e.27.1798097193997; Wed, 23 Dec 2026
 23:26:33 -0800 (PST)
Date: Wed, 23 Dec 2026 23:26:33 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2cc929.649a30c8.2d8e6e.055b.GAE@google.com>
Subject: [syzbot] [nvme?] [integrity?] [lsm?] possible deadlock in
 process_measurement (7)
From: syzbot <syzbot+b1fbeeb94ad1e9725112@syzkaller.appspotmail.com>
To: chaitanya.kulkarni@wdc.com, hch@lst.de, kch@nvidia.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, 
	sagi@grimberg.me, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_232635_731980_69CAF6FA 
X-CRM114-Status: GOOD (  10.72  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    f0457033b41d Merge tag 'wq-for-7.5' of git://git.kernel.or..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=107eaa87580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=dd37a710e817b5b9
dashboard link: https://syzkaller.appspot.com/bug?extid=b1fbeeb94ad1e9725112
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-f0457033.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/db15058cc78f/vmlinux-f0457033.xz
kernel image: https://storage.googleapis.com/syzbot-assets/ebc50b753a0d/bzImage-f0457033.xz

The issue was bisected by AI to:

commit d5eff33ee6f80864d889d64fd3f6ea7b78dd1b24
Author: Chaitanya Kulkarni <chaitanya.kulkarni@wdc.com>
Date:   Wed May 23 04:34:39 2018 +0000

    nvmet: add simple file backed ns support

reasoning:      https://syzkaller.appspot.com/ai_job?id=96e9dc7a-00f8-4679-a4bc-af90e19979d7

AI-generated root cause summary:
A circular locking dependency exists among &ima_iint_mutex_key[depth]
(iint->mutex), &p->frag_sem (configfs_fragment->frag_sem), and &subsys->lock
(nvmet_subsys->lock) when a custom IMA policy measures configfs files.
nvmet_ns_enable() holds subsys->lock (and is invoked from
nvmet_ns_enable_store() holding down_read(&frag->frag_sem) and
down_write(&nvmet_config_sem)) across nvmet_file_ns_enable() ->
filp_open(ns->device_path, ...), which triggers ima_file_check() ->
process_measurement() and locks iint->mutex before file_check_backing()
validates the file type. Meanwhile, when a non-readable configfs file is opened,
process_measurement() holds iint->mutex while ima_calc_file_hash() calls
dentry_open(..., O_RDONLY) -> __configfs_open_file() ->
down_read(&frag->frag_sem), and nvmet_ns_device_path_store() acquires
subsys->lock under down_read(&frag->frag_sem). With a waiting
down_write(&frag->frag_sem) from configfs_rmdir() or
configfs_unregister_group(), the same frag_sem and iint->mutex instances can
form a real 3-way deadlock.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=b1fbeeb94ad1e9725112

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+b1fbeeb94ad1e9725112@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: d5eff33ee6f8 ("nvmet: add simple file backed ns support")

bridge0: port 2(bridge_slave_1) entered disabled state
bridge0: port 1(bridge_slave_0) entered disabled state
nvmet: adding nsid 1 to subsystem testsubsys
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L     
------------------------------------------------------
syz.5.324/7437 is trying to acquire lock:
ffff888026af6270 (&ima_iint_mutex_key[depth]){+.+.}-{4:4}, at: process_measurement+0x5ab/0x23c0 security/integrity/ima/ima_main.c:319

but task is already holding lock:
ffff88804cc49868 (&subsys->lock){+.+.}-{4:4}, at: nvmet_ns_enable+0x4f/0x660 drivers/nvme/target/core.c:592

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #2 (&subsys->lock){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       nvmet_ns_device_path_store+0x53/0x1b0 drivers/nvme/target/configfs.c:547
       flush_write_buffer fs/configfs/file.c:207 [inline]
       configfs_write_iter+0x302/0x4e0 fs/configfs/file.c:229
       new_sync_write fs/read_write.c:580 [inline]
       vfs_write+0x6af/0x1040 fs/read_write.c:672
       ksys_write+0x12a/0x250 fs/read_write.c:724
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (&p->frag_sem){.+.+}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       down_read+0x94/0x4c0 kernel/locking/rwsem.c:1584
       __configfs_open_file+0xe8/0x9c0 fs/configfs/file.c:304
       do_dentry_open+0x674/0x1470 fs/open.c:1010
       vfs_open+0x8a/0x400 fs/open.c:1117
       dentry_open+0x71/0xd0 fs/open.c:1159
       ima_calc_file_hash+0xe1/0x380 security/integrity/ima/ima_crypto.c:269
       ima_collect_measurement+0xa8b/0xcd0 security/integrity/ima/ima_api.c:309
       process_measurement+0xea8/0x23c0 security/integrity/ima/ima_main.c:427
       ima_file_check+0xbf/0x110 security/integrity/ima/ima_main.c:688
       security_file_post_open+0xc4/0x210 security/security.c:2785
       do_open fs/namei.c:4975 [inline]
       path_openat+0x16af/0x2640 fs/namei.c:5138
       do_file_open+0x20e/0x430 fs/namei.c:5167
       do_sys_openat2+0x163/0x1d0 fs/open.c:1501
       do_sys_open fs/open.c:1507 [inline]
       __do_sys_openat fs/open.c:1523 [inline]
       __se_sys_openat fs/open.c:1518 [inline]
       __x64_sys_openat+0x12d/0x210 fs/open.c:1518
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (&ima_iint_mutex_key[depth]){+.+.}-{4:4}:
       check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x1528/0x1f40 kernel/locking/lockdep.c:5288
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       process_measurement+0x5ab/0x23c0 security/integrity/ima/ima_main.c:319
       ima_file_check+0xbf/0x110 security/integrity/ima/ima_main.c:688
       security_file_post_open+0xc4/0x210 security/security.c:2785
       do_open fs/namei.c:4975 [inline]
       path_openat+0x16af/0x2640 fs/namei.c:5138
       do_file_open+0x20e/0x430 fs/namei.c:5167
       file_open_name+0x1eb/0x490 fs/open.c:1459
       filp_open+0x2e/0x50 fs/open.c:1476
       nvmet_file_ns_enable+0x97/0x460 drivers/nvme/target/io-cmd-file.c:41
       nvmet_ns_enable+0x44e/0x660 drivers/nvme/target/core.c:610
       nvmet_ns_enable_store+0x11e/0x160 drivers/nvme/target/configfs.c:748
       flush_write_buffer fs/configfs/file.c:207 [inline]
       configfs_write_iter+0x302/0x4e0 fs/configfs/file.c:229
       new_sync_write fs/read_write.c:580 [inline]
       vfs_write+0x6af/0x1040 fs/read_write.c:672
       ksys_write+0x12a/0x250 fs/read_write.c:724
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  &ima_iint_mutex_key[depth] --> &p->frag_sem --> &subsys->lock

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(&subsys->lock);
                               lock(&p->frag_sem);
                               lock(&subsys->lock);
  lock(&ima_iint_mutex_key[depth]);

 *** DEADLOCK ***

locks held by syz.5.324/7437: 6, on CPU#3:
 #0: ffff88803a1360f0 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x2aa/0x380 fs/file.c:1435
 #1: ffff888025e7a478 (sb_writers#24){.+.+}-{0:0}, at: ksys_write+0x12a/0x250 fs/read_write.c:724
 #2: ffff88803cdb2280 (&buffer->mutex#2){+.+.}-{4:4}, at: configfs_write_iter+0x76/0x4e0 fs/configfs/file.c:226
 #3: ffff88803ee55e70 (&p->frag_sem){.+.+}-{4:4}, at: flush_write_buffer fs/configfs/file.c:205 [inline]
 #3: ffff88803ee55e70 (&p->frag_sem){.+.+}-{4:4}, at: configfs_write_iter+0x218/0x4e0 fs/configfs/file.c:229
 #4: ffffffff91192188 (nvmet_config_sem){+.+.}-{4:4}, at: nvmet_ns_enable_store+0xa5/0x160 drivers/nvme/target/configfs.c:746
 #5: ffff88804cc49868 (&subsys->lock){+.+.}-{4:4}, at: nvmet_ns_enable+0x4f/0x660 drivers/nvme/target/core.c:592

stack backtrace:
CPU: 3 UID: 0 PID: 7437 Comm: syz.5.324 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_circular_bug.cold+0x178/0x1be kernel/locking/lockdep.c:2087
 check_noncircular+0x146/0x160 kernel/locking/lockdep.c:2219
 check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x1528/0x1f40 kernel/locking/lockdep.c:5288
 lock_acquire kernel/locking/lockdep.c:5942 [inline]
 lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
 __mutex_lock_common kernel/locking/mutex.c:646 [inline]
 __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
 process_measurement+0x5ab/0x23c0 security/integrity/ima/ima_main.c:319
 ima_file_check+0xbf/0x110 security/integrity/ima/ima_main.c:688
 security_file_post_open+0xc4/0x210 security/security.c:2785
 do_open fs/namei.c:4975 [inline]
 path_openat+0x16af/0x2640 fs/namei.c:5138
 do_file_open+0x20e/0x430 fs/namei.c:5167
 file_open_name+0x1eb/0x490 fs/open.c:1459
 filp_open+0x2e/0x50 fs/open.c:1476
 nvmet_file_ns_enable+0x97/0x460 drivers/nvme/target/io-cmd-file.c:41
 nvmet_ns_enable+0x44e/0x660 drivers/nvme/target/core.c:610
 nvmet_ns_enable_store+0x11e/0x160 drivers/nvme/target/configfs.c:748
 flush_write_buffer fs/configfs/file.c:207 [inline]
 configfs_write_iter+0x302/0x4e0 fs/configfs/file.c:229
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:672
 ksys_write+0x12a/0x250 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7feb46fa9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007feb47ebe028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007feb47235fa0 RCX: 00007feb46fa9c99
RDX: 0000000000000001 RSI: 00002000000003c0 RDI: 0000000000000007
RBP: 00007feb4703d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007feb47236038 R14: 00007feb47235fa0 R15: 00007fff4ca57538
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup

