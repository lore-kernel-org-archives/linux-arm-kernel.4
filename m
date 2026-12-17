Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9038A606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 21:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1mVJk19H;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=O4rxuwPM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aKjMAunIagPRQQm1IWX5SejpV4EopmYSGVxr7qwnlWM=; b=1mVJk19Hwn7Ngy
	fv+ekWIQKWqdOQMGQcyZtMrNzTeyAFxiQufwhGlVamjkEOVTr3oPEeKy4zyWAU1hshge+3NkCQWK4
	WpgLMxfSZHTGvQySKyElGCA2rn+tJeKsaGKX2BbIv09PVvsE/3U/ZBk45dTcoV8ClR/pVcpWge963
	EnwRD70mYAb8clsSilTOnyY0C05juW9CmYMbsyj9hUBQWRUF5jipr/a79WKBdZizrRgrpUrstASZM
	uT95ed27ckurxeHIRzqgCCO4b2iYWE4cyEv3RyNX2GQrduHjcRZw2/FEJlc9EABqv7LTlGXYGfHTp
	ifAkCxkSJaEjrqW4nQIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJFJ-00000000SSc-40eQ;
	Thu, 17 Dec 2026 21:42:41 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJET-00000000Rbv-0gQD;
	Thu, 17 Dec 2026 21:41:54 +0000
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 3F078228B;
	Thu, 17 Dec 2026 22:38:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543535;
	bh=z6t4aIe6VsFVp2oaFkam/dNlzmP4bH6+AhxN9aFUgK4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=O4rxuwPMAnG4LVnCCfMxkGHotnkp60Q0D7OVY1V+kaFuZQOIpbCCxxTFP83Z0ggl1
	 g26hxADLrcT1xOVn6qsIoo7EVz6BFrERTVPXWiXwe4C2s1ReK2ItotQB6/RJuuMwpe
	 gRXRf+bzltFLk/m67UXy/1HKbSFBcXy9hU0+6T7E=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:34 +0000
Subject: [PATCH v2 10/16] media: rkisp1: Call .enable_streams() /
 .disable_streams()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-10-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2389;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=z6t4aIe6VsFVp2oaFkam/dNlzmP4bH6+AhxN9aFUgK4=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcRLXtKQH+P38fJdN7xZbpC0RPHcWm4VpHw8
 QXeMRactB2JAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEQAKCRDISVd6bEV1
 Ms8PEACFqkqMZp8mSpMRzsFKjWbPmTMc/A6LbWEUINWjukgWbrqhYdKHLuwzyEgJQUGDs2cgwQz
 pL5GAGovMviyVRZEQZfaq/+BzbrHgQImwUwmIr2630eYGoOvQmub9INC+VCaoCTgHnAi9ijCrCT
 cRZmpCuoFNgisUcDKHqfnO4QmGKWvcS2gupp2jqwXOQ3S3Wj5r3IWmGE+mmQENukkN/LLUH7nXX
 bBdtiiwICAo+P+/8rnuC2Gm0Cyl3+c1BaLRs1E1GxlqqqetAteJYwgoyQZW7WasV8GQOIVWhvxl
 xk4Tp5qvaKXHqsHdLApZm/xQ2Vn7UbTVMKd0LDtL0rJAOxsKRWPH2PLkCMVtYzUNkmR8UNKu0CI
 yWFLnB6hWKqoteN1n5Ij3EI8PTDXXa0VYq83n7/wC867EQl/VpRCDrCS6R2I3CvzNo9AcBAobAP
 NPZRk0x9+PexWeFi9H5xlXdYDwnfhtXt/HKwnhZZuLRSN9RgK/YvYs7fU5uBLrNyuS4+TD5SO7U
 pTgInqAR/GNk76ZqmKNFsxX0Ggl48Wy204RZ7BZgDhPv5n1XuhQl2vFuR0Lf6lQZKdES/KkE4Wm
 8I0PiMrZmOnhaQzF1b7vYUCtPcHYsNh0ERuGhvDVB3VH7Bo0PbJ4FXyQTAb30fCpel+u2Qlu8kJ
 mJho445KoSgy9WA==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_134149_434284_749EC213 
X-CRM114-Status: GOOD (  10.36  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Call .enable_streams() and .disable_streams() for the ISP and resizer
subdevices instead of the legacy .s_stream(). The subdevices don't
actually support the new operations yet, but v4l2-core will auto
translate them for now.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 .../media/platform/rockchip/rkisp1/rkisp1-capture.c    | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
index 757fd35e248a89ff3a6af4e07491239e14dda9c4..fcc6f06437e182c0510fab7df5a50dfe7d0cb48a 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
@@ -1073,10 +1073,11 @@ static void rkisp1_pipeline_stream_disable(struct rkisp1_capture *cap)
 	 * be disabled, skip them.
 	 */
 	if (rkisp1->pipe.start_count < 2)
-		v4l2_subdev_call(&rkisp1->isp.sd, video, s_stream, false);
+		v4l2_subdev_disable_streams(&rkisp1->isp.sd,
+					    RKISP1_ISP_PAD_SOURCE_VIDEO, BIT(0));
 
-	v4l2_subdev_call(&rkisp1->resizer_devs[cap->id].sd, video, s_stream,
-			 false);
+	v4l2_subdev_disable_streams(&rkisp1->resizer_devs[cap->id].sd,
+				    RKISP1_RSZ_PAD_SRC, BIT(0));
 }
 
 /*
@@ -1093,8 +1094,8 @@ static int rkisp1_pipeline_stream_enable(struct rkisp1_capture *cap)
 
 	rkisp1_cap_stream_enable(cap);
 
-	ret = v4l2_subdev_call(&rkisp1->resizer_devs[cap->id].sd, video,
-			       s_stream, true);
+	ret = v4l2_subdev_enable_streams(&rkisp1->resizer_devs[cap->id].sd,
+					 RKISP1_RSZ_PAD_SRC, BIT(0));
 	if (ret)
 		goto err_disable_cap;
 
@@ -1105,15 +1106,16 @@ static int rkisp1_pipeline_stream_enable(struct rkisp1_capture *cap)
 	if (rkisp1->pipe.start_count > 1)
 		return 0;
 
-	ret = v4l2_subdev_call(&rkisp1->isp.sd, video, s_stream, true);
+	ret = v4l2_subdev_enable_streams(&rkisp1->isp.sd,
+					 RKISP1_ISP_PAD_SOURCE_VIDEO, BIT(0));
 	if (ret)
 		goto err_disable_rsz;
 
 	return 0;
 
 err_disable_rsz:
-	v4l2_subdev_call(&rkisp1->resizer_devs[cap->id].sd, video, s_stream,
-			 false);
+	v4l2_subdev_disable_streams(&rkisp1->resizer_devs[cap->id].sd,
+				    RKISP1_RSZ_PAD_SRC, BIT(0));
 err_disable_cap:
 	rkisp1_cap_stream_disable(cap);
 

-- 
2.43.0


