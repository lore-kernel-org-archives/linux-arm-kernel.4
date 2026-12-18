Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E028F606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XP4SrP2G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyOEVOBi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mmvBQhAHzFeCfqjchKP19bmPioKkIp8K6RGew6A0R0k=; b=XP4SrP2GWBRGomcTYti3DipQP0
	CXQj4nGargm89sRlbX4QVu75r3YN+3F9bDJ6zkAuU7TKnjZ6r3O8Ie215qNXBhOkgQ7AYD9HlqUej
	p90fWq1XEiMsEBQq1Whj3G3lygUmwul1hGD8rYsz6rZKap19YOGtLOa8QbWvi850yiIUvDyuRqRn7
	xWRBU7fFU+brOnfxi4TBsMxCtBZ3Lw2wswgV02D/jvc3n07ID8EnxhMWbLeKDJ8z++Rhvcf/7Q2/R
	kQSjVzxP19op0q0ctdRaHXLwPXXfzwB5VcRA/iH//s3JoAuU1Wq/ONP+kek/SMDrLHkjz1XlEzf9i
	FJGcMoiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYKS-00000002eOW-2G0i;
	Fri, 18 Dec 2026 13:49:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYJc-00000002dZI-0uZl;
	Fri, 18 Dec 2026 13:48:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E875045F95;
	Fri, 18 Dec 2026 13:48:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797601687;
	b=iZQb65QpBgV/PpQa5KAHIR8oGKt7FQzMtkGYtkmEPmPCprg/85QGczLQlnBXbVKp1iNE
	 usvt+GIU5luewTGOE8ktARTtVFR4S/wi+/5s0XLptuIWlQsetHwU/HYou9m2F/VRgfPRn
	 6dA0PK6kkmr4PRXvmtXXXGruBLvylVZD9VZPngOZzxYVj2uMk0y3eRC6hIx2m02ar1SVJ
	 52XXRueHpE+AdI0MSW26pUVxjLLtUc1562mOC0YZoXmrNO4UTW6trn8U9uIT3WeWDf0Nq
	 mZQuk82h8y1RAmu+h3Mp9kfjTxSGCDjdsIQQAvqdfPKJPkHHIZ8DgQL2cDA2BmkmFbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797601687;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mmvBQhAHzFeCfqjchKP19bmPioKkIp8K6RGew6A0R0k=;
	b=3bJngtdKXdQi6tWh2cgWOMC6O+zumaTW+WQLDwUvuhS/FSdPtbmGrtmc5iDBlwSQmBRq
	 Axh5t66RXonZ1vKAZXKIzPVtTvpPUSsN/ysxLE3mUMbaqzn+ww7uo6SypwtI0+pJ1uO2D
	 cZQjrVvuPdKdPEZ7RT43s4px0A9Jlnb67PQvc1bdddwIOFFXITVqwWb6Qheli7ot7pkoo
	 sHz30JBGuUpgew4grti1IqVa6FTDb2UpNQNcOhcut6R9Vj50G7pk5V+9HksXySQjAPQ7z
	 4pQKoLph9eTgp0SxWgFvuI7mpZ05rnaVxnETdCe9jzVpeD8c+A4ZSZYMRwVVw9xTiBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C34061F000E7;
	Fri, 18 Dec 2026 13:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601687;
	bh=mmvBQhAHzFeCfqjchKP19bmPioKkIp8K6RGew6A0R0k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RyOEVOBi2D43eQ/GhG/x8C4DtQADt6LbKpM60FfMYmgitKQFW2j+9gjC4QQ8nbivX
	 t36LDev29ftP9MITPGFTMDSghRCCJr+R8jruICEYiC2IOuDt5envfbNWEo4seZBeGD
	 uDi9G21eeG9rHdLndlI+jUrez/wcG9ryyGbSGnO8VLHJljUghQLcGYQjCxrn0cVZ4t
	 xL2dzuit6/WFlLxrFnUNI3TT2A+1KOXwfFx2YWsRMoLx+BiOJ9O6iLZtET+UnGC4ao
	 qfglC0rpVllA6pVsPLfHreQ4Zfs4kTR4N57SI2TEOt3FLabZ4e7WFJoZVTzjxt63I3
	 Z8+Z5+8VTSG9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3CE5855344;
	Fri, 18 Dec 2026 13:48:01 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:48:09 +0000
