Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B392606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j9mumDdE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:From:Subject
	:Message-ID:Date:MIME-Version:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9NhKykTK1yTi4AK0ONeUgmOF6S9GsNKLzPHBGHzcqSY=; b=j9mumDdE8mEpr6SyHvL0yepNvN
	4HoJLbZDF6nUBRPVCnvCWqwKzKgNv8uWOymkuylbcjnTog/SyR4b3VgY70ywBPk1Cy377Y3yTlcFO
	vgsO9DzgJhFceqLZL2JTL+Wz1ZAQulNYtcUHwF9FNPXShbjq6BI1fybUmWgPp8utF0rYPAeA/3bqj
	C58QdnOgp5owWezKPQzeiCvL+/DMTwu6KXnAOFRvMIjOfE7aLgCc191AkTM5aqkB6ZbmIzvTCiuDI
	32QyF85gCljVXsaZ1y2E07h/pqBTtI9CAC9jl9ZpK6OAZMa2F9XVAsLAKjBewjOZ5XxmRjC9I98KS
	7181Exeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJUP-0000000CQ8x-1ZYB;
	Wed, 09 Dec 2026 15:21:53 +0000
Received: from mail-oi2-f9.google.com ([74.125.231.201])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJUM-0000000CQ8M-1QA4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:21:52 +0000
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-56d3169ad31so167831b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:21:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829708; x=1797434508;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NhKykTK1yTi4AK0ONeUgmOF6S9GsNKLzPHBGHzcqSY=;
        b=EdTleri3DI66p+tM9OSLiTlpC2qC7Wj5ZA8d2U+mieAjEFJhEOPCJYw6KZYjizEOIi
         8+PkwgpABRkcEmcYXrVFcFsBEhatQwN1X8wjpoMzHxWqd8FK/AOhP0nDukLKac8BCO4V
         q+QOuW9JG+OSoYj98ztf85YYpl9Yk+T33kMey1WYAQkDDQfywTZKjEvhZGU4DIfJAiQp
         cjlZv9CzrHCIC9JuAYfyzJAyme6V51uE+vtSXGX99EaFgsZcgMlGwputFItDB2wRlU6D
         wzuBM39wzJBplhX+yctITYkeMvQyG1Q25vBoU6bQFDbsFUJk3/Caoxtx9BjbbpPHRxOo
         x6lA==
X-Forwarded-Encrypted: i=1; AL+hErHX82GwT3VEyzZd9krN3iiAE80xhmLYYh2z3A2xQwb0oIHpbYaq9+bxB5z2pU2g7/2fguvWDngyxlGnxL46nJo8@lists.infradead.org
X-Gm-Message-State: AB4q+uFcNAzY19j377kqaKOGTGx5F0QZa107kWZw5rOBFNXkSA6AZCSU
	M5+r8KcesX8u3o6Ke/ouobdRDCGrR5sHIOi7aQGYSEF4L0AQYghcSWthYDgyou2AlCfUxn5zFwt
	+qSZJD5yWwF9WA06ds4kkLprGfYlD9/aTqeBf30zkBTLks8rPeofiYhhGSEM=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2381:b0:4d6:90d4:6bd with SMTP id
 5614622812f47-57f93e188a7mr2033416b6e.47.1796829708427; Wed, 09 Dec 2026
 07:21:48 -0800 (PST)
Date: Wed, 09 Dec 2026 07:21:48 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b19720c.dec3c7f9.a976.0001.GAE@google.com>
Subject: [syzbot] [bluetooth?] WARNING in delayed_work_timer_fn (3)
From: syzbot <syzbot+3f03ad6e39362d06f35c@syzkaller.appspotmail.com>
To: catalin.marinas@arm.com, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	luiz.dentz@gmail.com, luiz.von.dentz@intel.com, marcel@holtmann.org, 
	mark.rutland@arm.com, osama.abdelkader@gmail.com, 
	penguin-kernel@I-love.SAKURA.ne.jp, penguin-kernel@i-love.sakura.ne.jp, 
	syzkaller-bugs@googlegroups.com, will@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_072150_387469_74A42349 
