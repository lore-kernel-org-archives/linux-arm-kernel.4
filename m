Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496AF606A687
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 12:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cKI4PZK5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/msirdb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:MIME-Version:From:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=; b=cKI4PZK5SlaslbTf/P3NBAryKW
	Uwsl/YF9c8ghMDWCheRLHYg6t3iMFZhzfseAoEClRZ5DK/49Xo2Z8BT9ZSNsiQTR7rtPk2SqFwZG3
	VLpyLZOObr9meqkakfHDXXfhD9fJ2TXHING9N4WSIlL1QxZNMvze+qbEDiad8hzEsNeGKhX0X5zuM
	6kRlswBs56K94MFJYCvDa91PtRdz8WFZVSAo5dwk5jNG3q4Ck9SKPlJZ2GqCVjQ6CWdGxYA4KEIG9
	8mhJ+cTj9g+egj6FTfy6c/wPm1spJTk2CLtu1iCwwuR1HOO9k0O4I00qcPZr4o//0Ase1pnyg9GCO
	6MKywpzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAIT-00000002GJG-0mRE;
	Mon, 28 Dec 2026 12:57:53 +0000
Received: from mail-lr2-x0a.google.com ([2a00:1450:4864:38::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAIQ-00000002GII-27FJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 12:57:51 +0000
Received: by mail-lr2-x0a.google.com with SMTP id 38308e7fff4ca-3c4c70879c0so26249191fa.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 04:57:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798462668; cv=none;
        d=google.com; s=arc-20260327;
        b=NbiYrZXZ4MS7NThJQokCaVESyO7iLoMkrMfgkgBOLrPa5thT/VzhvDY48YbaIXR3Dn
         RjvdKt/ZGvbgE+uwC+MFkPl4SOIHi6WshcsxIHJ0FpuiBcXkO1z3eDU54R2vjFgfL3PS
         sGUmo+jPj6LD07pi0RNQKfnemoF+UKoIHzdQCc8tQruAPd1VtzHlJct9SXuQmLHADFv9
         AulgfneI9HKMseiy2zZoWA4/kpIv6qAEcV+jRPDItQqtOKq5eJvMRyD1xm6xR+5s+TDo
         M43eJyc3X7eDPM9fr6tQn8t/DXpoHIzpcDNj3L2kKEvv1uHAm/YUIpg0r6NNrvd/rAsa
         V50g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
        fh=8vNO1dkkRYv2WCqrndXkrgBOYNK44ZQ6URpdFRIB6Ck=;
        b=TeGyqaiAOpP5tBf3lvhV6dfyiDxxH2Hb/NnKjV7HuMRz774oRaKeLMpVahiLDIVoDX
         bNr4kq1Rib/9/Cxr/tKe1KyiDYT/Fg6AbSQZFOUkFI4SPzmEQe0vB93wt6sjwMH1C0L3
         oNCgNC8IJcqWPHVfIzhTIAKGmQBqydcZUR5gN/cxhrsT4W+noz1CKmegjG3QorNHz0UI
         ELym+f0UXmYr09hx/C1gjrJpy7jOQ040C3bxt34SS4R7P7emm5+Af2GeDmlaj0qe4D1m
         jnLifXa555ecfJ9NpGdSz1FiQ/t34tyMMWDcasIu7rU6Mq3gEJ+gKGBzpdBs93EfHyZD
         Fzdg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462668; x=1799067468; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
        b=K/msirdbJVHClc5SEbO8nu3aRumWbTfoIXa/qXjMIo74EWaVkMJ0BfwYt9SDu1A7zR
         Mfloi72X5C7JWnMk3gr0/oL7FSw3rbQhcbIepQpGEKsghxqKlskNz95iXGjH5tMqY/C1
         mNYcXtoNJ14Efj0Wv6qyohWVtrXyHX8xBWScW+JeaqfXhH76wsp/Jz8uFV7pJ1dmAKtu
         EJ0+3PgYYR2wPzd5ND1aAFmpdlm9p7/3nM23t0Cl4y3DRWwwbbCtfU/vs69S/TPUG0r8
         zVDnFBYVh3WSen0SdirlIcAxfj9ZoyEBWBA6QnwoxA7wmRIk4XYVdOwUYKyUZFtIF+6l
         ZB2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462668; x=1799067468;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
        b=hbD71gRwReJCqIExd0rrOvEKgHTuxHz+NAeNcA0qC8VQ9NBhWrqNTW/1bP88s1hn1P
         88vbzP0m+f4Mll7tqTRioqnVaiEqHieLBxb6JRg14r6pWUl89GGbDEC0WBEauW1gtdnE
         /11sDWrB4jWLtuEoz7KcfooR0YxVDgU87AyLMY5zzwbwLv+F2RnCXMf6Jc9Kc+CuuA0R
         4dUpxK5UbpzHGiiykHIgJtAMSaW6lHNxjIjS47+/UZ9kWbd3vWk4g83kZEaTVD+ADkPa
         nYYjbSO8Ly731tqqBASpVnUNbZCBYhycvFNOa+s3ATJ0HJadPHM/LoUIMxtDlRvjEiDD
         9gyA==
X-Gm-Message-State: AB4q+uGC9DlSAtNqLeRPs5xZR4OKsNvmvO4FP/MLCCUdS6AjtIBTGqZL
	SWoPERVlaW7B+q/YGkm1yfuzeQjsAtn26VXkrO+MCOESKD9o0PE+VMDA8Aq44+rfNp9nGqcIYUW
	+JZms9tXErJDy5EQTofJXk1XZcM8HBXK3GzY4k0o3SA==
X-Gm-Gg: AZFdTZeStmlnXOvfAZeGCy51nrXDH0cjOcFFhC4BCo/EeU+83VJHsV9bQZ4/a+frcfs
	CnaYW9P8ps/LYklfESw1KJZbp7s57a4Xg2ND03lXqmWXbFS6nZTaRQqTnQGeE2cxj4P20ES+Mn4
	i/GgyAfbL6QCAwqvXr9lyOtCWeozw1C7i++WrpgIc3YycNpiSgQuEd4EK+XwD8tw2BD5bxl5Cpf
	OkfqJPp0ViOu+NsQ3q8MXU9ahPyUXXvVotodV6rmEAsmOl8JTHw+hG0bpzfh7IpSQFYKaQIytLu
	W+yEGXeyRYoNobAZe7ODNqUMPTJbcHUso7LX3x34ZcINgEmYlM4tPhsCoKGHxCv0zF68aCKNxIl
	HNSY72HJ4XdIZ8A/zzzwi4ZNv0nvR+1FMtNto4RvMapq2uUt7aoGGXjLLAhaxM7ZD4DISJypvxo
	9IEXutKH1PWhQkbqOi
X-Received: by 2002:a05:6512:6209:b0:5c5:c9d4:2a1d with SMTP id
 2adb3069b0e04-5c5c9d42ce3mr2754626e87.57.1798462668386; Mon, 28 Dec 2026
 04:57:48 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 06:57:46 -0600
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:57:46 -0600
X-Gm-Features: Aa3M54rcgvr0143Wg0MuuWTfEgxoAGiiv4HMnU--0bJqt0y8GcNCOfEQI9x0TZc
Message-ID: <CAKoTxXNFX8d9M4-Oy7P3prm4q=Oyq5Rd=JQfnQ-ajNM=K3oAuQ@mail.gmail.com>
Subject: [PATCH] drm/imx/lcdc: use clipped framebuffer address
To: linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_045750_559810_8E56303B 
X-CRM114-Status: UNSURE (   8.71  )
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

The plane check calls drm_atomic_helper_check_plane_state(), which clips
the source rectangle when the requested plane extends outside the CRTC.
The update path still uses the unclipped framebuffer address, so scanout
starts from the wrong pixels in that case.

Switch to drm_fb_dma_get_gem_clipped_addr().

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/imx/lcdc/imx-lcdc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
b/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
index 30469f98acd1..1edb77bed8c9 100644
--- a/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
+++ b/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
@@ -151,7 +151,7 @@ static void imx_lcdc_update_hw_registers(struct
drm_crtc *crtc,
 	u32 framesize;
 	dma_addr_t addr;

-	addr = drm_fb_dma_get_gem_addr(fb, new_state, 0);
+	addr = drm_fb_dma_get_gem_clipped_addr(fb, new_state, 0);
 	/* The LSSAR register specifies the LCD screen start address (SSA). */
 	writel(addr, lcdc->base + IMX21LCDC_LSSAR);

-- 
2.98.0

