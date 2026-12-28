Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A168606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 13:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wp6XJyfo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9rQhLEO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:MIME-Version:From:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=; b=wp6XJyfoeLtxvf0ZgocoBT8FFV
	FvaeHDoRfLMKbtTHW29bEIYVTw1JBNLuPxJ7RP0GVASLiOYplzrPx9rqrEoKDLMK1GdI6xqhwLLak
	U8Hv+tS6ZikYsiHP/livqF1J11wAiGwwQIkHMc8aYHwwpl6kK9E+ru7lCHZNCns4tiOVe8Jng+qtG
	7fsZsHjfMO5toeoM/LckPrz1ode4REJbfqb7uJywpj4CARItv8gBPySEMI84ykGkLNt0G2PLJx2oM
	TLVk9Z1GFK2RKPuUGNKuWnCsnqKZEfJBIOpDRApWOp4+JfvSAfNz+EGUpkS5yz11S4C8QPUZLzqkO
	XdffP0rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiALW-00000002Gpi-3WfB;
	Mon, 28 Dec 2026 13:01:02 +0000
Received: from mail-lr2-x05.google.com ([2a00:1450:4864:38::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiALT-00000002GoA-3rsG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 13:01:01 +0000
Received: by mail-lr2-x05.google.com with SMTP id 38308e7fff4ca-3c424a73a45so21546201fa.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 05:00:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798462858; cv=none;
        d=google.com; s=arc-20260327;
        b=N49mcM5BpQVIfRW3eCBVqxM32rSImKbhB4q+g2K5TT5xzpWgMPrgChqTrOrmxxrvFD
         6Cf6KVVLk26QN+aCWYx+Ad2KygjozmwHqb/P/HigALZHg1NGS02LlOAs+VoydEz5abRr
         VaOuSvabUM+IwXaQKWbU66ASU29vU5uLtSB5fG74NjVKXH9DrPOMf4bJAePGJJ5Ab8lK
         I+6789ZT3IiDIwV1d8cuVgKsZsdB42Zv13yRVmZRGzP0TxlBpd40kbEpv9vsSECmz+c6
         vCYp1b00+TzvKWNWN+mjC/XuTZHZBIgWHFh7392k7NJankv/EsXbM/LFvCKj6wIo2zU0
         aYqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
        fh=8vNO1dkkRYv2WCqrndXkrgBOYNK44ZQ6URpdFRIB6Ck=;
        b=GP++39l50XCyhprE6Sf69nOU2unPn7k5gldjF5En9Cj6d3KtAMR1EMyetOHVPfhVDk
         zfKXEwNYbrdJPgSbb5Cq2s6vvWa0vqWAMmg026tEoN2931THcGUn/fd0yvF3TPAAiqly
         F6ti+YwD8VkjCVAr5kTlsVsE0hmTYG0uRC7r2wf0VB8eqiRYoxGl/RzGQv9cfo6ovVa7
         f2dvGBIbeha1rXgpyn+vKDlAk8RPFbTBrIc0MuQyH0Qz0au5gR7yo7jFcTGxvAY+eOlZ
         dXjxcvbjL0I4NQ+5Rq8xm9kbcAhjrwJajqgTQ0/p4UMXjhHsqvIEug2HnDTT1bvTkglT
         aLNA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462858; x=1799067658; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
        b=R9rQhLEORuRy9gkxwN5uydfnkfxmGNe6Ghvxug0do6Wb89qWDOzb8NgsPV6fiiG/1L
         mfBV5CaKl3Hnw6vlhCOAbritNHHmc8YYfLwmdm6ntO3UzgImv1xCRZxHTLHjoLyaQ75O
         Haajw6Z+Btm5MDTEe0Cj1xVPRLVbSr5tlAcNQr4tfZ2lprqLiJnSJPmQ4LN0bZBu1g1o
         8BTsE2E+Q/NylztGvdfx7LAzStATYvUIqdiYx8UD61UQYktW/Zk8/SOXK13/9EDmaOsb
         TtE9EGgV/+1NgKzsfDe+ZGk1g6E/ruiJqBqcZMXhfjcNitzGoH2zXTGMj86mfihXQWX8
         Wq2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462858; x=1799067658;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
        b=1a8+MSIN7GuIF7hL5z4+oYOnyCVVTbjUy8i2WybFC8tpriVnJRTeLNGg0Px/qXFQWm
         sv1ni5Ln82ytYTMqfrOudJqG1r9Ek44BNsGk8rxO2XRrjFjYKnrDwQr0hjMEo21JkEjR
         SZa3vyBetK3dQleA2YCT8228u5wwOkovLqUrcC2h+W1CGfBkh3zS3gxnrFXH5zLumC5W
         oyGJTQAHNqyjA8Nkw4pTdvZaahdpFSMQnDJP/bz8ffgcU+jj+nZhrk9e/4V2dH6wEIfv
         W85pXXsmEsbJNY6UGZJkhKDe2qmNy8HtKbAkWm5eXHvazzJBrW+H+2wArYG7Qc/FFlNS
         kEbw==
X-Gm-Message-State: AB4q+uHLUNwBzqHSV+FzjwTOv2i1tZtsOCCRcR+Mb6u8yo0zYnqjs66Z
	E88wa6IoHLjdDizEuavEPWvbVNUONir1+NZh28t3LprcE63V0VcHLpW+jnN0zNq/l0S3hCiKoPK
	ZhIvzQK1CieuK1WGNU2qKVUhcr0fGm6knGNwWFic2VuLW2Rk=
X-Gm-Gg: AZFdTZdmf6oAtGDyZf5mDNUr6w34Pe48GMIp7+dV3YsjJx3Ql2yaqS6kIibIrY86SXE
	4CXwMpH9GD/7IFskV0YntlAaYOCBVGo8ROX5W+VXfTukq611JOyxWY1ouR6Ylh55N7Dm5R8L2xS
	46xUC+3FbxDKSqyhPyV/cNMmn4txHY3/89NmhCbCgGija/Ro8PYqefBpmwxe1pjqQ2PCdedeDUG
	JGMsMsK5EYgUcy/dMg3hpdXcDqyvxFD3udMEuqFIx28E30c4xv//0+4TUA4rYLgXMI5YjH3GZ5X
	snPRS9517spXvhn/rRG2vodmkibbMPUji8LCLa6SmTBcHtQG+xpNqn/zzs7FVnPYh3FMVeplrw9
	oVM2Y5jMqAnVhO4zLAymS96mCjQ3WR9J3VvHcF8ZhikKuEQi+kTTio8jUsw3vXCi8cqstk/5DTS
	HuHVy5yVtjlzLpIw==
X-Received: by 2002:a05:6512:3d94:b0:5c5:69cd:6920 with SMTP id
 2adb3069b0e04-5c5a3ae595fmr5350383e87.5.1798462857551; Mon, 28 Dec 2026
 05:00:57 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:00:57 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:00:57 -0800
X-Gm-Features: Aa3M54oir9RjqLKnz7rxed9aS8b4Ki5pI_Ehnbbu3twJZCBzYEM4S1DMvFQVg5Y
Message-ID: <CAKoTxXNgAoU1mJZNPm25-NG+72GU38T=BW8PNB+3ivtzxUGcmA@mail.gmail.com>
Subject: [PATCH] drm/lcdif: use clipped framebuffer address
To: linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_050059_981540_93F83005 
X-CRM114-Status: UNSURE (   7.71  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use drm_fb_dma_get_gem_clipped_addr() for the initial and subsequent
framebuffer addresses so the address matches the source rectangle clipped
by drm_atomic_helper_check_plane_state().

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/mxsfb/lcdif_kms.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c
b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index c67f58a408d0..b43049f1697a 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -555,7 +555,7 @@ static void lcdif_crtc_atomic_enable(struct drm_crtc *crtc,
 	lcdif_crtc_mode_set_nofb(new_cstate, new_pstate);

 	/* Write cur_buf as well to avoid an initial corrupt frame */
-	paddr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	paddr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (paddr) {
 		writel(lower_32_bits(paddr),
 		       lcdif->base + LCDC_V8_CTRLDESCL_LOW0_4);
@@ -697,7 +697,7 @@ static void
lcdif_plane_primary_atomic_update(struct drm_plane *plane,
 									    plane);
 	dma_addr_t paddr;

-	paddr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	paddr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (paddr) {
 		writel(lower_32_bits(paddr),
 		       lcdif->base + LCDC_V8_CTRLDESCL_LOW0_4);
-- 
2.98.0

