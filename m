Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778E0606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 21:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kD+9NNV4;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=gt5DwbM2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dbg6Z0P5HpDnFe+3TCFSoH08cZzvBXMuTOAQfNo7sr8=; b=kD+9NNV4k6E9U1
	9UCAJ7iOxU/Nua84B/RoHTHpgSblZ6YxgwBslX22FWle88kv8BvkyFGY3vJX/iwR80v+gDa1RY2qJ
	cyWxoNEveUTkTj04VMGTNqjCbiKKvKTHExkPvEVdLN5y4uO3pCnH5mEQi+38TjioUiY5SmDDAbdWF
	/ibFQtss9AZDXVMZwmY6HyZq/AujGd5kU0eHfUKKZUKPqjTQy3lE9h+UlJm5Sub6lzWR7fULMiQYH
	Bq+mV1fr5Fo/BwiBBg0hYI7q4VRFg1+Iqn+xsRBZ511pvZGqKtF7RB2+XjbINq1Qwpte4AvX8sboE
	h9gSPigYkcYAqY40swpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJHC-00000000TI1-1VqX;
	Thu, 17 Dec 2026 21:44:38 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJET-00000000Rc9-31Ne;
	Thu, 17 Dec 2026 21:41:55 +0000
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id D478DC59;
	Thu, 17 Dec 2026 22:38:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543537;
	bh=cIJuGhFzE+C1p7jdzvoKuwo94G7eoa4L5+ZWltPxFXY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=gt5DwbM2GJm0S26EsylhgTvBowgKQu6e2SNZm115L8EvomgzoTqGpt8imsLe5ONJU
	 bxa8opeOM+NY1xEO6uJFnSJnUQVM1NxlfiXjJNJC04GOhoyVCH31U2SJyjwtDOSqdF
	 /WYyed9QH0Y2nUCy3UqkgR/MThzsRg/GsIyJiQSE=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:37 +0000
Subject: [PATCH v2 13/16] media: rkisp1: Control ISP streams from resizer
 ops
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-13-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3744;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=cIJuGhFzE+C1p7jdzvoKuwo94G7eoa4L5+ZWltPxFXY=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcSRCWDEs6Zjxa9ArXkACrTtPbW8/cyK00Y2
 ddfXuRX/OuJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEgAKCRDISVd6bEV1
 MlNAD/9l7Cixf1GvXYQI6ZzXmLbQInbKBWlqPHXhcI1FZZ5gBJXuCrMPYr3n+i0k241ODIpCZ8c
 XskkbpGifloSUoUFJZjaqbKS2McBfFw1oBf7mKU7/JdKrzGJY2vcivXzDSwREhrhu5V5QZzsf1E
 VS7vB+WMNCqC438DCtiLmDrkrYY47qFYsw9TJGBe3+RAD7H2dWwa4bVTb4+F/FOKQ4knQXMg21E
 q9Y5seLwvj7G+QVCojkZjFA4LEPi5/l0fA0IMj+K39yPjdKxToKPy7zY2Hl07pKDU/JE38I956B
 gDA2HCEBdea3MIiVwGZNRt/87wgbc8Rvh1y5/vVrUU69aZoXfavNd0joOekYSi2oIUE6GthIYIb
 0JFFgJNUX4cv2jePUG7vG90ooA2QIlKtm66sCRLOEjQM8x6QG/h4g4Mp/4A7bsiSHnu0BCmbH4N
 zQZOhQfdxcfIRwutg8y0QWHsD2f9mKSihMJnbbAiudEHDpa43S+wKrLfQbr4IykWuEnTfCM62cg
 mh62EgG/INuA6FtuGEJrnTrf9tNCJ8FUlCP3q6F2aOrjd/tWfOA95+BGO1BPyCyGXItXAG9q7H+
 aegb4+ocm7Ykp+huo8qgh3dkPeU0TqMfKBTTv0N9ED6MTkXRcyBJZXk6s5arcQ4Y3KL9JIPOliR
 3u9IVLq++B5G/HQ==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_134149_977640_FA33E7A9 
X-CRM114-Status: GOOD (  14.55  )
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

