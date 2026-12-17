Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFE9606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pjWy0mMm;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=v1msQ5Rv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dFX+l54wikZJFMbTOjEKtz5KVwrQnKBZ7k6rxxpdGeU=; b=pjWy0mMmN+wD71
	W20y+K4z+PC2C8ErXv8trwawMPonFx5X3S5OQf2eAyxzap5pz2GBqKU/PQ7N0J+kUUtGvak/ABSYA
	uzPV0T8lqRuMcgw23+2A2lV6O9bYZTfmTaeZNvw2VNcj9GzJ36aJI8HEz9WEwK4Pd3tD4+TAF2N0B
	q1IdGrRkCpNIlCv6f3KpXMM0AU7g356IGJxg2ir4TMqGU46dL4EEPmydj80Zcu5EwoOVtwHWrJT7B
	x8zLoRSpf+q2UeiPHImRH/WPLyzVZHouCTkigEiTnqK6waP98j0BLMc5OAqCpGl39ieqi6BalAUFx
	PY+C5InX1sGRtaJHgg4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Bw-0000000GInx-10py;
	Thu, 17 Dec 2026 09:54:28 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8BD-0000000GIF3-0ukr;
	Thu, 17 Dec 2026 09:53:44 +0000
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id BD7321F36;
	Thu, 17 Dec 2026 10:50:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501050;
	bh=pWINrsW41lHG6QPQltKtX4bGHQQVOMULj40k/jCoYrA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=v1msQ5RvX8xumZf6+mxDZrADiEbnHuY3y1IDqZjQXXuwbcU/ZNCoS7f/F80YA0V+L
	 yX/DYfdF49OM2ODxWijVGBeqtLCsQoz7tCGMD0arU+ZSxTYd+oPx4Qz67YuiUsI+tj
	 TvuJvjHj0QkirDMD9H0Ykr9jP93msL9eEbeHHj6g=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:20 +0100
Subject: [PATCH v3 07/24] media: Documentation: Document
 VIDIOC_BIND_CONTEXT ioctl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-multicontext-v3-7-29a163b875eb@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3579;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=pWINrsW41lHG6QPQltKtX4bGHQQVOMULj40k/jCoYrA=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EXaunto5geVOFrdHUOSeygt+AOxhtqJThV0
 pX3FVafbJOJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxFwAKCRByNAaPFqFW
 PNV0D/0RrHaYNml+PndGhkTi34P29J7nHUrLpsb6PQQIS3s8bf1wRgLjcb0eZGH5/RVb8ZnGRoS
 tD34veqfKuwfUznxS8AFvT12Y7Cheh3jb25oA8onU55B6BJTWup+RiHhYKd5MikFm/6QIA/HbQK
 YAi+aP9RjVN2S0274XHrlIkzIGJiY0V/YjHdZ1PEOZKWtu9kfAdGf+aVwu2ykz0D2BGYdW8euOS
 Tfm5zsSyHwNvL33etzku4OT2btW9n6nqd1BOd/PvLDMONfJgHaKn8/xJW2ziSIn9ZyyUr5JkSCa
 7mGF6J82uQrsfNb/HJ2XJezzgFdUDGzmxrYu9V5tFM3Cdp74DCL8qXk9SCDxmASEVhn9iaZ8C/0
 plqV4OxudVTbRiwZTPkj+fclrvdiNRCZm+HdQ4n+KPmRoXo9rZAv4GdQ/53mUeGhBs2YLAomoim
 MWrGfhDHoCWzxCkNB6iF4L7H3grlvrIt5XIHsSCfGAinueC0fW0heuFHly2mfBXXy6GXTAMxdW8
 GzqYarwezHYSer7+/ljBvp6mxn/4GsDAgsqtNWnaCGOr/ISvgWZdXQmE8WsmAhU6UiMqakJL5sC
 SyByJVAM0xFi19IhsTlTN8h7/4U5x5gjsnJVKWT6JLPXmPKpzBmItarAf27rZNevuRzeVTwbyn6
 Xw/+h//wwIlbuIA==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_015343_658628_93D0830D 
