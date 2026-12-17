Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899C4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 21:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W7fQvgSY;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ZFJyJaut
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=59sepV15AhQk2iIRARR34IjZKb44D64Sf55/13OOtG4=; b=W7fQvgSYTxS1F1
	Zad7zmJDrn3JZrM10078FB3K6LrABNUo9eadsGdRjEMW3x1Zjz8devkJe+82Iuma0NCDx3bYehaqO
	PvCn9TMYqPWsxtPxyf1cLPQykdS20EeIJZlKWeZN73RaYD5lhQY+plWXCTiaS2fS5bAaJjBvVLIM2
	GlQHJy4nfqGIYyvnEfiqoGsvaIrnBY6/jQ8b/j4w4Wssrzrhoeq8aEYQBn0gm71h9WcjaxICgLFHA
	PQZOkLWhaxWg9O8MdC+PSbqtRhugTgCJLP54lcsZo5IMS/p0XHu3jvZEhPfnMVo8g+Jn6n432KLdr
	9k3DejOu8imsEbaN8AWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJFJ-00000000SSN-3TYU;
	Thu, 17 Dec 2026 21:42:41 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJET-00000000Rby-1kPs;
	Thu, 17 Dec 2026 21:41:53 +0000
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id C01F1232A;
	Thu, 17 Dec 2026 22:38:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543536;
	bh=y5kE9pjTr2VG+tPqJLsUDAW+rF3EJX+e7FYtrcXgFwQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ZFJyJautORk5QdRF5+dhR4NgjqjqboqJ/2fzVurN/ZgW3L0Z8E7NB5IDgqTWiGt15
	 fRVo00JEY3FkMikk5M+/6gt2qXhmn1KvGRnZDamfA+nnde7a/foEJ41Ly9z7U1/9LP
	 aoCtSYu2Yr/JBH7z5P3O7eSvsuhcnZJrFeX588DY=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:35 +0000
Subject: [PATCH v2 11/16] media: rkisp1: Switch resizer subdevice to
 .enable/disable_streams()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-11-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3845;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=y5kE9pjTr2VG+tPqJLsUDAW+rF3EJX+e7FYtrcXgFwQ=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcSC6hwnhFFfJ9Rmt/hmmm9+mOsep6+oZOy+
 Y0XqBtPh5SJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEgAKCRDISVd6bEV1
 MjP6D/4+Rlj4dHl07t10ADP+hRPzhy7kbMURcynUj6mRTi8DJyiDkjoblotgTORBi8YO8s2XvQW
 GizU/7mp4CN8EyVUZgP5E3vNPVhWXBLS4dlchKoSwQPOx4hnW+Ynk36S+KZnqNqGRCaKRUh6b29
 OFQtyFCKKGxY9GnpgimKlcvUsLnEKR4RcWVv0dCBaEb+dBXXC3nqd3j3yWJf20EX9BDACV3NGBK
 jGMAN7YQu5A4r3smZZIlzRJ7lVt//8qKpfBG0UC0xZNLdzDUq0mlv/08BE5opcOJ+cggi7qiauo
 Lk8On4ipoTtHnyKUKbTakWSwKptDmoqkOQEX1mlDk7G9RvlmZfFLHNzO4stX0z0o7XO7nOzUmah
 e9lU96BlZMMEx4kIQeVtiAs5G34RMve4yM8UJjPMnekmRemkxHNwQuOg3xRgiajYZPQvSBMHgg1
 iCBmMYDLsSgsMTacT0Ipis0lOjWLJ+7E47M4/fMmdrCPCDao3QA+PMyz7IvqXgQQAzl8HX+UFsk
 GQDjqSOHMIYrV1XQA1TY66OIrcZzeGTGC7flsCLzJ9wCiXGJOdFO2qGmMCb60l3m7sihFgc3eaK
 Cm4VGc8uxWJTlkZOocGiKYy6SlWeuHlLGIXCbuKiTUBZ0VMScmCd7pN9YRO4N5vzPyC0hwCSS9m
 lsbYZ29m8VtDaHg==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_134149_623337_1CBD9EB2 
X-CRM114-Status: GOOD (  13.11  )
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

The rkisp1 driver's resizer subdevices currently use the legacy
.s_stream() operation. Switch to the newer .enable_streams() and
.disable_streams().

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 .../platform/rockchip/rkisp1/rkisp1-resizer.c      | 62 +++++++++++-----------
 1 file changed, 32 insertions(+), 30 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c
