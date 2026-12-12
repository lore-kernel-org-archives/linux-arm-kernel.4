Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C26606A691
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 18:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZZuxDUl9;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lyD12KUB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RDTZ1i9hH9yoaW20efaAnRgYAjXBcRoGs4XSC7z/r3g=; b=ZZuxDUl9zhLcEV
	QO9p2rwwZzRQTWIn43UzAFjjhMWPOmMoas4UNsSp1C5M91bBkCvqAuy3NKU5yK96bxjQegGF4AKHO
	+Wppkb9OBB42U4/nUG9U/9loesJ4FAjJteIZ6ON7e9pb/6E3R+s8lIrkHJRtPyn+fi8p/XJLA2y3f
	ycLYL4F/p97R26ah0Y+zEVBmijCDSfYHvfyzrJe7+mpFVb9Mp45GKRyyFbrhgJr2sT0d40DztO+jO
	Kfcq+6Y77Xa6kP8dRtb1m3MsUrtL39fZ1vhMVfJ5Edn/8TKNWNvDUEEDNShfYcL4cm+ErDUlsAwrz
	LqVYmQOaxYNI/jC+eV8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRqj-00000003SSW-0tgW;
	Sat, 12 Dec 2026 18:29:37 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRqf-00000003SPP-3X5t;
	Sat, 12 Dec 2026 18:29:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797100171;
	bh=ryJUxzVvoMcqOCaG2H4pIXVsv1WyAY/6XFqWEC3ZZ+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=lyD12KUBvzfmpWMj+mA/zKQCAulHiOEnrhF2rWQHk/PFIODMQO5mHh2M1zKjn5rSd
	 hdqJ/a02fIX8nftv9KOXVcXBE/uh3L9zjf3nxBfEP0axRzidpbQcAsZ0QN95VUSnuc
	 D0EvWiI9DbnbnKur0hfAZ1hbLACxCrKig0rjJ5ORJ7WgOp4wkHu5Yg+b7EWmMEG+ZB
	 fw7FSPBSFlcvM5wNUD+lH3wDUJSiZSZe61XOCjMOwHmQJ6cJqY9ze8jlqhgcHp9xSY
	 7lGy6FT+MJQNAllj/UehZsPrsoFPhqYxqf2eVCB0/HTkVhDMQRUJE0J9XkLn+/xXnV
	 7+/lxVSYhuowQ==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 94DD317E3CB8;
	Sat, 12 Dec 2026 19:29:31 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 3BCB6480069; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:26:07 +0100
Subject: [PATCH v13 20/23] drm/bridge: synopsys: dw-dp: Use regmap_set_bits
 in dw_dp_send_sdp
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-20-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kernel@collabora.com, 
 linux-arm-kernel@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Igor Paunovic <royalnet026@gmail.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1402;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=ryJUxzVvoMcqOCaG2H4pIXVsv1WyAY/6XFqWEC3ZZ+E=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcCeQZ/C2GZNIL9noQCZhtCzCnA/yW1QW
 P27U2cJ91qVbokCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qag+IQAKm5qnNmQABNaw0QC9k+TfWfA/MJnUD2G0xDw/6zZG1p7G0E7qDW5wn7r6ZLq21FEJk
 DD3h1W3ggoiL+qrpzKnOiZA5BjnEvQEO61Vpq2uJM/W0ULnL0QeoX7Bm5KMXhvWU96N1oYQj+uh
 zXONqmfNsOtpBRZ/Q9r2H/LK1C4gW2nX/+bYFdynxrFgK/ar9QldJSe40eh7uf76M9WKq6ELkbd
 l9b6N+4dfdtkQvNX1xauWsTTvn1w+/aumY0dQ2v8hnH+TKAldmkz/ccrDMesrt0mkQ2eCuBPYcJ
 K5TutKvJNQHctSwCNIyrwXQ+K+N5oJg16gZHHe2BL61ci4mmKtlbsQr1BD1WP3gT8u61V0F4yFb
 bgX1FzrM0QKZbAWq8LvMJxOGaC0BUrUQBPFS9o4CxuKZ3UmRWclbi8/XCEk/vHEJJxuyZ2qPkW9
 ZJSH0UGWaWwRso0aaXPC+wGeeNLohu7VWSr3vwN5Iqdp7h23fJgtvjW5R+6pFAMaHVjTVWcC7no
 KCif9YXo/wes7tHPitvrin+1GEEHG6cCIjAo1TavFCGM7C4e5RBtu581oCjPpxVvLMx68Jsfm46
 bXJu9YUpzXRfDBgpEEQ3ii7a+rK1GHeSce2cSM6idTxm6rbFjOjXNpDrbmddb/Bq8G8tZVNe121
 SZm0tHUkQ6kqZDTliavYt2Q==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_102934_070036_4CB4F89C 
X-CRM114-Status: UNSURE (   9.85  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Simplify dw_dp_send_sdp() a little bit by making use of
regmap_set_bits.

No functional change intended.

Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 741da5d4ec6e..7c528461ac1d 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -1068,14 +1068,12 @@ static int dw_dp_send_sdp(struct dw_dp *dp, struct dw_dp_sdp *sdp)
 			     FIELD_PREP(SDP_REGS, get_unaligned_le32(payload)));
 
 	if (sdp->flags & DW_DP_SDP_VERTICAL_INTERVAL)
-		regmap_update_bits(dp->regmap, DW_DP_SDP_VERTICAL_CTRL,
-				   EN_VERTICAL_SDP << nr,
-				   EN_VERTICAL_SDP << nr);
+		regmap_set_bits(dp->regmap, DW_DP_SDP_VERTICAL_CTRL,
+				EN_VERTICAL_SDP << nr);
 
 	if (sdp->flags & DW_DP_SDP_HORIZONTAL_INTERVAL)
-		regmap_update_bits(dp->regmap, DW_DP_SDP_HORIZONTAL_CTRL,
-				   EN_HORIZONTAL_SDP << nr,
-				   EN_HORIZONTAL_SDP << nr);
+		regmap_set_bits(dp->regmap, DW_DP_SDP_HORIZONTAL_CTRL,
+				EN_HORIZONTAL_SDP << nr);
 
 	return nr;
 }

-- 
2.53.0


