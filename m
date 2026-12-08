Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42892606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g1zqhgi8;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=fiwfzs6b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:Cc:Date:Message-Id:
	Subject:Mime-Version:Content-Transfer-Encoding:Content-Type:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MDQYuynpsJ21LDd0fhZg1c+n6OjICEuoFUPsaUHH2QA=; b=g1zqhgi8alcPMx0RvSRvIEMhul
	juAuJD3M6S+Qrfp3NpRGX/3uJp5frhQ05Igh2Yff2jRi5QNCFFg/sDmDq+ydxpvmydKVp0XIb8G4Z
	3uWxTSC4x/aUcjW2FADwySN2mKUP9t6q1BQ7VjHmljhiDLaQG24kCUo6dnxBlpvyKlCGTAurmrrhI
	38JsjqN0ZD8BURuspe/Dn3ZcTRxbG+bkG/6xwhNv0QAjlmy6f2j0fyP2Icp24021rZHoP9M3z5EU9
	8aRzN/+t62IioixbHGycDYw1GhoQ17/ipAQk2k+tVg1df3pK6wI7X5Mw84128pdGJy1Nk+YVWoetC
	AAmGZRRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawVp-00000009I1j-03l8;
	Tue, 08 Dec 2026 14:49:49 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawVi-00000009I0e-0YDN
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:49:44 +0000
Received: from smtpclient.apple (unknown [124.126.141.224])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702cc0be1;
	Tue, 8 Dec 2026 22:49:37 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] media: s5p-jpeg: set drvdata before video_register_device()
Message-Id: <7FA5F8F7-BF7B-4ABF-8449-3AE0C63CFED5@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 22:49:27 +0800
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
 Jacek Anaszewski <jacek.anaszewski@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25621adc403a1kunm487d85c44c9a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHU8eVk8eGUgYGklISEpIS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSklNVUpPSlVJSU9ZV1kWGg8SFR0UWUFZS1VLVUtVS1
	kG
DKIM-Signature: a=rsa-sha256;
	b=fiwfzs6bOHIYLe/sNAbTHTT2LeJVIN3sbpR5NCYzxgeSXAdSJ9GxFA73BomR85emXzS7tca8fBzVR9olzZwM2uFwBWnKjUo2R0GelVGK1jW9uqNAyEFrn/kfWYQTVWsxm2JgH3zon3UE7ODly03pi8xxDOHf2fykXvJA8MVTU8M=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=MDQYuynpsJ21LDd0fhZg1c+n6OjICEuoFUPsaUHH2QA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_064942_443711_88FD0E6E 
X-CRM114-Status: GOOD (  19.20  )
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

s5p_jpeg_probe() registers two video devices before it stores the driver
data: video_register_device() is called for the encoder at
drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c:2924 and for the
decoder at :2954, while the matching video_set_drvdata() calls are at
:2931 and :2961 (master 292ac9b693fa).

Once the encoder registration has returned, /dev/video0 can be opened
and s5p_jpeg_open()
(drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c:948) runs with
video_drvdata(file) still NULL (:950).  It allocates the per-open
context (:956) and the first dereference is
mutex_lock_interruptible(&jpeg->lock) (:960), which takes the lock
address from the NULL pointer.  The same window exists between the
decoder registration and its video_set_drvdata() (:2954, :2961).

Trace from a v7.3 KASAN test kernel with an unmodified s5p_jpeg module.
The open() came from a second CPU while the probe thread was held for 3
s right after __video_register_device() by a kretprobe test module:

 BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
 Read of size 8 at addr 0000000000000058 by task cat/84
 CPU: 1 UID: 0 PID: 84 Comm: cat Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  __mutex_lock+0x109/0x1500
  s5p_jpeg_open+0x78/0x590 [s5p_jpeg]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000058
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

