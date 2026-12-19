Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631A2606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 20:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dSwQ0roS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knsKPWVp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L7Egy2HP4qPv4UtxGtVsi35Sbg5YCDoX54BFiIFUi4I=; b=dSwQ0roSea6i3A
	Dv0Gk/uSxOe4ACYELfXsO1aGArd+fc6yG9fFiUVlgki1hNM+qCcvlFwdRFrAUzSjxGTfqA/9VVUEI
	oTxfA/GHKnaiSd88qaSI2/1ciRkeJafqzcc7mzdyI4nY2sfr+JPUmkZXcv+pFIfKS03Ws1R9rVpAa
	69X2sfrXy/Ln+K7l4LTgdaoKpXVKwzb+mO/fYFv3lTkQviFnDmg0OTwM+RwEmbzNhbbjIiRrgn9ie
	+oim6DTWrJiP++BRRXlQTQdd6D7wNP2Qqc/SdzdMNrddwpFQb9Jn4civ8Z+pLjfuOWJ4280sWmf/z
	PkuHvjeEwwyQGSwxOGOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf16m-00000005JZE-0QAK;
	Sat, 19 Dec 2026 20:32:48 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf16c-00000005JW4-2TvR
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 20:32:39 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso25064095e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 12:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712357; x=1798317157; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7Egy2HP4qPv4UtxGtVsi35Sbg5YCDoX54BFiIFUi4I=;
        b=knsKPWVpAzhYQ2tYoZAAhJn+vpF0tkWjQJVRBJ05CzRkvVfLcjJ8rTGC9XJXdmZbF/
         zGVgZQHvGqH/1FwBubTOHedSPTsKKMtO1/tBum/iVp0AX8VyJw110i5rRFHNBdpUKO7H
         SFCEOmX5ieDJaWwlZhfDlxsuyzou98M/SxExwW6KlIw7xHD2ip3Q/PuUfPew0peo8zcf
         wCv0L5XTU4UTO42gv2JQzAkmXJ7eq1jCxsUSL/uNlAyULkYQUN5xhhvtZE7IIWCxXpTA
         +Jc+IiZjvfjxXeLB+jYZNMqgANSGJQ3TKivQh0KcIunw1df81zlDXA/lnqzwbGImiprh
         jzRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712357; x=1798317157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L7Egy2HP4qPv4UtxGtVsi35Sbg5YCDoX54BFiIFUi4I=;
        b=w97InQTHyvDF1teRRd7vAtT8YnMrCRJDsZSezKRvG+TtjPDBt0sY6ieZkMmM5kRmuN
         8HaWYdVeZ3dBbvVwwzLvy2ZBBUf/W2lMuKV/d1F/EBy7xFKfgHWDppmSvT1abtM2S9EV
         sXmQzy/jbZ8sdEj9kVXUnklrk5V550otbEWD52j30ho8EL+Md0c8EgaZ5pqA1jNK7xNz
         6CfPDoqsvTS3Rgbp+UpV+7ByXE6Lj6GMzxfZFJyoMrhToykzyaGX37EqTXZHICmIqLBb
         pm1EozGJKN8hs8xNfkI9ZPHsc01LeKV7+F9YD13I8fKhTChTxI4Pj2+4Xq4qg3FVBxSG
         zBvw==
X-Forwarded-Encrypted: i=1; AL+hErGkwsjwFyTX72wyhsPNCZmMpTV4Wnupl3v4K95luWjBJ7SAkDQA8H0rAlk3npjvO8OcImO9ElG4IbZLY34U8B+w@lists.infradead.org
X-Gm-Message-State: AB4q+uHiRXxKuzlF075K00dRJMV+MJiDZ85cSmyShbGCHgxQ0kZy9TWm
	l2Lu87Eq1BU/EpSw7dnrjrXmg6tK/tjaeksQIOGXszWJIw3FlSmvgNyb
X-Gm-Gg: AZFdTZcSHT39oABYQa6jj4s+g9HLQersgFmMRxTmOnYxWrXLMtfjk3ze0kfmxEm4lSz
	HMKu4/WXzmcS5aI67M4N/tDwzyS4joVX93qIJQws/WPHH4kqegZFDJ/isb87XVzi1adCP5dXtBk
	JWIIjuq3Q0ZflUmzowcMWEwHnp9U/rFSx6NDfM4zd1DVdK7O9AUjDUUNt8UZ9J0ibkmZFeSdoQ0
	e4epK9fBAIwWbqrPH9rrZugnlKmrKtmAMUyQs5fO8oqWcOx1LzUxAAEbVDALmkNCFcBtkjQGgx0
	4dSRKCFkoj1uv5+31SKJXs44NhaDU/lzX/1oOaKcsfJNh78g8fNWYZaWWweoiJlE6xScNY6Rvpq
	MEnHvHbnNg98xNrclql7U4LswixcDw4m2w9EBFJHxc853FjoPEGIE99kVABO+NEhd+OQ6HS6LOp
	dmWoF2E9yPq50OSICO7gSnF+tf7sTqjnLnEt+Ly7FUgM3FHMeUv7oF9OGcQ66NX8mBMpJh2n5vg
	VPVhHKvT6PdqTmkDQ7JCBv6NpCuGjmNEyTf4b9vE27v6f2iphPv263Mx/ICd7CDuH74ub+2/NKR
	HM6u9tEnwkcpb1brHHSUwsK/K4KrBqXVIiK3g6FVgwmTsgXX3KJDH6Qi8nYqeF+fVnFDKFKB5ZG
	B2NbEMwHl/i7RUAy3UbPaZ/NjI2JGEgzygToB8y/UenY=
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr35274105e9.27.1797712356634;
        Sat, 19 Dec 2026 12:32:36 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:35 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/6] clk: sunxi-ng: a100: Allow audio codec clocks to set parent rate
Date: Sat, 19 Dec 2026 21:32:05 +0100
Message-ID: <20261219203215.343285-3-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_123238_684835_80171C8B 
X-CRM114-Status: GOOD (  11.03  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The audio codec needs 24.576 MHz on its DAC and ADC module clocks for the
48 kHz family of sample rates and 22.5792 MHz for the 44.1 kHz family.

Set CLK_SET_RATE_PARENT on both clocks, as already done for the I2S module
clocks of this SoC.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 drivers/clk/sunxi-ng/ccu-sun50i-a100.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-a100.c b/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
index 1f81c7ac41af4..1883b2508d65b 100644
--- a/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
+++ b/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
@@ -616,14 +616,14 @@ static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_dac_clk, "audio-codec-dac",
 				 0, 4,		/* M */
 				 24, 2,		/* mux */
 				 BIT(31),	/* gate */
-				 0);
+				 CLK_SET_RATE_PARENT);
 
 static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_adc_clk, "audio-codec-adc",
 				 audio_parents, 0xa54,
 				 0, 4,		/* M */
 				 24, 2,		/* mux */
 				 BIT(31),	/* gate */
-				 0);
+				 CLK_SET_RATE_PARENT);
 
 static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_4x_clk, "audio-codec-4x",
 				 audio_parents, 0xa58,
-- 
2.56.1