Subject: [PATCH 18/20] drm/meson: describe SoC-specific VPU pipelines
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-18-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
In-Reply-To: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=5476;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=moxe3rDPwKpL5SkvPia7A3JkCcmrEjcJgq3Y35YWZPQ=;
 b=7lAupIJWgdYUe9jRoEDnn0+/JLFidFdWHTevazdtsiy+PLrUg+7nocxENwJb4MJB1p6hVRmOi
 TFf9TElCyReAKVATGWB+en2NbzsLeJb6GjlVxAp7sqxTtyQjUMQ/17x
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-Endpoint-Received: by B4 Relay for ao.xu@amlogic.com/20261218 with
 auth_id=1920
X-Original-From: Ao Xu <ao.xu@amlogic.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: ao.xu@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ao Xu <ao.xu@amlogic.com>

Add SoC-specific VPU block and pipeline descriptions.

Define the available hardware blocks, block variants and pipeline
topology for the supported Meson SoCs.

Separate hardware topology descriptions from the common VPU block
and pipeline framework.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/meson_vpu_data.c | 202 +++++++++++++++++++++++++++++++++
 1 file changed, 202 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_vpu_data.c b/drivers/gpu/drm/meson/meson_vpu_data.c
new file mode 100644
index 000000000000..9384e0494dea
--- /dev/null
+++ b/drivers/gpu/drm/meson/meson_vpu_data.c
@@ -0,0 +1,202 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+#include <linux/array_size.h>
+#include <linux/bits.h>
+
+#include "meson_block.h"
+
+const struct meson_vpu_block_desc meson_blocks[MESON_MAX_BLOCK] = {
+	[MESON_OSD1_MIF] = {
+		.id = MESON_OSD1_MIF,
+		.type = MESON_BLOCK_OSD_MIF,
+		.index = 0,
+		.name = "osd1-mif",
+		.ops = &meson_osd_mif_ops,
+	},
+
+	[MESON_OSD_AFBC] = {
+		.id = MESON_OSD_AFBC,
+		.type = MESON_BLOCK_OSD_AFBC,
+		.index = 0,
+		.name = "osd-afbc",
+		.ops = &meson_osd_afbc_ops,
+	},
+
+	[MESON_OSD1_SCALER] = {
+		.id = MESON_OSD1_SCALER,
+		.type = MESON_BLOCK_OSD_SCALER,
+		.index = 0,
+		.name = "osd1-scaler",
+		.ops = &meson_osd_scaler_ops,
+	},
+
+	[MESON_OSDBLEND] = {
+		.id = MESON_OSDBLEND,
+		.type = MESON_BLOCK_OSDBLEND,
+		.index = 0,
+		.name = "osd-blend",
+		.ops = &meson_osd_blend_ops,
+	},
+
+	[MESON_VD1_MIF] = {
+		.id = MESON_VD1_MIF,
+		.type = MESON_BLOCK_VIDEO_MIF,
+		.index = 0,
+		.name = "vd1-mif",
+		.ops = &meson_vd_mif_ops,
+	},
+
+	[MESON_VD_AFBC] = {
+		.id = MESON_VD_AFBC,
+		.type = MESON_BLOCK_VIDEO_AFBC,
+		.index = 0,
+		.name = "vd-afbc",
+		.ops = &meson_vd_afbc_ops,
+	},
+
+	[MESON_VD1_SCALER] = {
+		.id = MESON_VD1_SCALER,
+		.type = MESON_BLOCK_VIDEO_SCALER,
+		.index = 0,
+		.name = "vd1-scaler",
+		.ops = &meson_vd_scaler_ops,
+	},
+
+	[MESON_POSTBLEND] = {
+		.id = MESON_POSTBLEND,
+		.type = MESON_BLOCK_POSTBLEND,
+		.index = 0,
+		.name = "postblend",
+		.ops = &meson_vpp_blend_ops,
+	},
+};
+
+static const enum meson_vpu_block_id gx_block_ids[] = {
+	MESON_OSD1_MIF,
+	MESON_OSD_AFBC,
+	MESON_OSD1_SCALER,
+
+	MESON_VD1_MIF,
+	MESON_VD_AFBC,
+	MESON_VD1_SCALER,
+
+	MESON_POSTBLEND,
+};
+
+static const enum meson_vpu_block_id g12_block_ids[] = {
+	MESON_OSD1_MIF,
+	MESON_OSD_AFBC,
+	MESON_OSD1_SCALER,
+
+	MESON_OSDBLEND,
+
+	MESON_VD1_MIF,
+	MESON_VD_AFBC,
+	MESON_VD1_SCALER,
+
+	MESON_POSTBLEND,
+};
+
+static const struct meson_vpu_block_variant gxbb_variant[MESON_MAX_BLOCK] = {
+	[MESON_OSD1_MIF] = { },
+	[MESON_POSTBLEND] = {
+		.caps = BIT(CAP_VPP_BLEND) | BIT(CAP_VPP_BLEND_GXBB),
+	},
+};
+
+static const struct meson_vpu_block_variant gxm_variant[MESON_MAX_BLOCK] = {
+	[MESON_OSD1_MIF] = {
+		.caps = BIT(CAP_OSD_AFBCD) | BIT(CAP_OSD_AFBCD_GXM),
+	},
+	[MESON_OSD_AFBC] = {
+		.caps = BIT(CAP_OSD_AFBCD) | BIT(CAP_OSD_AFBCD_GXM),
+	},
+	[MESON_POSTBLEND] = {
+		.caps = BIT(CAP_VPP_BLEND) | BIT(CAP_VPP_BLEND_GXBB),
+	},
+};
+
+static const struct meson_vpu_block_variant g12_variant[MESON_MAX_BLOCK] = {
+	[MESON_OSD1_MIF] = {
+		.caps = BIT(CAP_OSD_AFBCD) | BIT(CAP_OSD_AFBCD_G12A),
+	},
+	[MESON_OSD_AFBC] = {
+		.caps = BIT(CAP_OSD_AFBCD) | BIT(CAP_OSD_AFBCD_G12A),
+	},
+	[MESON_VD1_MIF] = {
+		.reg_offset = 0x17b0,
+	},
+	[MESON_VD1_SCALER] = {
+		.reg_offset = 0x17b0,
+	},
+	[MESON_POSTBLEND] = {
+		.caps = BIT(CAP_VPP_BLEND) | BIT(CAP_VPP_BLEND_G12A),
+	},
+};
+
+static const enum meson_vpu_block_id osd_plane_blocks[] = {
+	MESON_OSD1_MIF,
+	MESON_OSD_AFBC,
+	MESON_OSD1_SCALER,
+	MESON_OSDBLEND,
+};
+
+static const enum meson_vpu_block_id video_plane_blocks[] = {
+	MESON_VD1_MIF,
+	MESON_VD_AFBC,
+	MESON_VD1_SCALER,
+};
+
+static const struct meson_vpu_plane_desc meson_plane_descs[] = {
+	{
+		.plane_index = 0,
+		.blocks = osd_plane_blocks,
+		.num_blocks = ARRAY_SIZE(osd_plane_blocks),
+	},
+	{
+		.plane_index = 1,
+		.blocks = video_plane_blocks,
+		.num_blocks = ARRAY_SIZE(video_plane_blocks),
+	},
+};
+
+static const enum meson_vpu_block_id meson_common_blocks[] = {
+	MESON_POSTBLEND,
+};
+
+static const struct meson_vpu_pipeline_desc gxbb_pipe_desc = {
+	.name = "gxbb_pipeline",
+	.blocks = gx_block_ids,
+	.num_blocks = ARRAY_SIZE(gx_block_ids),
+	.planes = meson_plane_descs,
+	.num_planes = ARRAY_SIZE(meson_plane_descs),
+	.common_blocks = meson_common_blocks,
+	.num_common_blocks = ARRAY_SIZE(meson_common_blocks),
+};
+
+static const struct meson_vpu_pipeline_desc g12_pipe_desc = {
+	.name = "g12_pipeline",
+	.blocks = g12_block_ids,
+	.num_blocks = ARRAY_SIZE(g12_block_ids),
+	.planes = meson_plane_descs,
+	.num_planes = ARRAY_SIZE(meson_plane_descs),
+	.common_blocks = meson_common_blocks,
+	.num_common_blocks = ARRAY_SIZE(meson_common_blocks),
+};
+
+const struct meson_vpu_data gxbb_vpu_data = {
+	.pipelines = &gxbb_pipe_desc,
+	.num_pipelines = 1,
+	.variants = gxbb_variant,
+};
+
+const struct meson_vpu_data gxm_vpu_data = {
+	.pipelines = &gxbb_pipe_desc,
+	.num_pipelines = 1,
+	.variants = gxm_variant,
+};
+
+const struct meson_vpu_data g12_vpu_data = {
+	.pipelines = &g12_pipe_desc,
+	.num_pipelines = 1,
+	.variants = g12_variant,
+};

-- 
2.53.0