X-CRM114-Status: UNSURE (   9.53  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git for-kernelci
console output: https://syzkaller.appspot.com/x/log.txt?x=122d8dd9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=8a2c451d0965145f
dashboard link: https://syzkaller.appspot.com/bug?extid=3f03ad6e39362d06f35c
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/e592b7e2107f/disk-9c9253b2.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/194ce61e5e54/vmlinux-9c9253b2.xz
kernel image: https://storage.googleapis.com/syzbot-assets/17c20f101264/Image-9c9253b2.gz.xz

The issue was bisected by AI to:

commit deee93d13d385103205879a8a0915036ecd83261
Author: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Date:   Fri Sep 2 11:23:48 2022 +0000

    Bluetooth: use hdev->workqueue when queuing hdev->{cmd,ncmd}_timer works

reasoning:      https://syzkaller.appspot.com/ai_job?id=c4f0da9d-caa4-4fca-accb-1ef363b05ef3

AI-generated root cause summary:
In hci_dev_close_sync() (net/bluetooth/hci_sync.c), when closing an HCI device
that has HCI_UP set, hdev->cmd_timer is not cancelled or disabled before
drain_workqueue(hdev->workqueue) is called; it is only cancelled later in
hci_dev_drop_last_cmd_req_and_close(). If an HCI command was previously sent by
hci_cmd_work() and hdev->cmd_timer was armed, the timer can expire in softirq
context while drain_workqueue() holds __WQ_DRAINING on hdev->workqueue. When
delayed_work_timer_fn() attempts to queue hci_cmd_timeout onto hdev->workqueue,
__queue_work() hits WARN_ONCE(!is_chained_work(wq)) because non-chained work
cannot be queued onto a draining workqueue.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3f03ad6e39362d06f35c

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+3f03ad6e39362d06f35c@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: deee93d13d38 ("Bluetooth: use hdev->workqueue when queuing hdev->{cmd,ncmd}_timer works")

------------[ cut here ]------------
workqueue: cannot queue hci_cmd_timeout on wq hci0
WARNING: kernel/workqueue.c:2438 at __queue_work+0x1100/0x1444 kernel/workqueue.c:2437, CPU#0: syz.0.629/8904
Modules linked in:
CPU: 0 UID: 0 PID: 8904 Comm: syz.0.629 Not tainted syzkaller #0 PREEMPT 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
pstate: 634000c5 (nZCv daIF +PAN -UAO +TCO +DIT -SSBS BTYPE=--)
pc : __queue_work+0x1100/0x1444 kernel/workqueue.c:2437
lr : __queue_work+0x1100/0x1444 kernel/workqueue.c:2437
sp : ffff80008f957b20
x29: ffff80008f957b70 x28: ffff0000d5650800 x27: dfff800000000000
x26: 0000000000000008 x25: ffff80008036d864 x24: ffff0000d23d8010
x23: 0000000000000100 x22: ffff0000d23d8000 x21: ffff0000f1aa4a70
x20: ffff80008af8d000 x19: ffff0000f1aa4a58 x18: 1fffe000359c6230
x17: ffff80012359d000 x16: ffff80008f950000 x15: 0000000000000000
x14: 0000000000002091 x13: 0000000000000001 x12: ffff80012359d000
x11: ffff0001ace31348 x10: 0000000000000001 x9 : f3747d003aa5f500
x8 : f3747d003aa5f500 x7 : ffff8000804a39ac x6 : 0000000000000000
x5 : 0000000000000001 x4 : 0000000000000000 x3 : ffff80008030f72c
x2 : 0000000100000100 x1 : ffff0000d23d8000 x0 : 0000000000000000
Call trace:
 __queue_work+0x1100/0x1444 kernel/workqueue.c:2437 (P)
 delayed_work_timer_fn+0x74/0x94 kernel/workqueue.c:2695
 call_timer_fn+0x198/0x7f4 kernel/time/timer.c:1749
 expire_timers kernel/time/timer.c:1795 [inline]
 __run_timers kernel/time/timer.c:2375 [inline]
 __run_timer_base+0x558/0x744 kernel/time/timer.c:2387
 run_timer_base+0x84/0x1b8 kernel/time/timer.c:2396
 run_timer_softirq+0x20/0x48 kernel/time/timer.c:2406
 handle_softirqs+0x36c/0xce0 kernel/softirq.c:669
 __do_softirq+0x14/0x20 kernel/softirq.c:703
 ____do_softirq+0x10/0x1c arch/arm64/kernel/irq.c:78
 call_on_irq_stack+0x30/0x48 arch/arm64/kernel/entry.S:901
 do_softirq_own_stack+0x1c/0x28 arch/arm64/kernel/irq.c:83
 invoke_softirq kernel/softirq.c:549 [inline]
 __irq_exit_rcu+0x10c/0x324 kernel/softirq.c:786
 irq_exit_rcu+0x14/0x84 kernel/softirq.c:809
 __el1_irq arch/arm64/kernel/entry-common.c:570 [inline]
 el1_interrupt+0x40/0x60 arch/arm64/kernel/entry-common.c:582
 el1h_64_irq_handler+0x18/0x24 arch/arm64/kernel/entry-common.c:587
 el1h_64_irq+0x78/0x7c arch/arm64/kernel/entry.S:602
 __daif_local_irq_restore arch/arm64/include/asm/irqflags.h:175 [inline] (P)
 arch_local_irq_restore arch/arm64/include/asm/irqflags.h:195 [inline] (P)
 lock_acquire+0x168/0x320 kernel/locking/lockdep.c:5946 (P)
 touch_wq_lockdep_map+0xb4/0x15c kernel/workqueue.c:4274
 __flush_workqueue+0x114/0xd74 kernel/workqueue.c:4316
 drain_workqueue+0xc0/0x27c kernel/workqueue.c:4507
 hci_dev_close_sync+0x4e4/0xdb0 net/bluetooth/hci_sync.c:6047
 hci_dev_do_close+0x34/0xbc net/bluetooth/hci_core.c:502
 hci_dev_close+0xd0/0x1cc net/bluetooth/hci_core.c:527
 hci_sock_ioctl+0x488/0x6f4 net/bluetooth/hci_sock.c:1151
 sock_do_ioctl+0x100/0x254 net/socket.c:1328
 sock_ioctl+0x55c/0x7ec net/socket.c:1449
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl fs/ioctl.c:584 [inline]
 __arm64_sys_ioctl+0x154/0x1cc fs/ioctl.c:584
 __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
 invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
 el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
 do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
 el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606
irq event stamp: 3217
hardirqs last  enabled at (3216): [<ffff800080325eec>] handle_softirqs+0x23c/0xce0 kernel/softirq.c:653
hardirqs last disabled at (3217): [<ffff8000869b36cc>] __raw_spin_lock_irq include/linux/spinlock_api_smp.h:163 [inline]
hardirqs last disabled at (3217): [<ffff8000869b36cc>] _raw_spin_lock_irq+0x28/0x70 kernel/locking/spinlock.c:189
softirqs last  enabled at (3144): [<ffff800084c9adac>] spin_unlock_bh include/linux/spinlock.h:407 [inline]
softirqs last  enabled at (3144): [<ffff800084c9adac>] release_sock+0x150/0x228 net/core/sock.c:3951
softirqs last disabled at (3215): [<ffff8000800204f4>] __do_softirq+0x14/0x20 kernel/softirq.c:703
---[ end trace 0000000000000000 ]---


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