Currently the rkisp1 driver enables or disables streams for both the
ISP and resizer subdevices in the call-chain of its VB2 queue start
and stop streaming operations. We generally want to start only the
direct provider's streams, so keep control of the resizer streams in
the VB2 queue operations but move handling of the ISP's streams to
the resizer's .enable_streams() and .disable_streams() operations.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 .../platform/rockchip/rkisp1/rkisp1-capture.c      | 24 ----------------------
 .../platform/rockchip/rkisp1/rkisp1-resizer.c      | 18 +++++++++++++++-
 2 files changed, 17 insertions(+), 25 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
index fcc6f06437e182c0510fab7df5a50dfe7d0cb48a..84d66da484df7cbc29700efc433b1271d594ff78 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
@@ -1067,15 +1067,6 @@ static void rkisp1_pipeline_stream_disable(struct rkisp1_capture *cap)
 	struct rkisp1_device *rkisp1 = cap->rkisp1;
 
 	rkisp1_cap_stream_disable(cap);
-
-	/*
-	 * If the other capture is streaming, isp and sensor nodes shouldn't
-	 * be disabled, skip them.
-	 */
-	if (rkisp1->pipe.start_count < 2)
-		v4l2_subdev_disable_streams(&rkisp1->isp.sd,
-					    RKISP1_ISP_PAD_SOURCE_VIDEO, BIT(0));
-
 	v4l2_subdev_disable_streams(&rkisp1->resizer_devs[cap->id].sd,
 				    RKISP1_RSZ_PAD_SRC, BIT(0));
 }
@@ -1099,23 +1090,8 @@ static int rkisp1_pipeline_stream_enable(struct rkisp1_capture *cap)
 	if (ret)
 		goto err_disable_cap;
 
-	/*
-	 * If the other capture is streaming, isp and sensor nodes are already
-	 * enabled, skip them.
-	 */
-	if (rkisp1->pipe.start_count > 1)
-		return 0;
-
-	ret = v4l2_subdev_enable_streams(&rkisp1->isp.sd,
-					 RKISP1_ISP_PAD_SOURCE_VIDEO, BIT(0));
-	if (ret)
-		goto err_disable_rsz;
-
 	return 0;
 
-err_disable_rsz:
-	v4l2_subdev_disable_streams(&rkisp1->resizer_devs[cap->id].sd,
-				    RKISP1_RSZ_PAD_SRC, BIT(0));
 err_disable_cap:
 	rkisp1_cap_stream_disable(cap);
 
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c
index ce0b2c68cf826992ed07c453a611a7cab7dfb96a..cc7695c1267fc75b6e9a9518786e79c82daaa435 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c
@@ -633,7 +633,15 @@ static int rkisp1_rsz_enable_streams(struct v4l2_subdev *sd,
 	if (rkisp1_has_feature(rkisp1, DUAL_CROP))
 		rkisp1_dcrop_config(rsz, state);
 
-	return 0;
+	/*
+	 * If the other capture is streaming, isp and sensor nodes are already
+	 * enabled, skip them.
+	 */
+	if (rkisp1->pipe.start_count > 1)
+		return 0;
+
+	return v4l2_subdev_enable_streams(&rkisp1->isp.sd,
+					  RKISP1_ISP_PAD_SOURCE_VIDEO, BIT(0));
 }
 
 static int rkisp1_rsz_disable_streams(struct v4l2_subdev *sd,
@@ -644,6 +652,14 @@ static int rkisp1_rsz_disable_streams(struct v4l2_subdev *sd,
 		container_of(sd, struct rkisp1_resizer, sd);
 	struct rkisp1_device *rkisp1 = rsz->rkisp1;
 
+	/*
+	 * If the other capture is streaming, isp and sensor nodes shouldn't
+	 * be disabled, skip them.
+	 */
+	if (rkisp1->pipe.start_count < 2)
+		v4l2_subdev_disable_streams(&rkisp1->isp.sd,
+					    RKISP1_ISP_PAD_SOURCE_VIDEO, BIT(0));
+
 	if (rkisp1_has_feature(rkisp1, DUAL_CROP))
 		rkisp1_dcrop_disable(rsz, RKISP1_SHADOW_REGS_ASYNC);
 	rkisp1_rsz_disable(rsz, RKISP1_SHADOW_REGS_ASYNC);

-- 
2.43.0


