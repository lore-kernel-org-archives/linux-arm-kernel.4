Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F151606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YzS71M6F;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMcNr7Rn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2uMI/2VngWXidm/4Yu4kIGWhFUz9TN5v/gz8LjK5KKY=; b=YzS71M6FLOxzzeQE3HObOkl8Oc
	3qtQTpQ6m64rGjm6X6pstTbUTphqn8mc4UT1sErDX8YHetoKhxfAiV9e2WSs6AaqMB5pAS9qmO1n8
	jspusZGL5xGCsgg0VOh3Ki0apLOlC1M5Qr1uryXXBhD5A4U1EBGnUZyupFlPNj6bf3UfX5MpRrBH6
	3FcXQ36AWucekk5fAPVOdKJ2qtve7yXp5L86RZuMzO2vGSJmsmd3hJnZ0xPI6eaGbdgwtGAwXPaFS
	hxOzPFiSaISowGMOQr/C9kbtuyYz7VmMUeUMs1f6w7nDSQhE2cVycf8WvhUMSxmDAdLlz2KtOUqUC
	LA6Kd4bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPFL-0000000DoKJ-2Gwp;
	Wed, 23 Dec 2026 16:31:23 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPFA-0000000DoDQ-1bMj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 16:31:13 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-866a9a463b2so19713a34.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 08:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043471; x=1798648271; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2uMI/2VngWXidm/4Yu4kIGWhFUz9TN5v/gz8LjK5KKY=;
        b=DMcNr7Rn0sQ+2bzdcPOmZsJCcy7/PiQ7XU91csfqyk4Ipwuh4xHnwc7I8f+Jg8DaJ2
         lz2jmrELsFrdlOyyCHHNoTrW3KSkdpTLrvnm1V0DW+r9KOrB9tUTmJ8dQiAoc37bZbRv
         rQUwaG8SMslGewWbcQ6+W3Vw1ugBgYauVVSqBitcgx+UFXMt26rsN+qErh339DrzKtRA
         HkML2BG3m4tI31IBneLjV35K3NmV4SLs3xgmdZ0JzpI2a+vp9muVvwBV61UEEcicn2qq
         QI3qryp+UZJIVg191iMaaDZ/MoxerMuHmJO9jDb24gPbRJSoXUdPz/NWVMky94sUxHHz
         LKog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043471; x=1798648271;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2uMI/2VngWXidm/4Yu4kIGWhFUz9TN5v/gz8LjK5KKY=;
        b=GPcP47mH1Cd37U5dqyLEPG+bVb2DEDkfuXYZagDiPYQ8q3yOUGoXzC6MOha1eG8eJw
         UvLRZN/1LjSHsCrhMfmqgJZQIqqxr/esB76zgkiQIihGGaXUd473ap0VCSgF2ozQAxTz
         VxbwfKUMATBhdWI3JKnkoKNMqZ3An4wJkqDncutKiEg0/XPlQa0mrDFyFYWBtXXyHjLS
         OXgm8jFRXaAIQHcDau+ah2d0XbGAguebtGmcrftZShNt1eh14WIh9kijvp620RsRyiq5
         Wlx1ADVg3GKRDHnJih1NySFHHO/AruoOMtY1E0wgOHy2VKahMMtR/Be9UlML2ac3uKsg
         DXeQ==
X-Forwarded-Encrypted: i=1; AL+hErEn3Iyg6JkPWb5e9sdNm3aKHcwPzRG1G6CNx+UZhFbbQDkW+tlFhxC04+V0GhAkyT6oVANCRHvbGYDKC5rB1N1X@lists.infradead.org
X-Gm-Message-State: AB4q+uER7SO4DUS+sP8e7eDtNHWoBBDwsS9MYOjxywZp9KMQhnlzjtNN
	okf6oYJANHIBlEVrEEYNC1nLKjVMy63R3FoM+mvDxnIJFTK4dVsUXDXN