index 5926917434af441f718b46388860139600af0fe2..ce0b2c68cf826992ed07c453a611a7cab7dfb96a 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c
@@ -615,20 +615,9 @@ static const struct media_entity_operations rkisp1_rsz_media_ops = {
 	.link_validate = v4l2_subdev_link_validate,
 };
 
-static const struct v4l2_subdev_pad_ops rkisp1_rsz_pad_ops = {
-	.enum_mbus_code = rkisp1_rsz_enum_mbus_code,
-	.get_selection = rkisp1_rsz_get_selection,
-	.set_selection = rkisp1_rsz_set_selection,
-	.get_fmt = v4l2_subdev_get_fmt,
-	.set_fmt = rkisp1_rsz_set_fmt,
-	.link_validate = v4l2_subdev_link_validate_default,
-};
-
-/* ----------------------------------------------------------------------------
- * Stream operations
- */
-
-static int rkisp1_rsz_s_stream(struct v4l2_subdev *sd, int enable)
+static int rkisp1_rsz_enable_streams(struct v4l2_subdev *sd,
+				     struct v4l2_subdev_state *state, u32 pad,
+				     u64 streams_mask)
 {
 	struct rkisp1_resizer *rsz =
 		container_of(sd, struct rkisp1_resizer, sd);
@@ -636,35 +625,48 @@ static int rkisp1_rsz_s_stream(struct v4l2_subdev *sd, int enable)
 	struct rkisp1_capture *other = &rkisp1->capture_devs[rsz->id ^ 1];
 	enum rkisp1_shadow_regs_when when = RKISP1_SHADOW_REGS_SYNC;
 	bool has_self_path = rkisp1_has_feature(rkisp1, SELF_PATH);
-	struct v4l2_subdev_state *sd_state;
-
-	if (!enable) {
-		if (rkisp1_has_feature(rkisp1, DUAL_CROP))
-			rkisp1_dcrop_disable(rsz, RKISP1_SHADOW_REGS_ASYNC);
-		rkisp1_rsz_disable(rsz, RKISP1_SHADOW_REGS_ASYNC);
-		return 0;
-	}
 
 	if (has_self_path && other->is_streaming)
 		when = RKISP1_SHADOW_REGS_ASYNC;
 
-	sd_state = v4l2_subdev_lock_and_get_active_state(sd);
-
-	rkisp1_rsz_config(rsz, sd_state, when);
+	rkisp1_rsz_config(rsz, state, when);
 	if (rkisp1_has_feature(rkisp1, DUAL_CROP))
-		rkisp1_dcrop_config(rsz, sd_state);
+		rkisp1_dcrop_config(rsz, state);
 
-	v4l2_subdev_unlock_state(sd_state);
+	return 0;
+}
+
+static int rkisp1_rsz_disable_streams(struct v4l2_subdev *sd,
+				      struct v4l2_subdev_state *state, u32 pad,
+				      u64 streams_mask)
+{
+	struct rkisp1_resizer *rsz =
+		container_of(sd, struct rkisp1_resizer, sd);
+	struct rkisp1_device *rkisp1 = rsz->rkisp1;
+
+	if (rkisp1_has_feature(rkisp1, DUAL_CROP))
+		rkisp1_dcrop_disable(rsz, RKISP1_SHADOW_REGS_ASYNC);
+	rkisp1_rsz_disable(rsz, RKISP1_SHADOW_REGS_ASYNC);
 
 	return 0;
 }
 
-static const struct v4l2_subdev_video_ops rkisp1_rsz_video_ops = {
-	.s_stream = rkisp1_rsz_s_stream,
+static const struct v4l2_subdev_pad_ops rkisp1_rsz_pad_ops = {
+	.enum_mbus_code = rkisp1_rsz_enum_mbus_code,
+	.get_selection = rkisp1_rsz_get_selection,
+	.set_selection = rkisp1_rsz_set_selection,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = rkisp1_rsz_set_fmt,
+	.link_validate = v4l2_subdev_link_validate_default,
+	.enable_streams = rkisp1_rsz_enable_streams,
+	.disable_streams = rkisp1_rsz_disable_streams,
 };
 
+/* ----------------------------------------------------------------------------
+ * Stream operations
+ */
+
 static const struct v4l2_subdev_ops rkisp1_rsz_ops = {
-	.video = &rkisp1_rsz_video_ops,
 	.pad = &rkisp1_rsz_pad_ops,
 };
 

-- 
2.43.0


