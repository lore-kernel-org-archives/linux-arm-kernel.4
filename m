Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1893E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fb0w/7hi;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=F8JI7x0K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bUkt2VtBwIgr7Vusyv38tQIM/Ki0JqAnykk3l2fafxs=; b=fb0w/7hiVgUzGO
	8Xs4Q7xtRM7CQ+vOT9XIT7ozZbvRY/uESbbSpO90HjzNpKbZiIm8aXFt7vVAHouDi7++GEcWmpkGz
	EAAqz/O8jGPVWllpKrcUDhxIM9qJUKnwDqimq9+LOELoL6Ba0GKmkdipqayOjj8DMWL83U8R7hTTy
	hsWBk4GL+SLO9y/STM7QrwRapg7HaXNyFy/zwMNGs+cmNMeuVI9rvN4x/47riU6RHM855COszIocs
	S0ncXOK0z7VCiVVnSc4p3szp7m5h74q3ypMCsY7iDZVUuS0GRXoN96L4P7L407yi6sZzCbrMP68Bz
	zrzevjYNWM3aCD5MOhuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8C7-0000000GIvA-44eY;
	Thu, 17 Dec 2026 09:54:39 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8BD-0000000GIF6-417C;
	Thu, 17 Dec 2026 09:53:45 +0000
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 0DE471D0C;
	Thu, 17 Dec 2026 10:50:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501052;
	bh=DoJihQLWAZxKLU1y9xtafvA4S9UBIKSMNWJy5LaozbQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=F8JI7x0K9r5tEAWj1jr2kAPpK1kWJ1Cwt3o7dwQVVuXzsiyGQJ8iCnA3mNcSMXVqJ
	 s21/d2kgUCdag9DzUL2sEzN1F102eeAZeE1hbmBFDBMQwf7J12cqAhVExAhMw0Qxt0
	 EU96H0iC+m+hAi9MfdBmiFkl2l0sUqNPn70xYUwo=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:21 +0100
Subject: [PATCH v3 08/24] media: Introduce default contexts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-multicontext-v3-8-29a163b875eb@ideasonboard.com>
References: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com>
In-Reply-To: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Jai Luthra <jai.luthra@ideasonboard.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 Naushir Patuck <naush@raspberrypi.com>, 
 David Plowman <david.plowman@raspberrypi.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Anthony McGivern <anthony.mcgivern@arm.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Nayden Kanchev <nayden.kanchev@arm.com>, 
 Konstantin Babin <konstantin.babin@arm.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Michael Riesch <michael.riesch@collabora.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Antoine Bouyer <antoine.bouyer@nxp.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>
Cc: Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6621;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=DoJihQLWAZxKLU1y9xtafvA4S9UBIKSMNWJy5LaozbQ=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EXgwp5cLEPyYQTFO9RPJ8XOM8aceCVRMnnA
 DA7DVoVmxyJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxFwAKCRByNAaPFqFW
 PJ8GD/9InFEvG3xu7jUllYwg+YaGv2pYASOr9LMHZD51+3m+aNxpkD9RaX7K9QP71C7uAJ9X5EV
 MT0C1XdYNqdsggNZrjqRbf934ziGaJ8dNo0oRxvPpz8JzmxIXLicNpVWqbhBAN4nc6jHHrFSWWl
 GsxuZdoK5o5Y/D+LP4YcYJPk0LlQ9TJsTIm+o9NN18TqtCtFQa9Wu44J+/ykYYeaVXS3XD68omE
 S7tkuezh+HO8yCXjEPKpMUJHw+KEW+BKFoUKBHQzKVON/L5L3omnOUKiFSYAx9vJvi3Vuvr9Dbr
 99BOIyAE7I91twlIYPp0yjmGJ+5wvDAWN9K3MyfhpbqChFC55DRLuvScWuKl1QHGxcBrReMooKV
 froTEbHazs+1v0aBqmFstV6H9Yab+TdwfcuECOeTTut2efwIOELdDrrhhrvw+v4ZwilvfndHKAl
 +hfMQjdkxQMF52SGp9edXT6RPJOMygQ2AXiwh6rmWJZDZ9KppT9YVAfyVKpJH5kwFpm7S41cDnL
 1xsy+0mfbMYT9TisDHVbDVEkqZHcJjRttzlbxMKifXdIhknkIyG5CnhXmnKiXstXItTFroBQyXy
 WAOfqyKdEeka7O3Yx9zI8owVLyM00OhpIr6wXN4d+emoAHBrICLfMHZjOZDGANAHm4uvs8KNjgP
 z5w9mKsNsnJciOA==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_015344_323861_1A04C35F 