X-Gm-Gg: AZFdTZddLFIcjUuGPLPr5zyoEYSCsKgnlFgQNGzEjFtHJBbVPpijao3D/rf3R6HwmxD
	Uzpy2jIPjXVG+LSVe7/+D68kpteN7EsKqMn1ovu3vhtwj8v9ANj/MIuOgpGwgunZuoozslDCbhq
	XXUw4Tx0JihpGLTRrDKPQPCx2Gq9SoR90MdxCl1+4AJAJFWnHQYNnZCglxdnEmmbGBTZOt8Towa
	wVP4lx8Tw2S7uyCQfKf+WShX6iMWdXfhybl9ZHcspPmxjf2owq8D1o+TqZLJ4PEys6H7VfYIvoR
	ahP6bKrKk4tM+oJU+jQakQjFWUCVdKu/c4X/ttovUDlJsZoFKWHRZ6sqtOQf3osPU8bgdlrYOio
	f1NkIomPdABGO3bqFNJJK11aEb7DdMa34Fl8mdOXIblQEqe8Vrtc0MQpiGpPAoCu7+/zdYq+Y9V
	NU+rO76vdNiieapeqTRT5M6MeoJzA9871zttE5VP4rDSBzvjwbtW+tAr4rn5Vpg8VrQCcpU8/47
	ydzAK6OkN1x4oKm6oMiLIC5ybvut+UqJKEmh8z67jwj7hgdt7QgUvT7q0RMsGBmcmQDhbCZjZkX
	b9jQVQ4FZkCgMbmgQJUR7KSvXJvicZPkyvUGyOaP2gqZIXiK3Xv78YDU30z/G7wkjfhvnEXcpo9
	BCMuvq46PD3rsla5Wy06iF9sVfjQwQfeqc4LiMVfhwo5+QbMsewbS2Rdp4Uh9
X-Received: by 2002:a05:6830:2549:b0:866:26ce:eff1 with SMTP id 46e09a7af769-86683fee3f5mr4930049a34.8.1798043471037;
        Wed, 23 Dec 2026 08:31:11 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab7besm14525555a34.5.2026.12.23.08.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:31:10 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Joonyoung Shim <jy0922.shim@samsung.com>,
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/exynos: fimd: Check vblank support in IRQ handling
Date: Wed, 23 Dec 2026 16:31:07 +0000
Message-ID: <20261223163107.3461293-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_083112_427491_7847FEE0 
X-CRM114-Status: GOOD (  14.31  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fimd_bind() sets ctx->drm_dev before it creates ctx->crtc, and
exynos_drm_bind() calls drm_vblank_init() only after all components are
bound. fimd_irq_handler() checks only ctx->drm_dev before it calls
drm_crtc_handle_vblank(&ctx->crtc->base), so a frame interrupt that
arrives during bind, for example because the bootloader left the display
running, dereferences a NULL crtc.

Only call drm_crtc_handle_vblank() once vblank support is initialized,
which also implies the crtc exists. Commit b846350aa272 ("drm/exynos:
exynos7_drm_decon: add vblank check in IRQ handling") did the same for
DECON. Unlike there, the wake-up of wait_vsync_queue stays outside the
check, because fimd_clear_channels() waits for it during bind.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Reproduced in QEMU on x86_64 (COMPILE_TEST) with a test module that
keeps the registers in RAM and raises the interrupt while fimd_bind()
runs: without this patch the handler oopses with a NULL pointer
dereference in drm_crtc_handle_vblank(), with it the bind completes.

Fixes: eafd540aeaae ("drm/exynos: use KMS version of DRM vblanks functions")
Cc: stable@vger.kernel.org
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 1c78a3a0efab..5ba1998cff68 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -1097,7 +1097,8 @@ static irqreturn_t fimd_irq_handler(int irq, void *dev_id)
 	if (!ctx->drm_dev)
 		goto out;
 
-	if (!ctx->i80_if)
+	/* crtc and vblank are not set up yet while fimd_bind() runs */
+	if (!ctx->i80_if && drm_dev_has_vblank(ctx->drm_dev))
 		drm_crtc_handle_vblank(&ctx->crtc->base);
 
 	if (ctx->i80_if) {

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


