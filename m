Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E53606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wEsEfIcy;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=eO/SBj10
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uPY+fKJocy1270ufYGFEq2SVYjVX5PFZ2n+mmCSXi3Y=; b=wEsEfIcyJPIUmK
	4NIDPhCQahLwXVLHUbSO3VjhNj2A4r91ISQh85DLngb/Bt7PPttHT5g7kfPPUlVNkkGckrbb5JM+r
	x5nvf9ttlwglWGNiUiCLAExQDMfqaWMYEM1ZCI0Ol7RkUx1BomOq7z4xQexuaA9QFpS8dFQ7XJiT6
	cbTvgnfcFBr8BpxP1f73Hcq2u4qvXBOqQxxyCXMFhBbmUAZtF3yfCUIJNR86kXehq8pVuCoOfQuZn
	hZZaGcOSaVAlcLpJlwB5IkDfQgN+GMVAIQt4e8N9imP2CD4zAI26uGrxcR6E+ssecX8OhbrKqAIMa
	BU27cz6lT4/zIG0CcqcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUEy-00000001nUt-3ec5;
	Fri, 18 Dec 2026 09:27:04 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUEg-00000001nH8-1SCx;
	Fri, 18 Dec 2026 09:26:53 +0000
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 5179EB2D;
	Fri, 18 Dec 2026 10:23:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797585833;
	bh=kmPghVewtluew5Xu1LQdD939MnFHymI6LJoz8YgC+u8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=eO/SBj10SMzrF9CjzhYM/jMAonCqxczzZtyzzbwizQBiGdK+2rs88y29qBsRBALkj
	 INtQ7Q+LTMmdyQ6auvUMeqfGQsDNXuQMRAXGSxTgthShKWdiAvxmqafKVt08DJES0j
	 DGkSun6xHdUObda/+ouyrwQAQ7LXGU+Rn5iIePEs=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Fri, 18 Dec 2026 09:26:18 +0000
Subject: [PATCH v2 1/7] media: rppx1: Drop max_size param from
 rppx1_params()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-v4l2-isp-resume-v2-1-f0b5fb6c22ca@ideasonboard.com>
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
In-Reply-To: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
To: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>, 
 Jai Luthra <jai.luthra+renesas@ideasonboard.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Keke Li <keke.li@amlogic.com>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3282;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=kmPghVewtluew5Xu1LQdD939MnFHymI6LJoz8YgC+u8=;
 b=kA0DAAoByElXemxFdTIByyZiAGsk/FGiZGHIpbvguNK7knX7sXLkZXaEEbXu1oF6EK/NMZOpY
 4kCMwQAAQoAHRYhBCrK7DIOdl1v6bGab8hJV3psRXUyBQJrJPxRAAoJEMhJV3psRXUydfwP/3wG
 vUkNRa/iIfTaILQ5tWXV/KiNb5JLjVhceZJYKS/8d0kgBTkmRVWJyHLgrs71qe9RHTuB/YslIP1
 xH7+3f18zsMZpO+jHHRhEcchOdp4Owc9WgzNHNrKm125qNBSE+DuiCS9z/LujGPqzTuTkp78A7R
 JDtzkuM9xmBNCaBC363IAu5au3qbhy2t+i5JGZQyHdd4goMJu8EeaWjtxdmjS1khyBE7trY8EJB
 o3g81Kr4B7PBV3qU8g32hpBWyb7f302KpLeCrg8uhkNuWigvz5vowFevP8hpovK4gLp2BLhAk5M
 wRe6kzyOG9QVpOOE3OnCD4T0nj3hzrLOY5Qdnrc3zGKZI2CdDrSaUVEe4FosyozJaAfHvGeOp0g
 D5o/ptIaGhAxgWo6j977DTSScC7f46nLvO4leywSuTP3R2v6NnMI8UMsC8b4xwMC58nqSBXfpto
 PJHnp4ZoKvDfUJ9D8/hLBTs4nkWB+GtXsP5Qj8gl8rIpDdh/nE68gE85so/oiMR3N7pX29IYS/4
 D8yEVY05GHETJnXv4wu36omF3tCJyoKXI4Brd1r0wweWYcjuv8w3anCUOiLdHWc2vr5FpYaHLbx
 mGN2S2KiIpyMyu3I7+d5y+3VSYoNps3cRdgJZDaBMrA8zy4OO9XHh6ozYeAh15uZZpUcfhoXr5r
 5mcvG
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_012646_573749_1F0D2922 
X-CRM114-Status: GOOD (  16.00  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The maximum size of the buffer is currently passed in from the caller
but is available in rppx1-config.h. Include the header and drop the
parameter from the function.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---

I hope this change is ok; I'm not familiar with future plans for the
library driver, but it looks like the parameters max size should be
the same for any user of the library and that not parametising it is
ok.

---

Changes in v2:

	- None
---
 drivers/media/platform/dreamchip/rppx1/rpp_params.c | 7 +++++--
 drivers/media/platform/renesas/rcar-isp/core-io.c   | 3 +--
 include/media/rppx1.h                               | 2 +-
 3 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/dreamchip/rppx1/rpp_params.c b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
index 44b0c2e673b772771a7941ee594e4593251bf454..e8d27cef8832af247579b39aec15cbf2b67f09a4 100644
--- a/drivers/media/platform/dreamchip/rppx1/rpp_params.c
+++ b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
@@ -5,6 +5,8 @@
  * Copyright (C) 2026 Ragnatech AB
  */
 
+#include <linux/media/dreamchip/rppx1-config.h>
+
 #include <media/v4l2-isp.h>
 #include <media/videobuf2-v4l2.h>
 
@@ -37,7 +39,7 @@ rppx1_ext_params_blocks_info[] = {
 	RPPX1_PARAMS_BLOCK_INFO(GA_MV, ga),
 };
 
-int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
+int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
 		 rppx1_reg_write write, void *priv)
 {
 	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
@@ -45,7 +47,8 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
 	size_t block_offset;
 	int ret;
 
-	ret = v4l2_isp_params_validate_buffer_size(rpp->dev, vb, max_size);
+	ret = v4l2_isp_params_validate_buffer_size(rpp->dev, vb,
+				v4l2_isp_buffer_size(RPPX1_PARAMS_MAX_SIZE));
 	if (ret)
 		return ret;
 
diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index b60b91f43d42deed16c8feb3526bbb77a43b5b96..5eea8c721a25a01cc6c01ab49fef001ae2065a6b 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -536,8 +536,7 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	desc.count = 0;
 
 	/* Fill params body. */
-	ret = rppx1_params(io->core->rpp, vb, io->format.fmt.meta.buffersize,
-			   risp_conf_dma_prepare, &desc);
+	ret = rppx1_params(io->core->rpp, vb, risp_conf_dma_prepare, &desc);
 	if (ret)
 		return ret;
 
diff --git a/include/media/rppx1.h b/include/media/rppx1.h
index 2e761046db384a8dd17b1c66bb62c5ac14dec9a9..bb5f91f3174df5e29988a4ec3fb1d29f9db01ca6 100644
--- a/include/media/rppx1.h
+++ b/include/media/rppx1.h
@@ -28,7 +28,7 @@ int rppx1_stop(struct rppx1 *rpp);
 bool rppx1_interrupt(struct rppx1 *rpp, u32 *isc);
 
 typedef int (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
-int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
+int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
 		 rppx1_reg_write write, void *priv);
 
 void rppx1_stats_fill_isr(struct rppx1 *rpp, u32 isc, void *buf);

-- 
2.43.0