The lock is jpeg->lock, the mutex mutex_init() sets up in
s5p_jpeg_probe()
(drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c:2857) that both
vfd_encoder->lock and vfd_decoder->lock point at (:2919, :2949).  It is
the first member of struct s5p_jpeg
(drivers/media/platform/samsung/s5p-jpeg/jpeg-core.h:111-112), so with
jpeg NULL the mutex pointer itself is 0 and what gets locked is the zero
page, memory that was never initialized as a mutex.  On the test kernel
CONFIG_DEBUG_MUTEXES makes __mutex_lock() first read lock->magic
(kernel/locking/mutex.c:625), 0x58 bytes into struct mutex: 0x0 + 0x58 =3D=

0x58, the faulting address.  Without CONFIG_DEBUG_MUTEXES the check is
not compiled in (kernel/locking/mutex.c:43) and the same call faults on
lock->owner at 0x0; either way the opening task is killed by the NULL
pointer dereference.

Store the driver data before each of the two video devices is
registered, so that an open() always finds the set up s5p_jpeg.  The
patch has four hunks because the driver has two publish points: the
first two hunks move video_set_drvdata(jpeg->vfd_encoder, jpeg) from
after the encoder's video_register_device()
(drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c:2931) to before it
(:2924), the last two do the same for the decoder (:2961 to before
:2954).  Both moved statements only depend on jpeg (:2849) and on the
already allocated and checked vfd_encoder (:2907) or vfd_decoder
(:2937).  No error-path changes are needed: a registration failure still
releases the corresponding video device (:2927, :2957).

Fixes: bb677f3ac434 ("[media] Exynos4 JPEG codec v4l2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/samsung...-jpeg/jpeg-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
CONFIG_VIDEO_SAMSUNG_S5P_JPEG=3Dm enabled and the s5p_jpeg module built
from unmodified v7.3 source: an open() of /dev/video0 from a second CPU
while the probe thread was held for 3 s right after
__video_register_device() by a kretprobe test module produced the report
above in 3/3 runs.  With this patch applied the same test gave no KASAN
report or Oops in 2/2 runs and both video devices registered normally
once the probe continued.  checkpatch --strict is clean; the probe order
is the same on master 292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c =
b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index fdc9d7e0be66..31a37b3a586c 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -2920,6 +2920,7 @@ static int s5p_jpeg_probe(struct platform_device =
*pdev)
 	jpeg->vfd_encoder->v4l2_dev	=3D &jpeg->v4l2_dev;
 	jpeg->vfd_encoder->vfl_dir	=3D VFL_DIR_M2M;
 	jpeg->vfd_encoder->device_caps	=3D V4L2_CAP_STREAMING | =
V4L2_CAP_VIDEO_M2M;
+	video_set_drvdata(jpeg->vfd_encoder, jpeg);
=20
 	ret =3D video_register_device(jpeg->vfd_encoder, VFL_TYPE_VIDEO, =
-1);
 	if (ret) {
@@ -2928,7 +2929,6 @@ static int s5p_jpeg_probe(struct platform_device =
*pdev)
 		goto m2m_init_rollback;
 	}
=20
-	video_set_drvdata(jpeg->vfd_encoder, jpeg);
 	v4l2_info(&jpeg->v4l2_dev,
 		  "encoder device registered as /dev/video%d\n",
 		  jpeg->vfd_encoder->num);
@@ -2950,6 +2950,7 @@ static int s5p_jpeg_probe(struct platform_device =
*pdev)
 	jpeg->vfd_decoder->v4l2_dev	=3D &jpeg->v4l2_dev;
 	jpeg->vfd_decoder->vfl_dir	=3D VFL_DIR_M2M;
 	jpeg->vfd_decoder->device_caps	=3D V4L2_CAP_STREAMING | =
V4L2_CAP_VIDEO_M2M;
+	video_set_drvdata(jpeg->vfd_decoder, jpeg);
=20
 	ret =3D video_register_device(jpeg->vfd_decoder, VFL_TYPE_VIDEO, =
-1);
 	if (ret) {
@@ -2958,7 +2959,6 @@ static int s5p_jpeg_probe(struct platform_device =
*pdev)
 		goto enc_vdev_register_rollback;
 	}
=20
-	video_set_drvdata(jpeg->vfd_decoder, jpeg);
 	v4l2_info(&jpeg->v4l2_dev,
 		  "decoder device registered as /dev/video%d\n",
 		  jpeg->vfd_decoder->num);


