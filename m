Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612E4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 13:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rFERg6hn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKhQxq8i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=; b=rFERg6hn4q07TUUGNdEuozlExT
	0nyMTaBR5vkgtfXhitUJ+2hJc5MaQx/SpvmPzNlQcsml4LBFe80Zr2hMc7vae9I8tmmWGtUgD7TW6
	V+MiWdxuoIvu0Pytd5h4C36qRM/1nO8ZQQbdQr30FrPUWlghQUrCumVZtIDyAo+gYRqhgAsnvsDwK
	0pwxe+3wc0Z3o/fdihgvLUkbKS2xyyTKv6bsg7SMxzgkdERPWKv/iGIKVxYKY0Q2/3TxlPcPBs2h8
	hLwJp49ES1UZDfG9LAf3ZL/XTcvbpO4js3nMQc/ul1L7AoIl4ohi7YJ20rAmDyeEq2enLzHyq/PGX
	gGUyiHDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAOd-00000002HK1-1KPY;
	Mon, 28 Dec 2026 13:04:15 +0000
Received: from mail-lr2-x05.google.com ([2a00:1450:4864:38::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAOZ-00000002HJK-2pUP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 13:04:12 +0000
Received: by mail-lr2-x05.google.com with SMTP id 38308e7fff4ca-3c424a73a45so21558051fa.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 05:04:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463050; cv=none;
        d=google.com; s=arc-20260327;
        b=BlJ1qBuvzVrcI1NQ83cABvxSVqpGZ8YRBLEfTCthaBuqoLVMNjEXSxDpgFfwfuQ44p
         q8sG+Zp4XW3nQIjdgccLix9cgqu9vmJJiJBktf65ZhIe0HyQnS2R6+0R2KsbYrCPzdof
         zU5NzQhIlMVJdp3Tf3ayPeuY2GaIHKbbL1wJe/UKrj3D6BStElegxuAXXT//LDlQ0Qmi
         YJVsRr9R0HWTyx/Shh8adgNe6cTSkchp2OQ6nQDeK3+CwMMRq4IAoNxPi59NrdUmy++L
         r0Ezo78pgdMST9IgJS5EjUv2T4rDF84tUFcXIElrFCyks/tefEPQNZY90dAYYvsI7iNA
         iVTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
        fh=Q2yNk/Oe5xweiWQF+1NvLVLDsKuqTvRe9atjtYCntTU=;
        b=cgfW9kahpu0IwC7WuuIRSzIBaQN9fiUHbI9BNe9CqqwKFY9C1RpigFespHOaRVcOo1
         E+oWcNtLs+KNGxnY7L+pJcoYfgvzjsXTRMXTDZaDGh7WA5zfqkcrm+sOXjllIFsRikp6
         INj6f/4RcYXkkP+GNbae7qFuvRX3bhTB9SQwDkSREjRFx1B2wu3S0J2mDFIzdN6i5h6+
         6LnN83pnRE4gTdOCcryeNyV72/wq1tvu7sKPZQOMgEJEoKb3CVn1TBWa2VUf9iHqO2xr
         PbL1Ua9HTyCgDBNJOfJvX6Tnbpx0uDObcVv4GCsooQ7vc23AHAaltO2M++E7L57gskKG
         yr7w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798463050; x=1799067850; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
        b=cKhQxq8i/zf0zbzkvxBY/WIdLCGULSDV+EPNyxKzGdC2NgdVIZ1IqZgE7Mjrx/skmY
         aAo+/Ph0ju9SCBqgaM/1Hu/+CafPojHPadLJehgOvFmTAtX4xEzaUqU2TEXEux8fAvRa
         6W/oRFtsAW9yZAhi+9z27nl6I6sFwCtzrWhgOoQ7vMbXHwx4TgAnnI9HfOnsUBRJC6fn
         /jwFUs7LTKI6qlJ3+J0YK1GnUbxZ+ioKCAo8Dky/TwGbh/SaN0j6mdOyYy0LolEIwd2x
         TqXr6xrbpJFGmgCoi4MKyoPsrxnjmBkzzXzOZTZhbliutW9ckf0DcfbyjRIiUDcrSrgU
         6nJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463050; x=1799067850;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
        b=rfpG6o36sjwMe/gwOZgUKv76Zn7NxhIBuJENXGwRT0vJw1UG4rOTP8FacKxK5IUSEa
         W12+OJoOBSuSkGUutu7KslbBFI11+oSwOVDt9w7cYlQE/neaTqB0HJXRjWSmohzj6rEd
         dMoa6k6O9UB9i0RjxRbcX6WysSCSXZZ0Z7YrhdLzqWjb7lhwQqvpwVPr99A7OfNCWuMm
         ac1axJ9Yn7tgaZY+ZDKeFRfF5wIPi9f7eHzyneiXLKaIOgxnC7plEcVNt6VDxXrbfZgQ
         ih4ORTf5Q5qYEUfSww6tfDSSJHbRs8tONwUzG/aSgMQafnXboW8GAXEXHpw6WgAvif6q
         smBw==
X-Forwarded-Encrypted: i=1; AL+hErFa70nIBOdFpQd3FyEzZkmFB/LmNuRBPsgl6me+uPE2oMf+MSjytPPy4FtFI3ZwL9BpEeu2DHVBg0pA9tW+8GO+@lists.infradead.org
X-Gm-Message-State: AB4q+uHbEISZB1knpXmy2hyZa9SmqHE69W8QaxYp1jfGU0JaybovhdYu
	94rVzW5MIYM0sFHhXV1fclh6qBh+4n4B16E8ZACrFOV6MqKfQw4uj1lYJabpDOuCNsP5joL/SgD
	3jIS/vSk9KAocPeScRPpUN/RGylPEaHUBZJ1sMk/4R6sTvxk=
X-Gm-Gg: AZFdTZc5WLLbKdUkeh+LkxTbgA9Xu0BI/9ULBpMUBQtOKymjnn/Y060OamIQaFCusDc
	UVfCDB4J1DYhmSKhmehJr8o7glx+lT4YqtDxHUD9GKp9MVS+zoM3mVMjqV5b14qsiAA6w/haHEy
	9yZyBHVTRjbj7GL0RWaGAjN/gYN6lhxd+OsTgRL+DVaknAeLG/qS9kNA6CLPEwPrpywLCVqzmy/
	noEnpEiJc76giKeVDl/zWroCPeh8ad2H9jRei8gcY/Zc8kYnG+h5/5NyvYFdjj+BfPoiXj5fVgc
	SJUNID55gFdxD3gdJ9yuuG/fTSsUwvSPKGQSF2XUo+R708PXcUnCVaTXbk1pOtYHmLq5r5aGdMy
	xIIiiE+kXj9lfhovBvcASyfDh7EG5sXRKaxwFB+M8/TySoNI5/XhosrS09ZdpscAHPTNq/kaiZm
	Tm5cpkMb0sfGkjizEyJilJhzpnfb/8WVbO4Sc=
X-Received: by 2002:a05:6512:10d1:b0:5c1:7da5:7171 with SMTP id
 2adb3069b0e04-5c5a40135b5mr5113080e87.56.1798463049373; Mon, 28 Dec 2026
 05:04:09 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:04:07 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:04:07 -0800
X-Gm-Features: Aa3M54pcHb4-V6rttI9ApcBQbZUFJ8ORbWlL06S4FCbjvDab3nIyPIablqXFe34
Message-ID: <CAKoTxXOsAVPh6jnQ47y80PZJzS4-PxOos+NWfPuzf-OFsfSHPw@mail.gmail.com>
Subject: [PATCH] drm/mxsfb: use clipped framebuffer address
To: Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, imx@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_050411_732249_82844678 
X-CRM114-Status: UNSURE (   8.05  )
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

Use drm_fb_dma_get_gem_clipped_addr() for the primary and overlay planes,
so scanout starts at the clipped source rectangle when the requested
plane extends beyond the CRTC.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/mxsfb/mxsfb_kms.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
index bbc2a2df9f16..166d873419ec 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
@@ -401,7 +401,7 @@ static void mxsfb_crtc_atomic_enable(struct drm_crtc *crtc,
 	mxsfb_crtc_mode_set_nofb(mxsfb, bridge_state, bus_format);

 	/* Write cur_buf as well to avoid an initial corrupt frame */
-	dma_addr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	dma_addr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (dma_addr) {
 		writel(dma_addr, mxsfb->base + mxsfb->devdata->cur_buf);
 		writel(dma_addr, mxsfb->base + mxsfb->devdata->next_buf);
@@ -556,7 +556,7 @@ static void
mxsfb_plane_primary_atomic_update(struct drm_plane *plane,
 									    plane);
 	dma_addr_t dma_addr;

-	dma_addr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	dma_addr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (dma_addr)
 		writel(dma_addr, mxsfb->base + mxsfb->devdata->next_buf);
 }
@@ -572,7 +572,7 @@ static void
mxsfb_plane_overlay_atomic_update(struct drm_plane *plane,
 	dma_addr_t dma_addr;
 	u32 ctrl;

-	dma_addr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	dma_addr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (!dma_addr) {
 		writel(0, mxsfb->base + LCDC_AS_CTRL);
 		return;
-- 
2.98.0

