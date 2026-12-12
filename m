Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8705D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 18:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=teVwplVJ;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=FAOGSduy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PYH4+wsrUO5RdNe7xPtR1dqiQ5Wv5wLGbjY9cjZak6E=; b=teVwplVJOHLRcW
	oPCJS684qJ4ZVTKyVFLY3yVaaPu4vNVOeEBidj8vNhSj0Icv4PIftFJ8pEijVtaksYPlYIiE88Koz
	6vr+ned9mIrjUTLJjiG7Mr2cu+D8nqlTU7AcX/aObstOkOvu/dnK75WAZHwZ0PVC6Jnu7Cx/ovVtD
	C1lqi+nM3Z9yHhVzwUE3VkQQxUywIfMAxPmQHoeFGNJO4AadCk1HzGGCwLGCTv769qxjvXjdJ36MI
	kEHEfjr+UEzPlmzF7KTdPKh8HeObt02aNdjEQOnWuZyBdYMUethrk/ATm1ZLMupDE+EC17/VG0R76
	syPrMbCHaZvKTUu05JMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRng-00000003Q4X-0BSI;
	Sat, 12 Dec 2026 18:26:28 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRnV-00000003Pkf-06JO;
	Sat, 12 Dec 2026 18:26:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099970;
	bh=qbfA/2EKwmD4mWNU09kecGwvW592l4WF0Gg696tHtSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=FAOGSduy5gPEc+M4MwNbssSAVbvhdLh3kChXS1eupCRXS8RUD2f8x6V5RO/dIcgBi
	 CvjuxEjXo/HidVKQgjbwydq/IUjvzEYh5zF/CRDDt9DrznuloKmCz/WrZp6opgUW16
	 x079TGUCZbObO+5r0cm2jUHmolCGxMq4F6HANlboP4A6+pPv/7qBleJ2LB3OjJzfO8
	 XMvW+EEQ+hLfw+bDfb6Ar6HRY7cPlij8+wWUV/9f0uMHKTKu2bor5RcuPkXht1CV0o
	 nzwpqVm/5iFFB7bItsN+EnVd5QFh4crXRsw32Zmcb6eKjnowI+BomDm6DeopZ5n4Ri
	 YT51487hxyFVw==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C55FC17E3C91;
	Sat, 12 Dec 2026 19:26:09 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 2659D480047; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:25:54 +0100
Subject: [PATCH v13 07/23] drm/bridge: synopsys: dw-dp: Fix support for
 short I2C reads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-7-0570a9844237@collabora.com>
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
 Sashiko <sashiko-bot@kernel.org>, Igor Paunovic <royalnet026@gmail.com>, 
 Ricardo Pardini <ricardo@pardini.net>, Andy Yan <andyshrk@163.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1677;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=qbfA/2EKwmD4mWNU09kecGwvW592l4WF0Gg696tHtSE=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcCQWx07az3Jaek87QvjpWU8levnGoML1
 p3wJ+EJCd536okCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qaWvsP/1rQLF1s7ZKlki7HpIa7FoiCaIdUwbaw9aw3dXGvYSuArOJ6pqlJ48irrkC1m2jkRsO
 pg09yffeHyK3A/JmrKuTY1qHHl+B0LCR/ubmzfzZ8UQemSppZlMaVwDbPnCP1MgmumSEGjS8k+1
 4zdaLzLtr0bnb4D6jTHg3CWBmpVdET10rLgAf1lZcPeB6IQ5lNc5JGx/FIsP7bcMccdLNpIrRLm
 UsTLT+yS/dhyNb3xJjfefPJ2JhX548+XNHCazuHBfnSbsfk0USIO+XC0Ael/g+qpPF3avMyxY1C
 2K7CcZz/i3FL/v6ZVxd12rh5GgDivTd8wowO2LPsbPa2naCIGSh56W+6ElXAasngteyqNKvYbk1
 wE0sNaSsknQixnvd1R5vBIX5OcbKucRMcXm3uH824lYHm2uKud2e/O5mxdoBtOimik9prel/b9T
 tasuzT0IdZkjyuCvgzl4jc4uGbt2n8EAmpeL4tZtp2tplkzV1kiKdT8MQCHCIAiAx3mefhTZd9V
 grSFGS7wTGoLtkzpfvA/MVcpjE1mve4nHhuVCmxlquNdiQ+B+6HE2wbrPIw1N0oY59/2k8FBuoD
 4djXv8jbzlknMSREJx+jCzzzXZ7PRu0foe6NibkLFgeHpT7aRxdc5tPtN28E7CLUbjk71v6RpzM
 W9yGM/7ViNz77E6wZuLc9HA==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_102617_449282_5767F82E 
X-CRM114-Status: GOOD (  14.08  )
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

The transfer functions returns the amount of bytes read for
DP_AUX_I2C_READ. By returning -EBUSY for short reads, the caller has
less information available what is going wrong and possibly simply
resends the read request. On sinks not supporting long reads, this will
simply run into the same issue again.

Instead it makes more sense to return the data from the short read with
the length information, which allows drm_dp_i2c_do_msg() to read data in
smaller chunks and succeed in the end.

Due to lack of a sink, which only supports short reads, this change is
effectively untested.

Fixes: 86eecc3a9c2e ("drm/bridge: synopsys: Add DW DPTX Controller support library")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Andy Yan <andy.yan@rock-chips.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 5a1138d7fc52..00eb9ad4f468 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -1510,7 +1510,7 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_aux *aux,
 		if (msg->request & DP_AUX_I2C_READ) {
 			size_t count = FIELD_GET(AUX_BYTES_READ, value) - 1;
 
-			if (count != msg->size)
+			if (!count || count > msg->size)
 				return -EBUSY;
 
 			ret = dw_dp_aux_read_data(dp, msg->buffer, count);

-- 
2.53.0


