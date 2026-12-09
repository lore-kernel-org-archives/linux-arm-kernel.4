Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFB3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TOzGguZt;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=L3dXqT6t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:Cc:Date:Message-Id:
	Subject:Mime-Version:Content-Transfer-Encoding:Content-Type:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xdH5lgU7uwrUIwyVHQ/KsSiaqbvjTvMnfWgOCt8sksc=; b=TOzGguZtbHbn1l6tEIzrshLI9Y
	9g/m3GAz+G0BBI4O09wSh5EIwOyo59Z/u7ZDd9ApmtPeb2vyV31afGR3clJvlLNSnv7wgtMTHphqy
	a7QPxfklOmJyKHHuuF/aTx457RNk7/ixBqq/JyVYqjtSVeCxdojpSBw7Bog+r67lK1xTAu0StKKhV
	GPMAT8yPadRWEqyNCXUecUIZHAnFLXh5btFNHg93y9w3DS2L5IX5NtyWofQTTw/7giApoa+C1UJ+T
	1HngHzJCzBHxmVRf+IIp0/Rg2UBCgkv3ZFL1xdx3JRYDodftfLWlhdgvWl5EwsTHCp0pf9Wz5RRUK
	TkcKzHXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOSg-0000000DGRl-1G3A;
	Wed, 09 Dec 2026 20:40:26 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOSd-0000000DGR4-0ntQ;
	Wed, 09 Dec 2026 20:40:25 +0000
Received: from smtpclient.apple (unknown [IPV6:240e:305:1b9d:c000:c46b:42a7:e360:499f])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7058b3d5f;
	Thu, 10 Dec 2026 04:40:09 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] drm/meson: encoder_dsi: assign priv before drm_bridge_add()
Message-Id: <00E1E4CD-DCDD-4193-B9EB-6EB3231FA5F1@stu.pku.edu.cn>
Date: Thu, 10 Dec 2026 04:39:59 +0800
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: dri-devel@lists.freedesktop.org,
 linux-amlogic@lists.infradead.org,
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25c88f68703a1kunm3ed79bd95d2ca
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQhofVhpCQ0gfGUMeHRhNHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUhLTkFKGUIfQRhLS0tBGE9NGUFPSRpMQR5ITUtBT0
	JCHVlXWRYaDxIVHRRZQVlPS0hVSktJSE5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=L3dXqT6tRIwxk0/LUrYf1Zr9171mTZm5rvM18GUXyT1NCalTOdr0De/zJYkCFU2UxdL33dd38RZMX4gth4ItOt11yo0DkTwXEGU9VBm1/K1GlbfEd2izNZqBaGrwdX89x0zufXNgnZ5p/cc/Y0hDIDrE2FwaCdhgrHxsGLG7SH0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=xdH5lgU7uwrUIwyVHQ/KsSiaqbvjTvMnfWgOCt8sksc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_124023_505075_1E5F5595 
X-CRM114-Status: GOOD (  12.41  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_encoder_dsi_probe() publishes the DSI bridge before storing the
driver private data: drm_bridge_add() runs at
drivers/gpu/drm/meson/meson_encoder_dsi.c:135 and the assignment
"meson_encoder_dsi->priv =3D priv" follows at :137.  The bridge comes
from devm_drm_bridge_alloc(), which zero-initializes the whole
container, so ->priv is NULL until the assignment.

drm_bridge_add() links the bridge into the global bridge_list and
releases bridge_lock before it returns, so from that point a concurrent
of_drm_find_and_get_bridge() can obtain the bridge and call its ops.
meson_encoder_dsi_atomic_disable() loads ->priv and then writes
priv->io_base + _REG(ENCL_VIDEO_EN) with no check in between; an
atomic_disable() that runs while ->priv is still NULL reads
NULL + 16 (offsetof(struct meson_drm, io_base)) and the calling task
dies in the oops.

A v7.3 KASAN kernel with the unmodified driver, with a test module
looking the bridge up from another CPU and calling atomic_disable()
inside the window held open by a kretprobe for 1000 ms:

 BUG: KASAN: null-ptr-deref in =
meson_encoder_dsi_atomic_disable+0x29/0x50 [meson_drm]
 Read of size 8 at addr 0000000000000010 by task repro/80
 CPU: 1 UID: 0 PID: 80 Comm: repro Tainted: G           O        7.3.0 =
#1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  meson_encoder_dsi_atomic_disable+0x29/0x50 [meson_drm]
  b85_kicker_thread+0xfa/0x130 [b85_kick]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000010
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

No in-tree caller reaches this bridge inside the window: the
atomic_* callbacks only become reachable through drm_dev_register(),
which runs later in the same probe.  The window itself is two
statements of probe time; the report above was produced by an
out-of-tree, root-loadable test module that looks the bridge up and
calls atomic_disable() directly, with a kretprobe widening the window
for testing.

Assign ->priv before drm_bridge_add() so that the bridge is only
published once its private pointer is set.

Fixes: 42dcf15f901c ("drm/meson: add DSI encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
the meson modules built from the unmodified v7.3 sources and bound to
stub platform devices (no Meson hardware in the guest): a test module
looked the bridge up with of_drm_find_and_get_bridge() from another CPU
and called .atomic_disable inside the window held open by a kretprobe
for 1000 ms after drm_bridge_add(), producing the report above in 3/3
runs.  With this patch applied, the same flow gave no report in 1/1
run and the callback returned normally.  checkpatch --strict is clean.
The probe order is the same on master b83b037f934e, where this patch
applies.

A reproducer is available privately on request.

 drivers/gpu/drm/meson/meson_encoder_dsi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_encoder_dsi.c =
b/drivers/gpu/drm/meson/meson_encoder_dsi.c
index 912cd676bbe2..6c6c6194bf03 100644
--- a/drivers/gpu/drm/meson/meson_encoder_dsi.c
+++ b/drivers/gpu/drm/meson/meson_encoder_dsi.c
@@ -132,10 +132,10 @@ int meson_encoder_dsi_probe(struct meson_drm =
*priv)
 	meson_encoder_dsi->bridge.of_node =3D priv->dev->of_node;
 	meson_encoder_dsi->bridge.type =3D DRM_MODE_CONNECTOR_DSI;
=20
-	drm_bridge_add(&meson_encoder_dsi->bridge);
-
 	meson_encoder_dsi->priv =3D priv;
=20
+	drm_bridge_add(&meson_encoder_dsi->bridge);
+
 	/* Encoder */
 	ret =3D drm_encoder_init(priv->drm, &meson_encoder_dsi->encoder,
 			       &meson_encoder_dsi_funcs, =
DRM_MODE_ENCODER_DSI,


