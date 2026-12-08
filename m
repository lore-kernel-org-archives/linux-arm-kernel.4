Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DD2606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 12:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nZ6J/gX0;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LGjbUqWz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:Cc:Date:Message-Id:
	Subject:Mime-Version:Content-Transfer-Encoding:Content-Type:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=l//dT2e59IWYjEvEdo5534DNtnlZ2PU2h4Ve948tUS0=; b=nZ6J/gX0I6u+KFczAuT5Zh1GqH
	x1M0VPT+CRwZE9oOdD1KXeaDeND0puIo3DZL7UApvjCz1kis9lz83ro4Ise4KFWybB7NUJtqm1MZO
	iJdwvq36Yc24s/7QicWN2K789HMuQdRJx6Esgq/mmjDeG6nCWAZynl91BK565JXz+enEPVo7s4NIQ
	hau3n06T4WTTiHBk9XxeYhbpgZ3bqLsRXNHe40Ot/ifJls6AlHpXt2IWSMn7Ak2uPNPxeCc60WNKR
	fN2cM9Pd+fE6rDH4O3AosfTS3aPgeFj8YdDQQjKan6zUByNy5t306WU9ofH0RoHEaB+FzRDUDgony
	nVgzG8fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauMA-00000008xir-08sl;
	Tue, 08 Dec 2026 12:31:42 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauM7-00000008xiT-1vJZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 12:31:41 +0000
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702a160f8;
	Tue, 8 Dec 2026 20:31:36 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] media: samsung: s5p-g2d: set drvdata before
 video_register_device()
Message-Id: <8C96B5ED-AAF9-4711-972B-D041CA6CC522@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:31:25 +0800
Cc: linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: =?utf-8?Q?=C5=81ukasz_Stelmach?= <l.stelmach@samsung.com>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa255a350a903a1kunmbeb81758164eac
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTU1PVkkeQhpCTkoZHk0eHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=LGjbUqWzL66Emgy4QOzTqrIIddtNoTV5NEgcju59K4WU2YA8rvBu0bYrh5WRyC9l+vJWDLdqI5J4gatixn4k5BQd4a+1Jp92Ygb9S6yHkL/4wZhIaWGUfr+h/bNi7sP8Md0N3BUMesNO+Io4GqbnO5xE0F5dJkg13SlD3ffI8hk=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=l//dT2e59IWYjEvEdo5534DNtnlZ2PU2h4Ve948tUS0=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_043139_806599_AB55D4AC 
X-CRM114-Status: GOOD (  17.37  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

g2d_probe() registers the video device before it stores the driver data:
video_register_device() is at
drivers/media/platform/samsung/s5p-g2d/g2d.c:709, video_set_drvdata() at
:714 and dev->vfd =3D vfd at :715 (master 292ac9b693fa).

Once video_register_device() has returned, /dev/video0 can be opened and
g2d_open() runs with video_drvdata(file) still NULL.  It stores that
NULL in ctx->dev (:243) and the first dereference is
mutex_lock_interruptible(&dev->mutex) (:248), which takes the lock
address from the NULL pointer.

Trace from a v7.3 KASAN test kernel with an unmodified s5p_g2d module.
The open() came from a second CPU while the probe thread was held for 3
s right after __video_register_device() by a kretprobe test module:

 BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
 Read of size 8 at addr 0000000000000120 by task cat/85
 CPU: 1 UID: 0 PID: 85 Comm: cat Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  __mutex_lock+0x109/0x1500
  g2d_open+0x154/0x360 [s5p_g2d]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000120
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

The lock is dev->mutex, the mutex mutex_init() sets up in g2d_probe()
(drivers/media/platform/samsung/s5p-g2d/g2d.c:630) that vfd->lock points
at as well (:688).  dev is NULL, so the lock address is 0xc8,
offsetof(struct g2d_dev, mutex)
(drivers/media/platform/samsung/s5p-g2d/g2d.h:17-30): what gets locked
is the zero page, memory that was never initialized as a mutex.  On the
test kernel CONFIG_DEBUG_MUTEXES makes __mutex_lock() first read
lock->magic (kernel/locking/mutex.c:625), 0x58 bytes into struct mutex
on that kernel: 0xc8 + 0x58 =3D 0x120, the faulting address.  Without
CONFIG_DEBUG_MUTEXES the check is not compiled in
(kernel/locking/mutex.c:43) and the same call faults on lock->owner at
0xc8; either way the opening task is killed by the NULL pointer
dereference.

Store the driver data before the video device is registered, so that an
open() always finds the set up g2d_dev.  video_set_drvdata() and
dev->vfd =3D vfd only depend on vfd
(drivers/media/platform/samsung/s5p-g2d/g2d.c:680) and dev (:625), both
allocated earlier in the probe.  No error-path changes are needed: a
video_register_device() failure still releases the m2m device and the
video device (:721-724), and the probe then returns the error with dev
freed by devm.

Fixes: 918847341af0 ("[media] v4l: add G2D driver for s5p device =
family")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/samsung/s5p-g2d/g2d.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
CONFIG_VIDEO_SAMSUNG_S5P_G2D=3Dm enabled and the s5p_g2d module built =
from
unmodified v7.3 source: an open() of /dev/video0 from a second CPU while
the probe thread was held for 3 s right after __video_register_device()
by a kretprobe test module produced the report above in 3/3 runs.  With
this patch applied the same test gave no KASAN report or Oops in 1/1 run
and the device registered normally once the probe continued.  checkpatch
--strict is clean; the probe order is the same on master 292ac9b693fa,
where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/samsung/s5p-g2d/g2d.c =
b/drivers/media/platform/samsung/s5p-g2d/g2d.c
index a18b13db19d5..2a213eb51475 100644
--- a/drivers/media/platform/samsung/s5p-g2d/g2d.c
+++ b/drivers/media/platform/samsung/s5p-g2d/g2d.c
@@ -706,13 +706,14 @@ static int g2d_probe(struct platform_device *pdev)
 	}
 	dev->variant =3D (struct g2d_variant *)of_id->data;
=20
+	video_set_drvdata(vfd, dev);
+	dev->vfd =3D vfd;
+
 	ret =3D video_register_device(vfd, VFL_TYPE_VIDEO, 0);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev, "Failed to register video =
device\n");
 		goto free_m2m;
 	}
-	video_set_drvdata(vfd, dev);
-	dev->vfd =3D vfd;
 	v4l2_info(&dev->v4l2_dev, "device registered as /dev/video%d\n",
 		  vfd->num);
=20


