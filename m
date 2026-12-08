Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AA0606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pCld+eyR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mfSghhri;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CFBF/Szt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xhsUZ8J3iDqD3l6VtpK6xmsnbP5tH+tF9bYbqUIhf9M=; b=pCld+eyRXK6R22
	/mkdWIdGkTk1OjUulvMhfhBVs/Do18eOUHV7HpjFgZZOWiSmu1HcLp/xJux/JAJmiMAZACLI0zpmJ
	OVnHTVykvGm4y/fxoKUbBwp8uOtqW32xw4s2/ALCNLxERMR3ZQ8D/4PRBBjjsJzzFhTOpNWRmGa4g
	3iH3k+pprHAccXi7q9kFsg6I0qXHv8YE8osf0P9O5tTu6VwZ1lXqOa0cgnRTx11hBTEu7CJPwJIZZ
	IrPZWTH/JgZ20ZopiA/JoRskMHgP+lGFWYmrgCTnUDilDEssMJv8M3S0SQSJEyG84QURFXKdKTO1x
	467iny0IlY/eJ3eDueYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2EK-0000000AJvz-2o2n;
	Tue, 08 Dec 2026 20:56:08 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2EI-0000000AJtr-2NTr;
	Tue, 08 Dec 2026 20:56:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=xhsUZ8J3iDqD3l6VtpK6xmsnbP5tH+tF9bYbqUIhf9M=; b=mfSghhri7ku85Ur+g81xnSVwNH
	LpA6/IU/aUWJpio15MiUfpIIsy+i+Rm7TJkYQalspGSkP4eMTgAJ0WA/sR8BJphc+5vvxXTH4n7IO
	Z15jnkkSReYk6vdENNGzHdxqlveU8Lins0uzlqMxgbqoDtGIohSVrOGlcU/vygdUTOlXGTMIyIduo
	dVB1YBUENUHcdHBBHpZ3l6P1vkoeTJmiVIARpXAkntsdb8wYTHM7hXfZ1+9GoUlkxhqdUR8og1DRO
	T0823M1BlRs8zU3YnclItUJHROlkCkrEpIINKN9dOm20npOR6gi6E9W4lI492zxNtiKAVCFcbG+zY
	TvQKV9eg==;
Received: from bali.collaboradmins.com ([148.251.105.195])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2ED-00000000Ayw-3MMc;
	Tue, 08 Dec 2026 20:56:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796763353;
	bh=G+49kM5XH3BHbndAtythrStLUmG1vXePfFMcCf9rOuE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CFBF/Szt0ZMsVzZHxrkbWGKap0d3OM9gDzQ6+iq7y+J8niTDPYZEAfAIJGcSApQ2K
	 yrDtue43gvIRIPVawZi+wks3nhSt6zMSOZJAHML+7XEbEplNDBZnR1Lvci24gaR9s3
	 omzNCl3OXdHe5kVJdvKjSiqzYbOTSfwqPjpKiDo+SEGhXKAJAIEYgil+Pv6To7r0mY
	 z5AlutAfD/AWgdaDU94yu69p1aIIs9lUHnp8zcUH3Rf5fQBwsT8bP8U4SZ9ix0y5Di
	 Rgh2krcp4BCwXXAabWFA6ZyoFlEEcVIehY7D8Be5FEfVZTu4LKGEg/7lerzDaojx/m
	 kJ8+AHJA11fZw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id F0B9E17E1286;
	Tue, 08 Dec 2026 21:55:51 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 15:55:32 -0500