X-CRM114-Status: GOOD (  19.65  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce the media device and video device default contexts.

Drivers ported to use multi-context support that used to work with a
non-context aware userspace (which doesn't call VIDIOC_BIND_CONTEXT)
shall continue to work even if they are context aware.

Provide a default context in the media device and in the video device
structures and let drivers allocate and release them with the newly
introduced operations.

Bind the video device default context to the default context of the
media device associated with the v4l2_dev.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 drivers/media/mc/mc-device.c       | 11 +++++++
 drivers/media/v4l2-core/v4l2-dev.c | 62 ++++++++++++++++++++++++++++++++++++--
 include/media/media-device.h       |  5 +++
 include/media/v4l2-dev.h           |  3 ++
 4 files changed, 78 insertions(+), 3 deletions(-)

diff --git a/drivers/media/mc/mc-device.c b/drivers/media/mc/mc-device.c
index 633f5d3f25b3..78be0f7f08fd 100644
--- a/drivers/media/mc/mc-device.c
+++ b/drivers/media/mc/mc-device.c
@@ -766,12 +766,23 @@ void media_device_init(struct media_device *mdev)
 	atomic_set(&mdev->num_requests, 0);
 	atomic_set(&mdev->num_request_objects, 0);
 
+	mdev->default_context = NULL;
+	if (mdev->ops &&
+	    mdev->ops->alloc_context && mdev->ops->destroy_context) {
+		if (mdev->ops->alloc_context(mdev, &mdev->default_context)) {
+			dev_err(mdev->dev,
+				"Failed to initialize media device default context\n");
+			return;
+		}
+	}
+
 	dev_dbg(mdev->dev, "Media device initialized\n");
 }
 EXPORT_SYMBOL_GPL(media_device_init);
 
 void media_device_cleanup(struct media_device *mdev)
 {
+	media_device_context_put(mdev->default_context);
 	ida_destroy(&mdev->entity_internal_idx);
 	mdev->entity_internal_idx_max = 0;
 	media_graph_walk_cleanup(&mdev->pm_count_walk);
diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core/v4l2-dev.c
index ff5373ccb003..5737697a97da 100644
--- a/drivers/media/v4l2-core/v4l2-dev.c
+++ b/drivers/media/v4l2-core/v4l2-dev.c
@@ -31,6 +31,8 @@
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-event.h>
 
+#include <media/media-device.h>
+
 #define VIDEO_NUM_DEVICES	256
 #define VIDEO_NAME              "video4linux"
 
@@ -220,8 +222,13 @@ static void v4l2_device_release(struct device *cd)
 	if (v4l2_dev->release == NULL)
 		v4l2_dev = NULL;
 
-	/* Release video_device and perform other
-	   cleanups as needed. */
+	/* Release default context. */
+#ifdef CONFIG_MEDIA_CONTROLLER
+	video_device_context_put(vdev->default_context);
+#endif
+	vdev->default_context = NULL;
+
+	/* Release video_device and perform other cleanups as needed. */
 	vdev->release(vdev);
 
 	/* Decrease v4l2_device refcount */
@@ -1117,7 +1124,56 @@ int __video_register_device(struct video_device *vdev,
 	/* Part 5: Register the entity. */
 	ret = video_register_media_controller(vdev);
 
-	/* Part 6: Activate this minor. The char device can now be used. */
+	/*
+	 * Part 6: Complete the video device registration by initializing the
+	 * default context. The defaul context serves for context-aware driver
+	 * to operate with a non-context-aware userspace that never creates
+	 * new contexts. If the video device driver is not context aware, it
+	 * will never implement 'context_ops' and will never use the default
+	 * context.
+	 */
+	vdev->default_context = NULL;
+#ifdef CONFIG_MEDIA_CONTROLLER
+	if (vdev->entity.ops && vdev->entity.ops->alloc_context &&
+	    vdev->entity.ops->destroy_context) {
+		struct media_device_context *default_context;
+
+		ret = vdev->entity.ops->alloc_context(&vdev->entity,
+					(struct media_entity_context **)
+					&vdev->default_context);
+		if (ret) {
+			pr_err("%s: default context alloc failed\n", __func__);
+			mutex_unlock(&videodev_lock);
+			goto cleanup;
+		}
+
+		default_context = vdev->v4l2_dev->mdev->default_context;
+
+		ret = media_device_bind_context(default_context,
+						&vdev->default_context->base);
+		if (ret) {
+			pr_err("%s: default context bind failed\n", __func__);
+			video_device_context_put(vdev->default_context);
+			vdev->default_context = NULL;
+			mutex_unlock(&videodev_lock);
+			goto cleanup;
+		}
+
+		if (vdev->entity.ops->bound) {
+			ret = vdev->entity.ops->bound(default_context,
+						      (struct media_entity_context *)
+						      vdev->default_context);
+			if (ret) {
+				video_device_context_put(vdev->default_context);
+				vdev->default_context = NULL;
+				mutex_unlock(&videodev_lock);
+				goto cleanup;
+			}
+		}
+	}
+#endif
+
+	/* Part 7: Activate this minor. The char device can now be used. */
 	set_bit(V4L2_FL_REGISTERED, &vdev->flags);
 	mutex_unlock(&videodev_lock);
 
diff --git a/include/media/media-device.h b/include/media/media-device.h
index e8f5beca6720..1f0d241d8b49 100644
--- a/include/media/media-device.h
+++ b/include/media/media-device.h
@@ -188,6 +188,9 @@ struct media_device_ops {
  * @fh_list:	List of file handles in the media device
  *		(&struct media_device_fh.mdev_list).
  * @fh_list_lock: Serialise access to fh_list list.
+ * @default_context: The default video device context. Used by drivers that
+ *		     support multi-context operation when operated by a
+ *		     non-context aware userspace.
  *
  * This structure represents an abstract high-level media device. It allows easy
  * access to entities and provides basic media device-level support. The
@@ -269,6 +272,8 @@ struct media_device {
 
 	struct list_head fh_list;
 	spinlock_t fh_list_lock;
+
+	struct media_device_context *default_context;
 };
 
 /* We don't need to include usb.h here */
diff --git a/include/media/v4l2-dev.h b/include/media/v4l2-dev.h
index dcdc1b4adfe0..b4089f03a1cb 100644
--- a/include/media/v4l2-dev.h
+++ b/include/media/v4l2-dev.h
@@ -237,6 +237,8 @@ struct v4l2_file_operations {
  * @ctrl_handler: Control handler associated with this device node.
  *	 May be NULL.
  * @queue: &struct vb2_queue associated with this device node. May be NULL.
+ * @default_context: pointer to &struct video_device_context for the default
+ *                   video device context.
  * @prio: pointer to &struct v4l2_prio_state with device's Priority state.
  *	 If NULL, then v4l2_dev->prio will be used.
  * @name: video device name
@@ -283,6 +285,7 @@ struct video_device {
 
 	struct vb2_queue *queue;
 
+	struct video_device_context *default_context;
 	struct v4l2_prio_state *prio;
 
 	/* device info */

-- 
2.56.1


