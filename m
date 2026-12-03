Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AEC606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WkeTHgln;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nlibgSnC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xPS4qO3+v9tUjbj5vcJEHQsRnWz7A+DrgDXmCyEwO48=; b=WkeTHglngzSUnd
	VHaoDIXTfABD7B3RtDrRaSivJc3sGYvCoYGz7maykd6/ikJ9+3T5V9/Qpm/WzIlvVqMlAWTdsSvln
	Z/kmNnkJMhnGL2J3R+Y4ztSC2EDc279ZUGOHQzgodAuiwebvv1fBgHaK1cj0rpvuhycTurPHt7myK
	PqOc/H6ZlAu8y/scfZ2s9n5CBiLuVcwbDHgxAhGhQsOXutCqZsC7gNaufi620fzCyKRggx/hGPcJy
	V6P/ITYUxEbn0CQHTU237tEBOTF3HrGudNE4gpe2sj+DrAgSubW/Kjl/yuhuxyfWs9t01cDZkyA4b
	kVbvnZSZendP8rvRgzsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCwy-0000000FsUi-1kPb;
	Thu, 03 Dec 2026 19:58:40 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCwt-0000000FsQC-0Uiq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:58:38 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso11654365e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327913; x=1796932713; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xPS4qO3+v9tUjbj5vcJEHQsRnWz7A+DrgDXmCyEwO48=;
        b=nlibgSnCsYa/HzkVqvcTBlAS2MQrrOPn25WWxD54Ahk69+QxCmM042rY7brEiXizKd
         lyGGr/6SIikkGh/EZayIKpNtoBwyJYG/Da4Oe5Pz/ivcm8owGKGIkfqgMRjtaHKz+XV/
         TgtLdTZivJ8I/FwS72K2r/L0Jwt+MrVXTGRfPqflzVD6DrmFqJZr4UZm8kSrVKYPmKI4
         UqQ6p4M6tvbEqSzb8DxIFO6BIeSHpDYrk4ICdP3jQbwqMrb68+VzWHIzakNb1POulbLo
         d+vSNpiimf3gaYbFuLRsOvdPZzzhT2xVz01jvpJ0myXm3k5y3BChALkfjPd3jPEGeljA
         G0dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327913; x=1796932713;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xPS4qO3+v9tUjbj5vcJEHQsRnWz7A+DrgDXmCyEwO48=;
        b=LJSJVkgk9OmUS13vpJ6ZnHslmIxUkLFFAIZDfPq3msi7str4mfESimQWQI4SwnM3zI
         H+Gp5lwrErVT71nz7a+VVH1a3AoHhlPdrJfuszGMcIqtS4cvnXyQdUYqjL/LDxRCU4EP
         h7kEI5ertuzlZXoOzMsTxB9ydvKyCU3J45tOLjdBu1FukR64gMoFaJ0+cQo87NxacKCu
         ALXu2h2f6SiwKcyWfCaBdxU3B6/eS4QoXxoToqL7zxgAgESrI6+eeMZI2cPu0ZShkOh9
         9/JkSDPvoqPOUUcGxAkiGJ+T67RsimOVpW0GlXxNhOzmt+GQVRd142apxux5mNx+A3+v
         o9sw==
X-Forwarded-Encrypted: i=1; AL+hErFwKpRfz7ycKpHGZT4vVltgI+erIxMAkl596Ki5zvT60IRjvOmFL3B1SjAPSSv+SW66llRpX/Kk4brYrFrM4ulZ@lists.infradead.org
X-Gm-Message-State: APuU4Z8KrHeSubMSusrbHaGCP9svYwuR9pyVb5amuHsn3zIM/DIraX15
	FvRgDqlY63/uYtyc+DWDeAYUEX8lPBwlZPlcLtGxLctLKAvphNQznrTVMVGqMj2fqbM=
X-Gm-Gg: AZFdTZd/cvUObRZ1cqA674JAqppj+2rQp5KoCnyjDv42s3ykF8rq8PR3B/V5LvPLMwG
	h/3RLFxLPyb/gULZCQcUO5w794ixW0gSR+8M5ByoVLCCQmoNkcMma8Uap7C/KBuErIlBbG19nbj
	ZCdlEMbuZLi7FO7B48Sl6kFOSrhGr71mRCFnm6n2D49fzSVTzYFrNu+M0wb8fwxqLaUthFY8dwA
	M2DQ2awf7h6o1sw8YAosuyFKaI2toBl1g4kwGyPyP/1RboyYiERDltrTrnAwQ8FipI5/2eunNZ5
	cUvuOKLOpOCHlOcsRvNI6e72M13m/vzAnoZpCp9visdbFcyEX3U/mMnAwA8nI7JL1pJln2wmctv
	p1PdVdHFYJPgLBqPeaNXA8B3ws+gJ2zE5Mmsh1NGYgBTehQJ2AepiDSEKhPdA9RB/45JDaSGImh
	HW5e56RxrnJ0ibR5Ov0Ibeb+CCNdd+iyN8mMI/0cWJ6q1g5WpBby73AR150ZIS49Q1x+7zj8JZ/
	gDYdukGr40e0nwfgQTkyzBoeV8SyphApzhf/rDtw1iHrPZpYBNtPRaqA6kn2Cpbaw/vlcta6LiU
	IIMLdSmTwWwzvRH7OG8HF/feDfiKyk+0J7QI6pwch/LAT3yxrFE=
X-Received: by 2002:a05:600c:c173:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbe19647admr58572285e9.2.1796327913279;
        Thu, 03 Dec 2026 11:58:33 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:33 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:49 +0100
Subject: [PATCH v3 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v3-1-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=1022;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=ICZ5UED1JpM6bi5SdRZzbfLO4Wkk3f/Vgy4CP8vtQ/g=;
 b=zhSYCanqTB2hvtUm7rf2fkCB7u0GjxejA6Bz3k6xXS2Qu3XMS5iiWOzwKu/VOiBwzP4frE+cI
 40NlqrFibyFD/o4boA4gLZ8HkYdtU9vjOtkjYa65mSeIu56tG28+j6S
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_115835_195494_AF8F9D1A 
X-CRM114-Status: GOOD (  11.55  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested offset
within the object.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index c17afe6712f9..7174093227fd 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -363,7 +363,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;

-- 
2.34.1


