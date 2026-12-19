Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006F6606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 01:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rwCl0Lys;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFnBwIvl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kJkfursq7Qor2ujlhe7hJ/qAvZYFXWPHqfpQUJT88Gc=; b=rwCl0LyshWKr+y67XzrrjADRMx
	/r30INwfy4AXR/P0YzE19Wqx9B7C9gw1rcp6bz03trrQPRNO086BGLYgCU2awOWd1JMYvL3DFeS2p
	mTDrdTV6lYb+65vCtQvEr2Tr2hl+oyyKQk0Eik9E5rrMrU7KiWgmsTQWyJv8RvDYGxJwRtO4McHhk
	/L0ZkpKw+v/7EqroveLHsYHATmChzDYIFWIb1wmUsqYd/RLR+VvDcsdUfnQ+/NE7rtd+4SIcgqBey
	EUjDhs5MvC5Zs3ZvMxTwJdUl3sQjlfi0nW4OTXhREDhLeoxZe8SugYgOXyRtilnKcMdEqxsSvebEt
	y6ZZQuyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejet-00000003uHk-2KmI;
	Sat, 19 Dec 2026 01:54:51 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejeq-00000003uH6-3d8M
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 01:54:50 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so43780a91.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 17:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797645286; x=1798250086; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kJkfursq7Qor2ujlhe7hJ/qAvZYFXWPHqfpQUJT88Gc=;
        b=PFnBwIvlEHXS4t8FVNkon+E8g1GGJVGUuNTnU9GDBlvwM4uZ7KPlkBg5J3GdZ8YbWO
         XaSZRInQ4A7v3eo+Kv3etCXupVmCedImN7X+o1psFXR9ECS5OLfgCV7S8U8GbGTG5dRe
         2KsF3nCLmoD7obkPsmKx0D3KYQnGjEW6Klx58ZNrdf4zoh+fwTr0cB8sRe3J53j4ifiq
         TTJ51hCfvn92YUipgyhJnoHe2Sk89+xMuv/mFQfrBGd/hQxylXdta5r4qOlPFUqXAxE3
         RzeAMHkNb3o35lKFwj5uIgERt68/NTFsV9+x4Wn7RSYSFIzUbK6upXOz+GuRQxv0fuwC
         kerA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797645286; x=1798250086;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kJkfursq7Qor2ujlhe7hJ/qAvZYFXWPHqfpQUJT88Gc=;
        b=ECAvkEGNqaG2Gfd2hkdM3xrVCNlFEs9OxVGaq9z70Qd2myIoaFtvRQcyuEVGaX4Kjt
         g8QX7mtxtnIrnIwEwJeRHW6SHG7T2kVHGifCQ2e8d/XHtli2Eqhgt+hzmGd0z15XNbMA
         tSJXIsWayCivAQMo6k5DYCl5if1h9LaNU0TNwczmrr0v6YgSFXv80fIA9LR2bXJ1cWAS
         1U5qh3sN/xE8TjCcYIK7rZ66Kk/XPOJMp8w8MGPsTQU7WMHitl9uIVPv9gcOfcw9GKbO
         okBvExJuvcj6LKBc6kO5YrPfJOuxR/5GSDkVzpGkAFXVgxlgNs8wLzoLFOlFy9Mbf5Ee
         Htmw==
X-Forwarded-Encrypted: i=1; AL+hErEbSawvBCQrEvbb+xiNmoYBntLwcoKMw4g7n1zdjBZR28qno6JTOH3nW1EN2Vkh/tmZ+Ht4Yg1RUvgffs3S9asP@lists.infradead.org
X-Gm-Message-State: AB4q+uH+icte6Fv/g1MFxd+p8YH6LuUcDGezTHN9XA2kZDoETb+iPe8c
	AeSvR10IZQst4O4YvMzjfEULhTvE5F+V1q7i1MFo4kAHjEzvDKzYlSGS
