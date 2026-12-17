Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D6D606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 21:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yZ0W+a7s;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=bhR3ucb9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/RYZLUaS56/NAellsfCERec92g/aLOBA5TsAtIJ+Poc=; b=yZ0W+a7sERl2FQ
	02JIAxgkNPo8ZAXp9uP7z7opgmd6fpwxrlWLgqUAtULOGACk6uTGAo6uVIRtDNGaVBRAXlo51qOk7
	d9NOo+OAjkHQMSiO6WSv/wu7kpIuYNO7Pe7hTO4w7iYxe8VWicPIeJmeoUpMsHgfxwSQ+tZWl6g+u
	S1mOUZhbJTUwiReDJvWor636iEo3itP9sxuyX/Vxso3BdhC2WvjcJEqa0TVSshfsKD3GS2PPu0m2L
	P2NoZRQZrjIto5sWz5CuJLnnlp6YJ/VtVQpH5wsWPdhe/LKVyhxxbIOBC6xBAijcmQ0u6hrGlf//h
	EgyUaM7IxvYbm2xBYZoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJET-00000000RdR-03cp;
	Thu, 17 Dec 2026 21:41:49 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJEP-00000000Ra6-3jDT;
	Thu, 17 Dec 2026 21:41:47 +0000
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id DD3BC1716;
	Thu, 17 Dec 2026 22:38:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543532;
	bh=63/4yS4PY5c7NTt9sWRHuP1iZN3hmIz1RZjwQKEMH9w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=bhR3ucb9/3zmUsodbxm7IubZyCvR9vYhHfj9sbkEqinGSafzeKz6VEBaxgqNLbCDs
	 XCKWhAHhzEM+9jQrvXrIOg46Yh//fdYZgSLHIRbz0LPujUgRCogsLWUVwrMIr/MLF5
	 sb5AYADqjj3cmqv1f8ucrj2BEiwd36NE6lMkyCp8=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:28 +0000
Subject: [PATCH v2 04/16] media: rkisp1: Drop an unnecessary variable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-4-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1827;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=63/4yS4PY5c7NTt9sWRHuP1iZN3hmIz1RZjwQKEMH9w=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcQ0Uvle3pmx6de7M9zF3tZpstMJoQYr7cmo
 53Yb4wNAMKJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEAAKCRDISVd6bEV1
 MvPlD/4yZuZl+5NSMhD5gP84ZQk4R080m/ypIMvQH+ojfSXaABw9btCMXWMwyP7VK0LzSPeGeio
 PUD0kptKXUKI6h8imrYdqjIcoaw3l5kb1rbILffKFMFxRYNOJ/MKRumaDsGOt3nyvViUT+WKobE
 6SbhFNoRnM0GdTiZZZJYwX5jnQSVWyE1S4UUVVIyK4vhv36B8yGq3DuH6pb7QBolQXo6FCsqEEq
 0W1JjyoV4UC/qsN6NPnWjmpQZD6VrXeiuvwwQ04rFSOW0rwbavB09kVzQcnjjPazxbyRUFfsL89
 zUg0AVWOVXfaQ/HnpucVV+YjLgqP+U8NVaioej1upVwVkecU710zmWAglspy0S6L34+8mUt6oR3
 9uWSdI3urhCisSSHT3t1bm425Mt38iTbvJj46Xk+EkJAj8r0V1yqrxENlVaqFRp96dEC/tG7OLx
 OyV/k+evtS4QK5woL9cYgOoaOiqY+QA81osYag9ATjMnm1IEcjBKPBJLrcbtjqW6YgbdfJdewVN
 DWZKHNGUTFaa3PR+GQ5/SqCxWLixaOQprLewCTyWU3c92x/dbnsu+r+eXMFbz+MhcXiw4Ka3qTB
 7cQHomJoYz6EqigM7oMjdQRtoqVXpmiYbt0kLPJuTFI/c/HAC3CYRMFLjQ4iz+4a1D2SZ/GKUEZ
 uIlA5u4uhlOkrFg==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_134146_098455_98759F97 
X-CRM114-Status: GOOD (  12.01  )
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

The source_pad variable in rkisp1_subdev_notifier_bound() is not
needed, and dropping it will make an upcoming change involving error
handling in this function more simple; drop it.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

	- None
---
 drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c
index e619a949dbc973e61014b26066d74f02b1c90010..e31be143d6db5397c2b19dd8a91f409b0c3ed531 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c
@@ -132,23 +132,22 @@ static int rkisp1_subdev_notifier_bound(struct v4l2_async_notifier *notifier,
 		container_of(notifier, struct rkisp1_device, notifier);
 	struct rkisp1_sensor_async *s_asd =
 		container_of(asc, struct rkisp1_sensor_async, asd);
-	int source_pad;
 	int ret;
 
 	s_asd->sd = sd;
 
-	source_pad = media_entity_get_fwnode_pad(&sd->entity, s_asd->source_ep,
-						 MEDIA_PAD_FL_SOURCE);
-	if (source_pad < 0) {
+	ret = media_entity_get_fwnode_pad(&sd->entity, s_asd->source_ep,
+					  MEDIA_PAD_FL_SOURCE);
+	if (ret < 0) {
 		dev_err(rkisp1->dev, "failed to find source pad for %s\n",
 			sd->name);
-		return source_pad;
+		return ret;
 	}
 
 	if (s_asd->port == 0)
-		return rkisp1_csi_link_sensor(rkisp1, sd, s_asd, source_pad);
+		return rkisp1_csi_link_sensor(rkisp1, sd, s_asd, ret);
 
-	ret = media_create_pad_link(&sd->entity, source_pad,
+	ret = media_create_pad_link(&sd->entity, ret,
 				    &rkisp1->isp.sd.entity,
 				    RKISP1_ISP_PAD_SINK_VIDEO,
 				    !s_asd->index ? MEDIA_LNK_FL_ENABLED : 0);

-- 
2.43.0


