Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A38F606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XDksXrmV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=herhIMAo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hv9vA5noHrGABPdUPxv0eIYI95mctthMOdOe7uwN244=; b=XDksXrmVyMc+X/Qc/95C4jqmG2
	UmtPRFjVuBSZU2l4U+M1tFcs3zVBllcWZ0MkV4T9o/3a2w7VomMMezQiOMSakCeSyYuFs5Mh0DlNl
	dDTxXPCZ2HfFEVQ19omh/xWbsPp1boJNszmX/ITGb8nEylHqghyIRE68/IBzJrhWMjxZy0L4QMhf6
	UU5fjqxNtqtpgnmCLQU28xsxxHAOjEeN9a+r/gBKa7BIFWw/L4L/QmhMu/357c6kTvZ5l2GH+g1rQ
	gnM8UlZTP0Rrpz4zt+UBEHXGlSgnwlXzDlIcENmUSHta1Yre418QaUAGfRD3vYaUKABhjSSLN4YAM
	XJ2YB7Ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKaH-00000002tLn-16QW;
	Sat, 12 Dec 2026 10:44:09 +0000
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKaE-00000002tL8-1qNe
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:44:08 +0000
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3b049886bb1so13839461fa.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072244; x=1797677044; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hv9vA5noHrGABPdUPxv0eIYI95mctthMOdOe7uwN244=;
        b=herhIMAoLujecnyobhzPMTR5v/RFkKXuCWOBTLQthU37p1FX/AqBArRNlkNuc7l+xB
         nGiQnWrTVbNuBRa2FEcjDivpggC5KtD5sWlJaMUO4shZmZGFMWpQwbsDtD4O0D0024Xj
         gBLgGBKy+amxmcoXH2tIML04rbmtMPqeuY0mDaFWPosJR3izwgYrMPbfQxFLWOw0STm+
         FwX+WFQJQ2cpGsMTT7YNm9aaZjHDM31Rf6oX7fTyAE7ir5YdXF6XV0d2yLbf69njashf
         tpb7sT5DIupuapn6opeBjs6e0VKSV+a+UWUmMlzCKc0jWdee1hzJfmOAVbAIOfDHRJVG
         o1Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072244; x=1797677044;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hv9vA5noHrGABPdUPxv0eIYI95mctthMOdOe7uwN244=;
        b=yJHbJNMyOjMnnqsfaUiKvsf8n60HqjnsYxGRpDpgsb4BPHGjHFsSh8b3IwRRuqQ+II
         Db49azaG6e+2siop9bWhZsYYOJ7Fbpd6xM9pg5B8r/w6sjeYdcdsifHfDtwdCzvYduya
         YuLMwHzd0DeGlLOvx+LUoL4AWhIQow4+ufQXlUJcIOZ1FnuM99UDBL5lTNPz70P9L5Go
         xBsq4hH7XYvgL6M0ESPPO20m1gPAig4dEU+YLxkUCwJ9y61LXz/vvvMBW8f2+005OMn/
         EEaDsPa2bLSeaXE/Ryba524YzcrzspKEff0HZAVAHes6eUE6hqS1OV6hZdFnxFxouBmA
         jE0w==
X-Forwarded-Encrypted: i=1; AL+hErEHthXccGgVpVOjKyLlllLGI8uo/d1zBqcOWWqTvrvovCBvpaMKZ2xC2lJ0nnPMKXu39xjSg6GgplASLsY1SBiB@lists.infradead.org
X-Gm-Message-State: AB4q+uEgibUE8iZ6K6nBoJBUnSSJs7AaPEZ5kN0SpOUyLBeehXxOujLT
	o8RHCvAdoLZuBMNZDycks7NTIRvMe1EAjgUpS05PAr0AxCFpD/It3dbY
