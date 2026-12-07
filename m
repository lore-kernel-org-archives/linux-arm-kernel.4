Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E194D606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R/FndWr5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pACHQOCG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=; b=R/FndWr5qDU3TJifUPcpTrSFmW
	ZiShR1Tai45TuE9HcDXrZDRz630aemI9qfCt3xQhJb2crvTOx6JzYmNKbD9a4Eva6yweums3xAiNB
	LIbTR/qAV1fjtlFXdCVB2rXfBl3PHAx6xdlQNDCiTjKyeBIO8ay5LF0mNPvFFGjFLALJcXzGBF9fY
	oXhlZAF/NPnLfxdXALnOODtHL+SqhOjAA/tB0265SV1oJzo8hfQXNmpTigQBqECzqPh7YEaNGVVv6
	ekDoxgPswbn7Wj7Gp6tAiVtOeIFc+z/iV6IJgNF0Tfn3j+vswKvizfuaBKINK30Nf/XQF0UdRYt+m
	3iy9lzhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagTQ-00000007VSp-2X54;
	Mon, 07 Dec 2026 21:42:16 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagTN-00000007VQK-1HpQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:42:15 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so26870015e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679730; x=1797284530; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
        b=pACHQOCGfoe9BZ9sFo23N4B+JRM0tSUA5EpgjRM6vbYhI7dYZL9zIvzSl/s65A9D9Q
         md5TEd90tQcMm0AvB0p142A5mixBCnF7cT0EbDqNN7y4N/3bm98V5bcJDEllSxjxPhGq
         ttw3c0TKAruLuFKktJ+c/yko41wiq0pZ1ITCijdCE1SgUF5vx6S+pPJi2x7v83uwIpBE
         dOyAjF5ssf6jRLQK0dw5seoEIBGzyRlvZ6k3esbeZZreDlagh92Ps2dhT08j8C94vyGj
         1Ug5aRgc/PtY9sv48XIezSkfK3KbfgUKP+b5GjGnaeHKqJwRR9Fan0cpBFePCBzlCvE/
         DHbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679730; x=1797284530;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
        b=YXlflMRsqmXm22nxkCDs3WMnOqBzjjIMsGhQQPgNcqdIBLpDgQvKVxnP8qR6V+Al/h
         q4h0h/l4aIPAvfRp1J2jwvEKvHip7XnHnLacDp0q+wLOWlSU5TSBBZPJU1r8n4cf34NC
         YXke/7c+yQvdIMVN3uThRcvJeVzN/8lPtncq4F+J0hzefxLFdhnlrv68rgjZUWzccMyd
         u68vZ/eyF8YKnlxe4Zf3ZlZ7iPeYHMKgAR5vzPdykObB8GFAYY+ySTEsyv265yt8Lb8p
         kR8YwE96dCkn0oiI67269SwLW7GR3peya0IWxZrhrbb+3Mnwm3E2/AunX75x6+zhiJ+6
         SdOA==
X-Forwarded-Encrypted: i=1; AL+hErHhh+AxkzKX6IWvQXDTT+PeZo1klx7r6tMetTyNLhJhMnqrWrejPn+rjCAa2K+7Avr2ZrJbTx4gw1lf2CuIhAf+@lists.infradead.org
X-Gm-Message-State: APuU4Z/Hiwtn0CP2roCswztGt4Vj9d87GiR/yzbA6+gMI7szhzIxqV1Z
	qS/qiN0aSdXDj6+9544We3kNP61kKxEubIzGQsojKromA3Ld8/WCm+mi
X-Gm-Gg: AZFdTZca+Hhz48wAf6lh1JQAc7GjGBQegxe8ekzwYXgx1ufbgo24GKDkwdr0re5Fi16
	oECc8h02QS/UU+56svh1GU4eI0PifriYv2HdSuVo1Xy5PrpgiBe286UeI4KRSdaglvx43IYtvAr
	UTiK2uUI1z6+1Ljiwd5LhdvoAxvNFqRrA8AIw4EOmJbOMSp9mdwoWg5L4KVQL35E/eeJOku4Z7D
	owszQWEFcWdTCBI9hmI6DydmIzzRI7maFpnOiC9NlCeCZbQfBhbMrK+Q9Wv17zNoEYQm0E7OPL4
	zHQ2XmCI/XGazVFjhi9OHGE/Ga7Oj3LRs+wpm/EJ5dUkT0EKULNbE/l0TtvPd2wzd2Ih6MZyOsI
	MwMTN0AdzTDJlbLR7jo0PDSb9DVP4px7YcjD7WCE2NnTOS26EnxB9cjOPj/VdSs98zTPRYkkZ8v
	jcxWWrkKCuS+ZUYsjvTMBuv9L+qBaEIUOPheDPmgZ7xZoF1pNirShjjOs0pvxHCGlv6UTwdTFof
	sTVX7A1mavHfPru8DWS8P7Q1Z2k5OCKxUHstVeTWmIonLQPVZu4qapXbWxFUOFBZJqcXxJMdiIV
	SjCjlavueFDfbSxsha5aUkMrH0+iJrSY+jKjQj3jM05uLAfElEu0wm+00QI6lnMXzJ0BWqGZ
X-Received: by 2002:a05:600c:4f84:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bbeb8d0df0mr247441775e9.17.1796679730368;
        Mon, 07 Dec 2026 13:42:10 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm19507385e9.10.2026.12.07.13.42.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:42:09 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:42:04 +0300
Subject: [PATCH] clk: mediatek: Fix memory leak in mtk_clk_register_mux()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-clk-mtk-mux-leak-v1-1-9ae8484523f8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3eScbN3cEiAurdDNSU3M1rVMNDAyMjAwtTA3NVACaisoSk3LrAA
 bGR0L4ReXJmWlJpeAzFGqrQUAKKOZ3HQAAAA=
X-Change-ID: 20261207-clk-mtk-mux-leak-9a0220058750
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Laura Nao <laura.nao@collabora.com>, Chen-Yu Tsai <wenst@chromium.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_134213_393160_9BAB6CA0 
X-CRM114-Status: GOOD (  13.86  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a mux uses the hardware voter ops but the hardware voter regmap is
missing (e.g. the "mediatek,hardware-voter" phandle is absent from the
device tree), mtk_clk_register_mux() returns an error without freeing
the mtk_clk_mux structure allocated earlier.

Free clk_mux on this error path.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Cc: stable@vger.kernel.org
---
The same leak in mtk_clk_register_gate() is already fixed in
linux-next by commit 187ab4ed5c13 ("clk: mediatek: Fix memory leak in
mtk_clk_register_gate()"); this is the matching fix for muxes.

Build-tested only (arm64, W=1); the error path was not hit at runtime.
---
 drivers/clk/mediatek/clk-mux.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..d4c23a8ec510 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -290,10 +290,12 @@ static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 	init.parent_names = mux->parent_names;
 	init.num_parents = mux->num_parents;
 	init.ops = mux->ops;
-	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv)
+	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv) {
+		kfree(clk_mux);
 		return dev_err_ptr_probe(
 			dev, -ENXIO,
 			"regmap not found for hardware voter clocks\n");
+	}
 
 	clk_mux->regmap = regmap;
 	clk_mux->regmap_hwv = regmap_hwv;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-mux-leak-9a0220058750

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>