Subject: [PATCH v6 3/6] media: v4l2-core: Add a unique client ID to v4l2_fh
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-v4l2-add-fdinfo-v6-3-f73e7cd756ba@collabora.com>
References: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
In-Reply-To: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_205602_163347_607712EC 
X-CRM114-Status: GOOD (  15.01  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The generic /proc/<pid>/fdinfo/<fd> header only reports the inode of the
/dev/video<N> device node, which is shared by all opens of that device.
Userspace tools scanning fdinfo therefore cannot tell whether two file
descriptors (from dup(), fork() or SCM_RIGHTS) refer to the same V4L2
context or to independent opens, leading to double-counting of
cumulative per-context data.

Add a client_id to struct v4l2_fh, allocated from a global 64-bit
counter in v4l2_fh_init(), so that it is unique across all V4L2 devices
and never reused. Expose it from the V4L2 core as the "v4l2-client-id"
fdinfo key, similar to "drm-client-id" in DRM.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/v4l2-core/v4l2-dev.c | 3 +++
 drivers/media/v4l2-core/v4l2-fh.c  | 4 ++++
 include/media/v4l2-fh.h            | 3 +++
 3 files changed, 10 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core/v4l2-dev.c
index d19c080881a4..ae7fcc637081 100644
--- a/drivers/media/v4l2-core/v4l2-dev.c
+++ b/drivers/media/v4l2-core/v4l2-dev.c
@@ -30,6 +30,7 @@
 #include <media/v4l2-device.h>
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-event.h>
+#include <media/v4l2-fh.h>
 
 #define VIDEO_NUM_DEVICES	256
 #define VIDEO_NAME              "video4linux"
@@ -500,6 +501,8 @@ static void v4l2_show_fdinfo(struct seq_file *m, struct file *filp)
 	seq_printf(m, "v4l2-driver:\t%s\n",
 		   parent ? dev_driver_string(parent) : vdev->v4l2_dev->name);
 
+	seq_printf(m, "v4l2-client-id:\t%llu\n", file_to_v4l2_fh(filp)->client_id);
+
 	if (vdev->fops->show_fdinfo)
 		vdev->fops->show_fdinfo(m, filp);
 unlock:
diff --git a/drivers/media/v4l2-core/v4l2-fh.c b/drivers/media/v4l2-core/v4l2-fh.c
index b184bed8aca9..803f45a6a150 100644
--- a/drivers/media/v4l2-core/v4l2-fh.c
+++ b/drivers/media/v4l2-core/v4l2-fh.c
@@ -9,6 +9,7 @@
  * Contact: Sakari Ailus <sakari.ailus@iki.fi>
  */
 
+#include <linux/atomic.h>
 #include <linux/bitops.h>
 #include <linux/slab.h>
 #include <linux/export.h>
@@ -18,11 +19,14 @@
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-mc.h>
 
+static atomic64_t v4l2_fh_client_id = ATOMIC64_INIT(0);
+
 void v4l2_fh_init(struct v4l2_fh *fh, struct video_device *vdev)
 {
 	fh->vdev = vdev;
 	/* Inherit from video_device. May be overridden by the driver. */
 	fh->ctrl_handler = vdev->ctrl_handler;
+	fh->client_id = atomic64_inc_return(&v4l2_fh_client_id);
 	INIT_LIST_HEAD(&fh->list);
 	set_bit(V4L2_FL_USES_V4L2_FH, &fh->vdev->flags);
 	/*
diff --git a/include/media/v4l2-fh.h b/include/media/v4l2-fh.h
index aad4b3689d7e..c4220582d620 100644
--- a/include/media/v4l2-fh.h
+++ b/include/media/v4l2-fh.h
@@ -27,6 +27,8 @@ struct v4l2_ctrl_handler;
  * @list: list of file handlers
  * @vdev: pointer to &struct video_device
  * @ctrl_handler: pointer to &struct v4l2_ctrl_handler
+ * @client_id: globally unique identifier of this file handle, used to
+ *	       distinguish duplicated and shared file descriptors
  * @prio: priority of the file handler, as defined by &enum v4l2_priority
  *
  * @wait: event' s wait queue
@@ -43,6 +45,7 @@ struct v4l2_fh {
 	struct list_head	list;
 	struct video_device	*vdev;
 	struct v4l2_ctrl_handler *ctrl_handler;
+	u64			client_id;
 	enum v4l2_priority	prio;
 
 	/* Events */

-- 
2.56.1