X-Gm-Gg: AZFdTZdt6nwRnF8MEhQCdo56B6HmxccdpFVLV0/U6JQfgY6ohThnzxjrd/POvI0iIMu
	lR0SVmIK++6t+YSnFaFdulH74Pu704dzmx2QC6ssvhVkgZVe7P851GiBFrXgK6s+315CXqXwjsE
	Y8Xvl1Mv0S4Bj2J+t7ZYEzQm4tmAH1Cf5PaZ5DuoJvdWK/+6slQaowfmMzwmlTwE3Wh1W/SDvoV
	6pn+tl4uniQFrW8R2V6w580f8mE37Pe7gGIsNildhx3yGaCyw4fBKxGyuJfuP/87B0EIs4udAB6
	eSqX9eT05yv1x8FDCYfErgSqssMvDXP1AUjV5QoHCbS6L8OdTGij3EgNzANCdohfcgkZzfm9CG8
	92q1NKfIxKUBPS0PnrCdR1/H0aHm1yMPQa6jPolErU+dDFihudbJeFCK/61bd5AodzPv1bE+xpP
	vHfjMnI/qX4zg/gEefiuddSzBN6w72NFIc2jBDK29xOHwBGc6O3rYKGuNiXWXyfjR7FLity9m6P
	bGkgOdezE5ATwyMs0LrWsCz5qGBA8Ry456y+QG2PZVSPCNUOIbTSZA/1xI+jgPCP4sNd7xRoX0E
	P9shnXD8qMEmvkkst11eRZ5Qwqj7gQ0PUslBN/wASE9Gl8DpAm6dXjSPwziEFNQBnuXY
X-Received: by 2002:a17:90b:5343:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b9b691616fmr166026a91.29.1797645286379;
        Fri, 18 Dec 2026 17:54:46 -0800 (PST)
Received: from MacBookAir.realtek ([175.142.72.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5f6cfsm1599325a91.17.2026.12.18.17.54.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 17:54:45 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	dri-devel@lists.freedesktop.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>
Subject: [PATCH] drm/mediatek: gamma: Disable LUT when gamma_lut is NULL
Date: Sat, 19 Dec 2026 09:53:24 +0800
Message-ID: <20261219015324.18783-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_175448_948513_5146CE71 
X-CRM114-Status: GOOD (  14.92  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When userspace clears the CRTC GAMMA_LUT property (setting state->gamma_lut
to NULL, e.g. when resetting software dimming or night light back to 100%),
mtk_gamma_set() currently returns early without updating DISP_GAMMA_CFG.
As a result, GAMMA_LUT_EN remains set and the previously programmed LUT
stays active in hardware indefinitely.

Clear GAMMA_LUT_EN when state->gamma_lut is NULL, and re-enable
GAMMA_RELAY_MODE unless dithering is active in the same block (MT8173,
where BIT(2) is GAMMA_DITHERING and setting GAMMA_RELAY_MODE would bypass
dithering as well). On SoCs without integrated dithering, also clear
GAMMA_LUT_TYPE so DISP_GAMMA_CFG returns cleanly to relay mode.

Fixes: 2f3f4dda747c ("drm/mediatek: Add gamma correction.")
Signed-off-by: Dracen W <dracen1111@gmail.com>
---
Tested on MediaTek MT6768 (compatible = "mediatek,mt8183-disp-gamma",
!has_dither path): dimming via GAMMA_LUT and resetting back to 100%
(GAMMA_LUT = 0) now immediately restores full brightness, including
across DPMS off/on cycles, with no dmesg errors.

Note: I do not have MT8173 hardware locally, so the has_dither guard
preserving GAMMA_DITHERING is based on mtk_gamma_config() /
mtk_dither_set_common() inspection. mtk_aal_gamma_set() in
mtk_disp_aal.c appears to have a similar early return when
state->gamma_lut is NULL, left untouched here as I cannot test it on
MT8173 hardware.

 drivers/gpu/drm/mediatek/mtk_disp_gamma.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_disp_gamma.c b/drivers/gpu/drm/mediatek/mtk_disp_gamma.c
index 787f68e..51937b7 100644
--- a/drivers/gpu/drm/mediatek/mtk_disp_gamma.c
+++ b/drivers/gpu/drm/mediatek/mtk_disp_gamma.c
@@ -124,9 +124,18 @@ void mtk_gamma_set(struct device *dev, struct drm_crtc_state *state)
 	struct drm_color_lut *lut;
 	unsigned int i;
 
-	/* If there's no gamma lut there's nothing to do here. */
-	if (!state->gamma_lut)
+	if (!state->gamma_lut) {
+		cfg_val = readl(gamma->regs + DISP_GAMMA_CFG);
+		cfg_val &= ~GAMMA_LUT_EN;
+		if (!gamma->data->has_dither) {
+			cfg_val &= ~GAMMA_LUT_TYPE;
+			cfg_val |= GAMMA_RELAY_MODE;
+		} else if (!(cfg_val & GAMMA_DITHERING)) {
+			cfg_val |= GAMMA_RELAY_MODE;
+		}
+		writel(cfg_val, gamma->regs + DISP_GAMMA_CFG);
 		return;
+	}
 
 	num_lut_banks = gamma->data->lut_size / gamma->data->lut_bank_size;
 	lut = (struct drm_color_lut *)state->gamma_lut->data;
-- 
2.54.0 (Apple Git-157)