X-CRM114-Status: GOOD (  15.63  )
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

Document the newly introduced VIDIOC_BIND_CONTEXT ioctl.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 .../userspace-api/media/v4l/user-func.rst          |  1 +
 .../media/v4l/vidioc-bind-context.rst              | 83 ++++++++++++++++++++++
 2 files changed, 84 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/user-func.rst b/Documentation/userspace-api/media/v4l/user-func.rst
index 5fc95c792408..03a9254af747 100644
--- a/Documentation/userspace-api/media/v4l/user-func.rst
+++ b/Documentation/userspace-api/media/v4l/user-func.rst
@@ -13,6 +13,7 @@ Function Reference
 
     func-close
     func-ioctl
+    vidioc-bind-context
     vidioc-create-bufs
     vidioc-cropcap
     vidioc-dbg-g-chip-info
diff --git a/Documentation/userspace-api/media/v4l/vidioc-bind-context.rst b/Documentation/userspace-api/media/v4l/vidioc-bind-context.rst
new file mode 100644
index 000000000000..9c8353362671
--- /dev/null
+++ b/Documentation/userspace-api/media/v4l/vidioc-bind-context.rst
@@ -0,0 +1,83 @@
+.. SPDX-License-Identifier: GFDL-1.1-no-invariants-or-later
+.. c:namespace:: V4L
+
+.. _VIDIOC_BIND_CONTEXT:
+
+*************************
+ioctl VIDIOC_BIND_CONTEXT
+*************************
+
+Name
+====
+
+VIDIOC_BIND_CONTEXT - Bind a video device to a media context
+
+Synopsis
+========
+
+.. c:macro:: VIDIOC_BIND_CONTEXT
+
+``int ioctl(int fd, VIDIOC_BIND_CONTEXT, struct v4l2_context *argp)``
+
+Arguments
+=========
+
+``fd``
+    File descriptor returned by :c:func:`open()`.
+
+``argp``
+    Pointer to struct :c:type:`v4l2_context`.
+
+Description
+===========
+
+This ioctls is used to bind an open video device instance, identified by
+the ``fd`` argument to a media device context, identified by the ``context_fd``
+field of struct :c:type:`v4l2_context`.
+
+The identifier of the media device context to bind the video device to is the
+file descriptor returned by a call to :c:func:`open()` on the media device
+the video device is part of.
+
+The ``VIDIOC_BIND_CONTEXT`` ioctl is only valid if the media device the video
+device is part of declares support for multi-context operations by setting the
+``MEDIA-DEVICE-FL-CONTEXT`` bit in the ``flags`` field of struct
+:c:type:`media_device_info` as returned by a call to the
+``MEDIA_IOC_DEVICE_INFO`` ioctl.
+
+After calling this ioctl on the file descriptor ``fd`` all the operations on
+said ``fd`` will be isolated at the process level from the ones performed
+on other file descriptors referring to the same video device.
+
+The binding association performed by ``VIDIOC_BIND_CONTEXT`` stays valid
+until the bound file descriptor is closed.
+
+
+.. c:type:: v4l2_context
+
+.. tabularcolumns::  |p{7.4cm}|p{4.4cm}|p{5.5cm}|
+
+.. flat-table:: struct v4l2_context
+    :header-rows:  0
+    :stub-columns: 0
+
+    * - __u32
+      - ``context_fd``
+      - The file descriptor that identifies a media device context, as returned
+        by a call to :c:func:`open()` on the media device the video device
+        belongs to.
+
+Return Value
+============
+
+On success 0 is returned, on error -1 and the ``errno`` variable is set
+appropriately. The generic error codes are described at the
+:ref:`Generic Error Codes <gen-errors>` chapter.
+
+ENOTTY
+   The video device driver doesn't implement support for multi-context
+   operations.
+
+EINVAL
+    The media device context file descriptor is not valid or the binding
+    operation failed.

-- 
2.56.1


