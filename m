Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A33606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 21:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NhMJIeEK;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=DjmvvVpf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JobI5kS+UBt9rJHX/aoNSkzbKtQjZ0L9vs9MuINKOZ8=; b=NhMJIeEKv3URdt
	z7/xMw8wlY4QhdpOc7W5R/9RIMLfYJe4NwXs39Bve0sisTc+CEI5BmiTk35PAYB8kalzjjo2EVFiE
	q/x3SPAhDnS2L3IjmzMf05/zhVz1Vk0QdfTmWGSsL77WOA6xxxnpVG7HQhHPXRbPs6ft816p2O4zw
	kPcxPZ/7XwI3mqGQkZxMPIhK0fiYEGixKnIvKGK7LUUqUWbsz9nLjemvPzGIas94dwCVOlg8nDtoH
	FowzKiUiww+p/pbTmNsd3x384zRBbbkH2fhalWzCE5A1x4L7uo1ijeIWpMSEH70A9TRS1H620z6Cs
	I0ouS0WHYruo6T9GxS2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJES-00000000Rcw-3LMi;
	Thu, 17 Dec 2026 21:41:48 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJEP-00000000Ra4-00iq;
	Thu, 17 Dec 2026 21:41:47 +0000
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id C7523C6A;
	Thu, 17 Dec 2026 22:38:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543531;
	bh=WOTINRgi6XrR0Z3G9tjQybLmopgajlyys80Hnv0ryrc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=DjmvvVpfTefLUAMJCF75LdAOutDGvdJ5P/PpsQldec38mvfyVzvr0uvDRM7EfYbRu
	 e/S/s+rgQ5oBJE8SZ0T6WHNdjzSadvTAtTZGRt0q2geNIkLs/ZUpQ2Z9LX0d9tq+Gg
	 K2fgAWeX3T16D2j49xTcZ2NqKQY46WarJ59bxMpE=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:26 +0000
Subject: [PATCH v2 02/16] media: v4l2-device: Add struct v4l2_device.flags
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-2-bcabd822c335@ideasonboard.com>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
To: Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1698;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=WOTINRgi6XrR0Z3G9tjQybLmopgajlyys80Hnv0ryrc=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcQZbNcCm1YR7v1wVRNuMNqnYlrQ1c1atXtK
 32v1J7Oq8KJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEAAKCRDISVd6bEV1
 MmGYD/99FMa613txR94anJaD0aRhT5l+kVL7M8MFH2QBqh+ruSeiFU0wrRSryOnuIGbbRKbvN7b
 n2NZSIL4z4aDyW9U7F0f3YoGGIFHA6vRo4aacMyDmry8LXR+QCJ8o0V2ZOvIDPx+5GjH3Gv8n8Z
 /BCEq2YnAqb0VPlH7+sFwnWe9xjsqTxkFz6962XEr94+Fcp8cvXH2wdcfsEs77W1ThxSP2NzwW/
 Oh3LzSejA39c/0R2b0qYU/I+9ODlW2jNrqTADmmB/moEzpYtpA9v3lUX1TlizHx3Wb0Hz5Io2Td
 NA/ZxrgBppA6owETGx41hd1Ioo9ry0NiWtWA/UzN/p1n2RUtAVT7z6UPEJJeBfwtRl7DKHaE5ha
 CQ2okHJBTaAQbMk7uVn2vJAp/hZ0BLjflNtaN/Mn0XPTJ41Bg7ouO/QUZFkmhHr0IgO9fshHtwa
 ic7nE/rzBVo7/QDhkpJ+pAb24IFz7diJdJdpKIr5IpVUVD5HeBqlr8zq8Nd6OVg3+/p1y90G5Dx
 tTQGGZwsX2O20rcbVfgZyLLkWAebrsNCZy/3yDMJmrAhcBnILli3BaDDi38kVPoLBYUpQg6p6KI
 5/9DW6N091GfTyrxkBh0MrKRqvbo72I/hnoKpnJkLCV4TM09a1kOPff3CV/yFAS3YXxw+4U3c8A
 FK0OYB7l+3i51sw==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_134145_195824_B6967D3F 
X-CRM114-Status: GOOD (  13.03  )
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

Add a flags field to struct v4l2_device, along with a single flag
value that is designed to tell v4l2-async in which direction data
flows for this v4l2 device so that it knows how to set up device
links between subdevices connected using the async APIs.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

	- Substituted "OUTPUT" for "PRODUCER" and "INPUT" for
	  "CONSUMER"
---
 include/media/v4l2-device.h | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/include/media/v4l2-device.h b/include/media/v4l2-device.h
index 25f69b1b8db03d077f7570471d5c6910fcafe110..a8873ecd90ad5ddc1134fcfedee543d6b19f4698 100644
--- a/include/media/v4l2-device.h
+++ b/include/media/v4l2-device.h
@@ -15,6 +15,12 @@
 
 struct v4l2_ctrl_handler;
 
+/*
+ * Set this flag if this V4L2 device is primarily a consumer rather than a
+ * producer of data.
+ */
+#define V4L2_DEVICE_FL_IS_CONSUMER			BIT(0)
+
 /**
  * struct v4l2_device - main struct to for V4L2 device drivers
  *
@@ -30,6 +36,9 @@ struct v4l2_ctrl_handler;
  * @ref: Keep track of the references to this struct.
  * @release: Release function that is called when the ref count
  *	goes to 0.
+ * @flags: device flags. Can be:
+ *   %V4L2_DEVICE_FL_IS_CONSUMER - Set this flag if this V4L2 device is mainly
+ *   a consumer rather than producer of data.
  *
  * Each instance of a V4L2 device should create the v4l2_device struct,
  * either stand-alone or embedded in a larger struct.
@@ -54,6 +63,7 @@ struct v4l2_device {
 	struct v4l2_prio_state prio;
 	struct kref ref;
 	void (*release)(struct v4l2_device *v4l2_dev);
+	u32 flags;
 };
 
 /**

-- 
2.43.0