X-Gm-Gg: AZFdTZd7oLImnpkfNb476ajHM3tJDepmEz6Y/gHu5jmaF7OCC2lfcWXy0spd2DcvHLp
	c+iuZfh6Wx+vRq4o2uIpoXkI7xQ0fvqLmZ9UkORgVz5gNVx84NdUefMDtfCLLf6YL0IhvgNIDdd
	y0XqBugy9czpEsToCIHYskKEHGBmCJeWCyjBI7FHDA+f3qbr7Mdas2PGSte9hfcwCAb5X5/bLz8
	4Nr1xVkLxdXuW5cBOxnt9tyUy6o13jQI88EqEdN+z2fLnLtmld3zxip1u/uPOcQrt3PnP93jPtB
	fYSXKRLhWt2zvtqg/GyEPEVm9IPDmDTD4rrFAY5USTRz+ILLbf904XiTsVUd35ZY9z4yWHQwTmf
	xoIR/vCbLxVADJefNVblR6GLQCq4vi4Y1lD/JmHKf3o0NRT1GUcCvMFBK81TJz+WD9Acon9kIOz
	k/6d8AYkKg2kWNQr5bPbHXYH9X6yGV91oFy4QpdJX46dDy+TQ+U0nLfsfPXuniqmT6nmaGYw9hw
	Zemf2y7SYsmZgWoSVtMQLijzaegwqbVnAPP/UUROMeJsdF+cE5DvD2jDMoc9tr2tXFvw95W7WmM
	RB3YAVHURcqf7ZPhzJXnpSbzk9sbgDa0pmqXsR7VAE8qEQGkbsjWkzPLxUCJHOPaBH51BRgHgD3
	IGw==
X-Received: by 2002:a05:6512:6d5:b0:5c3:a0de:5326 with SMTP id 2adb3069b0e04-5c515f63738mr245635e87.44.1797072243880;
        Sat, 12 Dec 2026 02:44:03 -0800 (PST)
Received: from Thor.lan (nb6bp2luucgh1ubvhqb-1.v6.elisa-laajakaista.fi. [2001:99a:a58:9b00:9119:221d:45f0:de83])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13cbdsm30558e87.12.2026.12.12.02.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:44:02 -0800 (PST)
From: "Maxin B. John" <maxin.john@gmail.com>
To: Dvorkin Dmitry <dvorkin@tibbo.com>
Cc: Wells Lu <wellslutw@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH] pinctrl: sunplus: use for_each_hwgpio()
Date: Sat, 12 Dec 2026 12:44:01 +0200
Message-ID: <20261212104401.284051-1-maxin.john@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_024406_653734_F16986AC 
X-CRM114-Status: GOOD (  11.87  )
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

Replace the hand-rolled loop in sppctl_gpio_dbg_show() with
for_each_hwgpio(), which handles duplicating and freeing line labels
across iterations. Drop the now-unused <linux/cleanup.h> include.

This relies on commit 78fe71a32cce ("gpiolib: fix kfree() of an error
pointer in for_each_hwgpio_in_range()") to avoid freeing an error
pointer on error paths.

Signed-off-by: Maxin B. John <maxin.john@gmail.com>
---
 drivers/pinctrl/sunplus/sppctl.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/sunplus/sppctl.c b/drivers/pinctrl/sunplus/sppctl.c
index 68ff6d8451bb..ccd32865040e 100644
--- a/drivers/pinctrl/sunplus/sppctl.c
+++ b/drivers/pinctrl/sunplus/sppctl.c
@@ -4,7 +4,6 @@
  * Copyright (C) Sunplus Tech / Tibbo Tech.
  */
 
-#include <linux/cleanup.h>
 #include <linux/bitfield.h>
 #include <linux/device.h>
 #include <linux/err.h>
@@ -516,12 +515,9 @@ static int sppctl_gpio_set_config(struct gpio_chip *chip, unsigned int offset,
 static void sppctl_gpio_dbg_show(struct seq_file *s, struct gpio_chip *chip)
 {
 	int i;
+	const char *label;
 
-	for (i = 0; i < chip->ngpio; i++) {
-		char *label __free(kfree) = gpiochip_dup_line_label(chip, i);
-		if (IS_ERR(label))
-			continue;
-
+	for_each_hwgpio(chip, i, label) {
 		seq_printf(s, " gpio-%03d (%-16.16s | %-16.16s)", i + chip->base,
 			   chip->names[i], label ?: "");
 		seq_printf(s, " %c", sppctl_gpio_get_direction(chip, i) ? 'I' : 'O');
-- 
2.47.3


