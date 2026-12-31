Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49541606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 03:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hLcZT76t;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSf+pS42
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=; b=hLcZT76tGkvFbf
	i94NMLx8EblVwVV1Yy7TOMP2ouEjIsmjEnX7dTyxguj0HqGK7tb+4cOiT7N/sWUZKLj5/TiiABOfl
	v8i42OoSHn3LIGpOvtHdlJGOvFjPvFVUdFu7tJ39bQAimp7LXzCA4gvuypQ47+KLlLnF2lcueCdKf
	zQZgx/Qz2j+bZMcu7mRaRvn3YMhh0hQM+/j7IzlZ2geHVGBWW5mBaX3snYv2k/tbVZALEdkOYBOmV
	zhg3/v3a0hIM3A2HU+zcyMLTlIfoQyrXE/9GxwL81Cnc5W/sLZ4+1zVoC3P3x3+v/Yv0FRSkfwHKm
	oasuYtNdBfIPWfD7a6CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6gY-00000006ogt-3Q0E;
	Thu, 31 Dec 2026 03:18:39 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6gU-00000006oeC-09ns
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 03:18:35 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so4059110a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 19:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687113; x=1799291913; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=CSf+pS42IfHCJM3LSGU6FYAFy8yP3t/ArPeJgJRgsGGdWzi10soWq6efUcdoXkQfg7
         rrDzKTjMVtyDNK618/AbA4fARlzbCBmfCKtN7jctJOU9vy/+PnBLcx+LjRSuGIa+XElX
         PrbMUxxOlIIOS+vHv2ixVWcM/Uxibrp0FEJyHhBEXAboEK3m6S+x3dktfcvU7WQ+K/Mu
         9YNB3kCJBvZVIezamk4mH4BFsDLoMqtEmBHc9/gdqi5hgGBYOG6xC0AKi+ZN6kXYajW2
         cS3fMTj8HSTcP6ZI1C6AcH7lHQbdzOpMUpjmjkfqJUUJMOhrR+HBmaLKwcE4K3BNcsfn
         d0CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687113; x=1799291913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=VIaImnmbbnYpjSh+aPIqD9aBSspuUvXudm6AFyVv1HTAVaTZ7BV2kW4ZJnzUUwVRZI
         oTSGWEqfvRLhl5YM1XVxeYdF7B42bwK9eJZkzGr/AjV/jNM5AJPx4dYNkttkUnEX6eI6
         eeILFI/f0aoDXnULyzs/SNA85Vpfn/FDA8nCkMuK/eZyrHulSkw6s7P9D/8PMzCGKE7a
         8Pcama8Br+wsu9HwiLXw0tPUHILi8RIAOoJHWOh1VvCsh0u/6O9f4DvoGC5G4mTBEyhi
         GfPdLUcWgYXbU0E7lScLD36wxdVUilzBMNbZuatJNpOO/V3W4eaHnIx/EfSAzdJbxs8Z
         Lx2g==
X-Forwarded-Encrypted: i=1; AL+hErH5OEVz2kGN0O1NI0ipUA0auLUrYYbXLm74DTfloXMLJkgRhVqXpb1X6jNbtXBPRQPe9UTiebpSBXu+KL/plJ6p@lists.infradead.org
X-Gm-Message-State: AB4q+uF/m7bgMHA/Zbui05KCP8Fcf+dhD/Ul0uTegR8ZadKeR6h7Iac5
	dulvjpEIkAay0uwluxV0h6hLzl90zpVMqci08V0bpYkFyA57+GKRkX3I
X-Gm-Gg: AZFdTZfVAYL+ByycplpkGn9FqgmHSPC6G++XbPkFT2B8G2XxgNX3+1eMIAQc+eok+qx
	SMDfBo4wVuyTrYgAFHREVjPtih8Hq/5gZRHzim7LdIcsiSA4AJjqJ3TDlow09LeKXMLpJJH/Jss
	efDiI2zeowgu5NNCPiaU9/2dzZf6nCWuPAc/CBVeysXnN+FRRNxxVx6mr96iNPIrdfdRMOSpzAs
	8FOWHj6he47XZQBq8C3DJNV3MRAsD0q/su9UZOtx6z89fZOJ0pnu9bccelM+x0aQDrbPOUsBP68
	zNDvNlpb0xUptH+nHL+bkMp8jjcPB5/TcmLVqhIkAjOU8RuYml77wMnNCQpcj4yk2r8s5qFS+Yp
	kuMM/YEsFn43lTVVOdnnNf0rxbFSE1wROepV3ZYQQ+exE1bLriWAPaK4Pa4lovOswkEhYeLCwd2
	OixbXaFNZjbvtGJ7yrVZlzMpUG+luib67gQv46Ob5c9cxdrPkJfsZE61gmRmnuIWeSCGdgct3Jt
	bsG0NPN2pZONiyoUSJAlpvqj5I9hTb9e6MKU+zbHlmZJMMynmwrvRPSVVblbbSWWbp35sW8oFlg
	Rx12mfWqTfYRCxF0xR5pTERWr43rP9vnc2KISgcfBiJOJvw1jd48Xf3d7Bq4uGDcdJAy0bKznEL
	eCFMvc64HUmlktaaeFkmDZ3UnA993gW2FMVEzRKwyMERL1I6CQGcCcaWHl+KgeFIU0zs7CoNMoY
	suQK+u0HSsBiE=
X-Received: by 2002:a17:90b:4c10:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3bbbb8e2bf4mr21460621a91.66.1798687113014;
        Wed, 30 Dec 2026 19:18:33 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm5108586a91.16.2026.12.30.19.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:18:32 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 2/2] arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5
Date: Thu, 31 Dec 2026 10:17:05 +0700
Message-ID: <20261231031705.261930-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231031705.261930-1-phucduc.bui@gmail.com>
References: <20261231031705.261930-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_191834_070673_04741501 
X-CRM114-Status: GOOD (  13.47  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

The ES8388 MCLK on the Sige5 board is connected directly to the
SAI1_MCLK_M0 output, rather than to an external crystal or oscillator.
Its frequency can therefore be adjusted by the SAI1 controller
depending on the audio sample rate.

Currently, the device tree specifies system-clock-frequency as
12.288 MHz, which causes simple-card-utils to treat the clock as
fixed. Combined with mclk-fs = <256>, this adds a PCM constraint
that only allows a sample rate of 48 kHz.

Remove the system-clock-frequency property to avoid treating MCLK
as fixed and allow the clock frequency to be configured according
to the requested sample rate.

Fixes: f4a9c9fbf02c ("arm64: dts: rockchip: Add analog audio on RK3576 Sige5")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
index c5b2f22402f5..4308e6e712b6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
@@ -82,7 +82,6 @@ simple-audio-card,cpu {
 
 		simple-audio-card,codec {
 			sound-dai = <&es8388>;
-			system-clock-frequency = <12288000>;
 		};
 	};
 
-- 
2.43.0


