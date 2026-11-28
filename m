Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF3C606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 22:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qvdd1yfI;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=x2Btq7TR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ug+tJxWkjyuUAqwwmLufD24it4cuLjHvorDRF/JWaQs=; b=Qvdd1yfICgeohT
	ELhdgKq+qSSlUPh/27QZpqqUlov4OLv60isumCDtUAmT79fI61as7qHoX4pSNsLkozUkXB//3/B4P
	b2t4XEZxsG9FA0pm/GOIeM5iRxaogylnD+5H5OQjBgxK/pJ5uMkoASi6/ah65lIKZ0LzbkHGRaSYr
	q7RjlZ9xIKefq2wNWbN2UNHT1+s55mazzuuvMW9pmroPNQ42+DzUQOpwQ6h3Jei6X7EofK/drvUxG
	pLT1/qdORgrGeaisU1k/I8RMggGmL4DHshtqH4/XkNCzbkw1lb0JQY79gwS1C6AhnAIkJS8vB2JRp
	GDlDdc47WKi77ifYJ8zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQW0-00000001EaY-3OPe;
	Sat, 28 Nov 2026 22:03:28 +0000
Received: from qs-2001j-snip6-11.eps.apple.com ([2a01:b747:3006:201::67] helo=outbound.qs.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQVK-00000001E3a-2UFG
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 22:02:49 +0000
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id 775B51800284;
	Sat, 28 Nov 2026 22:02:38 +0000 (UTC)
X-ICL-RepId: 01a2242e-853f-7f66-b1db-acf6ac34af9f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903365; x=1827439365; bh=Ug+tJxWkjyuUAqwwmLufD24it4cuLjHvorDRF/JWaQs=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=x2Btq7TRDusX90zEta2TxzcwkLH19VJTvCWNlKjXRRc5rgoekHCi7C9oSdLhCYAPHs3Ys8mZ64mM5+5TfnIjbiTnsPRjw8nAbmSfQb8q20yMlIe92xjfiZ90poB4PIhvreSvSU0pC0+k5TlMH2v3C93ZkS43YSsT/2xtDesXIUaFleUMSOoe+aMWPbu8DxGUbAMjTTXqQcj1ir08+eJb5NyA6SBI/l40IuTJUnM2nn95vcj4ylKGWIKrBpS+ykWiRYaBw2G+2+CKpJNJp+3szSYagycxEIM3xKyzUTxrPbeelJeScpJyGGrD05jcLce0v2ybV8w8o2zuSbE8ePXXLQ==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 9296E180023B;
	Sat, 28 Nov 2026 22:02:35 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:23 +0100
Subject: [PATCH v4 04/17] media: v4l2-ctrls: validate AV1
 context_update_tile_id
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-avd-v4-4-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
In-Reply-To: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sofus Forstreuter <sofus.c@icloud.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Xiaoyong Lu <xiaoyong.lu@mediatek.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX4QjGJU+2vo3B
 tx1dBNJ2kw+/SwjFrO06bxlJ/TeyVtrgEwEOOtqqsbBhc0KrZwIHExo6dY6Rb7qu2weyRPvDF6m
 WjazRgzQN0jaTppkdBdwJ9j05+nG7RE=
X-Authority-Info-Out: v=2.4 cv=LsgHWXdc c=1 sm=1 tr=0 ts=6b0b4f82
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=DklAH-oqaN1iciwkUFA5:22 a=v3ZZPjhaAAAA:8
 a=QX4gbG5DAAAA:8 a=mpaa-ttXAAAA:8 a=SaRE7VOQGdaFCo57C1IA:9 a=QEXdDO2ut3YA:10
 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-GUID: l6XiJZU8o7ng_1WnM7FmlzYYDuNVLhX-
X-Proofpoint-ORIG-GUID: l6XiJZU8o7ng_1WnM7FmlzYYDuNVLhX-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX+PAJ2C7Vstox
 Ol3UOjaXpXgkOH2Prenn5+zOG8m2Sht5G63xpAfHf+Zg2VMH3+U1V/sJMD705XEppTnkWzrkbU8
 58JQpLZUeNxP7gRsPwtTz86YHPlhHFJDpFBxW7FETvdAqz+UWwJKjZT9NsbTpThkdfx0AIK5l1O
 JOoNeSaV5W1kB/5Yk43yYqmhuExDyMVcFc0DGWfUk7sz3IcAJHN4ZTLi+Omf/BRG+InMxLCDfRL
 +opwDOplxjV6r/7s6hUmqsbfztz8lVU4BA7GiBGkz9E7Beebx6p7/PSAZx7r2vvvSFj5XBP9Dsj
 PndoQQOOvxlCBbHlv3/ASCw3urcqndKjlmMZr93AQTZDa/GQIDnWZdBqVoHCus=
X-JNJ: AAAAAAABkt17UElLK8w+KuyEONUclE7/qCnT2yzOgPWao8uIww3r3+DNPkbabtg9XU4Cmj
 j6sudPsmQdKW0iTvTohj/f5YOusWr8vyCYL1hjbVfQhpni2xI9+v+UmHU7MBkGnhGW7kXt
 tfiteaD7ZMfx1dkf5Pyu7Ku2wG2xG0BW1VHanV7gxkZI01pRdNxr8wkn0WD32KsheeiU8z
 AuwbQXD3hwVdMSzyguFTucunkjzKfTowRwWf6gRsuLSqr0BTWiKIo1AY035g9kHgp63kUU
 DkVkVdbcH+0rjBRmBbU6bnI7QSit8lTJJhQtVI8tSqr4ndbGTgKZuVlyuMzCSGvJQbepf4
 YnvIsqdUZe/nCw7TV00xY/xu5rwXPpgL9vVOraElu8r1UQltmHBEVjIiLOrd0OIyHfu9mP
 hJpa4701IhtB8bn21hfv7FgyaNs0+E78wqi0q1qCVjCs4gM3yZzn19O23StnmeMfVzHqdi
 FJDnmOTnVpjx2nVfVFuVZ2KJBpnZFWFvrUQYDX9PAKGQdc9EhQPM6o/GXcOM5Uehrvom3D
 qwoXoXA0aTmCiLZjlCzpTzz7zrQiInDxqIFAeFTjnHHsvNlp+X2VHFTAvwwuoBir5Bo9ko
 ExpKNidgjgduHsPcp0dzeT2wjgruAQucYvjKTRFrowV/aJinUAcslum+tIGDcNypK0hKed
 QifQrS34kfueYXhcnAlje9SmI4qxxEm5AURxPubfrAo5o6VyTcgF5m3ptXVDTXecvwlvaU
 LxHlPl56onCxkhKAdTURbrmdd7pbyiaxRWyRejyiM61XwuGGigmwqjhrKV0pXXZxgPoO5Y
 hj/wWsvV0DgUvkQPStqKqZzCR5NUn3Da8AN8dds8st+ihLIDIqY79qF0hKjjyL7bQ8T2H8
 jmogYb9CiCPIxSV1ZMWwAAiV8bGKmbWA/u1UAu29UI2Ynb/ea+kaf6RuzcqmUWKZdjep6O
 FkAp3xRiStspAFK14w==
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_140246_704303_784DD2B1 
X-CRM114-Status: GOOD (  12.35  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Increase V4L2_AV1_MAX_TILE_COUNT to MAX_TILE_COLS * MAX_TILE_ROWS

Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
Cc: Daniel Almeida <daniel.almeida@collabora.com>
Cc: Xiaoyong Lu <xiaoyong.lu@mediatek.com>
---
 drivers/media/v4l2-core/v4l2-ctrls-core.c | 9 +++++++++
 include/uapi/linux/v4l2-controls.h        | 2 +-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/media/v4l2-core/v4l2-ctrls-core.c b/drivers/media/v4l2-core/v4l2-ctrls-core.c
index 12a799824c44..6ded78ef7b0f 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-core.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-core.c
@@ -114,6 +114,7 @@ static void std_init_compound(const struct v4l2_ctrl *ctrl, u32 idx,
 	struct v4l2_ctrl_vp9_frame *p_vp9_frame;
 	struct v4l2_ctrl_fwht_params *p_fwht_params;
 	struct v4l2_ctrl_h264_scaling_matrix *p_h264_scaling_matrix;
+	struct v4l2_ctrl_av1_frame *p_av1_frame;
 	struct v4l2_ctrl_av1_sequence *p_av1_sequence;
 	struct v4l2_ctrl_hevc_sps *p_hevc_sps;
 	void *p = ptr.p + idx * ctrl->elem_size;
@@ -162,6 +163,11 @@ static void std_init_compound(const struct v4l2_ctrl *ctrl, u32 idx,
 		p_vp9_frame->flags |= V4L2_VP9_FRAME_FLAG_X_SUBSAMPLING |
 			V4L2_VP9_FRAME_FLAG_Y_SUBSAMPLING;
 		break;
+	case V4L2_CTRL_TYPE_AV1_FRAME:
+		p_av1_frame = p;
+		p_av1_frame->tile_info.tile_cols = 1;
+		p_av1_frame->tile_info.tile_rows = 1;
+		break;
 	case V4L2_CTRL_TYPE_AV1_SEQUENCE:
 		p_av1_sequence = p;
 		/*
@@ -814,6 +820,9 @@ static int validate_av1_tile_info(struct v4l2_av1_tile_info *t)
 	if ((u32)t->tile_cols * t->tile_rows > V4L2_AV1_MAX_TILE_COUNT)
 		return -EINVAL;
 
+	if (t->context_update_tile_id >= t->tile_cols * t->tile_rows)
+		return -EINVAL;
+
 	return 0;
 }
 
diff --git a/include/uapi/linux/v4l2-controls.h b/include/uapi/linux/v4l2-controls.h
index d17e41d51d2e..abdfa102a77b 100644
--- a/include/uapi/linux/v4l2-controls.h
+++ b/include/uapi/linux/v4l2-controls.h
@@ -2939,7 +2939,7 @@ struct v4l2_ctrl_vp9_compressed_hdr {
 #define V4L2_AV1_MAX_NUM_PLANES		3
 #define V4L2_AV1_MAX_TILE_COLS		64
 #define V4L2_AV1_MAX_TILE_ROWS		64
-#define V4L2_AV1_MAX_TILE_COUNT		512
+#define V4L2_AV1_MAX_TILE_COUNT		4096
 
 #define V4L2_AV1_SEQUENCE_FLAG_STILL_PICTURE		  0x00000001
 #define V4L2_AV1_SEQUENCE_FLAG_USE_128X128_SUPERBLOCK	  0x00000002

-- 
2.56.0


