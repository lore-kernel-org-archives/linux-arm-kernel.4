Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB600606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 15:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n4/x61Sz;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LoJJXupU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eGSabHinswlPJpSiigpMkC648hjzkgNwyrO4deI4nVw=; b=n4/x61SzNN72gznkSUsWRWOsYx
	3IcLqT7XXa7N55IX3Ox0HvlF7MprW0kN+P665yqKfRF0HCvqcfUYn4cu97AkqANmDyG/aGnfljNIZ
	YTLSTjvk4wPdZwcT8FihVoKG3h/Dlv0stV8wJYwprkpsU29fiWLUfWOt0Fg+CHPwaBQOstGkKQqjN
	aCv/ReDBlp0qPvw1fVMH1stUzgF9TgY3Bg5JjrcoV9oSMBDhRK1j1lkMhX7sA+I1nISCFxxGmcOhf
	JJ0y1saD8W4lGCCvFKClC5TfOHMYd14rnNmSru6x+/A3WM+NOPkb6t/YjnZSIOCNg5WqVY5lccotT
	1/wIVSXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOcA-00000003DU9-1fzc;
	Sat, 12 Dec 2026 15:02:22 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOc6-00000003DTg-30CT;
	Sat, 12 Dec 2026 15:02:20 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b067826;
	Sat, 12 Dec 2026 23:02:13 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/meson: encoder_cvbs: assign priv before drm_bridge_add()
Date: Sat, 12 Dec 2026 23:02:10 +0800
Message-ID: <20261212150211.3838439-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26ac6a5d203a1kunmce24067e120e63
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTEIaVhpLSx0dSxpDGkkaSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=LoJJXupUZaTUygYjGzwawjpXat5f/PTjoGGxdhIfAicx6ROH5r1qSDOjCCUm0B0vnM0GfIe/faJ9kg1dmFnUki/U8ItDyRGmHV23lZeKi5mBY9q/buEmNdoaUzwLJKxXx/zIXLeixsHY0l++SKO6/f3uPo3JpX4jLMHnHX3rip4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=eGSabHinswlPJpSiigpMkC648hjzkgNwyrO4deI4nVw=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_070219_321745_3104DA6C 
X-CRM114-Status: GOOD (  12.31  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_encoder_cvbs_probe() publishes the CVBS bridge before storing the
driver private data: drm_bridge_add() runs at
drivers/gpu/drm/meson/meson_encoder_cvbs.c:255 and the assignment
"meson_encoder_cvbs->priv = priv" follows at :257 on v7.3 (both are at
:259 and :261 on master b3b75d4f18c4).  The bridge comes from
devm_drm_bridge_alloc(), which zero-initializes the whole container, so
->priv is NULL until the assignment.

drm_bridge_add() links the bridge into the global bridge_list and
releases bridge_lock before it returns, so from that point a concurrent
of_drm_find_and_get_bridge() can obtain the bridge and call its ops.
meson_encoder_cvbs_get_modes() loads ->priv and then dereferences
priv->drm with no check in between; an atomic_disable() would likewise
read priv->compat.  A callback that runs while ->priv is still NULL
reads NULL + 56 (offsetof(struct meson_drm, drm)) and the calling task
dies in the oops.

A v7.3 KASAN kernel with the unmodified driver, with a test module
looking the bridge up from another CPU and calling get_modes() inside
the window held open by a kretprobe for 1000 ms:

 BUG: KASAN: null-ptr-deref in meson_encoder_cvbs_get_modes+0x32/0xb0 [meson_drm]
 Read of size 8 at addr 0000000000000038 by task repro/81
 CPU: 1 UID: 0 PID: 81 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  meson_encoder_cvbs_get_modes+0x32/0xb0 [meson_drm]
  b84_kicker_thread+0x13d/0x1c0 [b84_kick]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000038
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

No in-tree caller reaches this bridge inside the window: the CVBS
bridge's consumers are created later in the same probe
(drm_bridge_attach() and drm_bridge_connector_init()), and the bridge
becomes reachable through atomic commit paths only after
drm_dev_register().  The window itself is two statements of probe
time; the report above was produced by an out-of-tree, root-loadable
test module that looks the bridge up and calls get_modes(), with a
kretprobe widening the window for testing.

Assign ->priv before drm_bridge_add() so that the bridge is only
published once its private pointer is set.

Fixes: 318ba02cd8a8 ("drm/meson: encoder_cvbs: switch to bridge with ATTACH_NO_CONNECTOR")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
the meson modules built from the unmodified v7.3 sources and bound to
stub platform devices (no Meson hardware in the guest): a test module
looked the bridge up with of_drm_find_and_get_bridge() from another CPU
and called .get_modes inside the window held open by a kretprobe for
1000 ms after drm_bridge_add(), producing the report above in 3/3
runs.  With this patch applied, the same flow gave no report in 1/1
run and the callback returned normally.  The probe order is the same
on master b3b75d4f18c4, where this patch applies; checkpatch --strict
is clean once the submitter's Signed-off-by line is added.

A reproducer is available privately on request.

 drivers/gpu/drm/meson/meson_encoder_cvbs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_encoder_cvbs.c b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
index 22cacb1..8a1e811 100644
--- a/drivers/gpu/drm/meson/meson_encoder_cvbs.c
+++ b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
@@ -254,6 +254,6 @@ int meson_encoder_cvbs_probe(struct meson_drm *priv)
 
-	drm_bridge_add(&meson_encoder_cvbs->bridge);
-
 	meson_encoder_cvbs->priv = priv;
 
+	drm_bridge_add(&meson_encoder_cvbs->bridge);
+
 	/* Encoder */
-- 
2.43.0


