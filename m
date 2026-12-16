Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E604606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 17:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=keTM3Iwp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BztNibni
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=; b=keTM3IwpksPKCo
	LhvGdFYxM4EpHty+XIaO9Ru4e4123uKKQKiCz9hoSAn9Y87S8JHRp0RusINX/3+SZ5oEBKorTSxx3
	9PGU7rP5SGAx08EMGgBZzrXblih3bJf2MXGxG7gCL/ttdie0NjW6tKGldKpXluIe7m1Ao2j5xKwLf
	akZPBlqoxjlM3hBwRmn2DGoZFo9cXF2cfDMKq1tF3S2EjpP+PsBCwph9hkjYMKM1QFK8KKNj3Gb3U
	u+3kWjxtNZfFcj+64Y73oybZ6d17IXABmtKxKXU4DEdacCGTz7qsY6MFcW9z+ptuYdKk1CcR8eFvO
	8Y0sIXEtTo1Phd4tG1Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswd-0000000Eegv-4Aqm;
	Wed, 16 Dec 2026 17:37:40 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswV-0000000EeaM-031C
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 17:37:32 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2977945c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442650; x=1798047450; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
        b=BztNibni2CDk9jKWLbh/39EjZG3wuP1UPBF5Pb+XtOjRvTMV29wA3U98l77z4Sc+/1
         TSK+KnvtEPkXuXmGQhJRplhBNl0FPB9mWzEQuytk7tNXXYSzvYhfe/2AltZYTt884fIk
         HVxpV97eCfVSb+jZ/Z0gx54WsUzPVVCDI4apxDo3MsdQUljceMTXd0TWXvqbZTl74wcW
         G//NET6mkBzqTDfsKUmNt3Kguuw110fAU2KoyqmUY93fofSLD+Xd6XdQ3hdSwVttInwQ
         fzZdcn8LoQTBFFXrwrCvoFLGi8Iw8vMb6IzDPXLQjQbtPiqQtzPanzLxaHDHp093C0Tm
         TNgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442650; x=1798047450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
        b=CJiBe+wHEcNk8K6ceZAVV0NZGHBci3CezlvK4HqHr9qA4sW0fPjgwiEK6BSHn412kC
         SrV3P79uoBA6LHwbLZePJVJhm45HzValHT1pJopEYzmHSXmW04oNWoun7Zy6YWFbOTtg
         v/FZW1YXlmrEnmEGAiFYU2wNkSydBuQRsiSZhBeC1KITjFEnVTkRztBNtfN7cUIMsFQ9
         yujd83dfSpDGUsZASfYudOQRrITEYpc5JsZ9ufwGvEI9hWyGguveZ08zl/RFSNk+R+Dc
         STj9XHC+e7Roza7CFHGZ7DOebIj9GOAqDDxj2jQTGo9nIt642tX5AmA8yrAnufURRj3R
         GVsg==
X-Forwarded-Encrypted: i=1; AL+hErFVYLfVHcWpt0EXlhIpFz+HLFXCoGTyGqEWrC42ghG8xcZpUBGSZ9JRSGC80Ur/FuHJczFZtzwhFOLK5Syj2knR@lists.infradead.org
X-Gm-Message-State: AB4q+uFlq2N+BcQnvhZ747LE1k2OkxRTMQyr8vQoVuFj2Rev+uYp3US+
	d9mFTG6POTZRzkTBQTjNxkRaUL24C2VK+XKI6z9by73vMUo0bbAihFcE
X-Gm-Gg: AZFdTZcZTP27RVKR8q6Lc8Q5JyXZiYFX9tNA8ov870cIqCz8Yq4Mb4i6+TDDO+cOKKh
	LNQRU07Bv91vd+cZDLcae7x7BES2W4Wao0aBwoKJ+VRPvaD78vlfzgE9qV3ylYZE8kic6RWDM1r
	rJEHtPRaHMFxVp+YkjFDdER/ek/4xA2YS43vFclvnLpk89ZNeaXA2H9qYwWiCl8v/CFMppigHEw
	gTSHqxikVyJ51LXLMWOaGQqhMatWRcrolhmlfKupd0/Kr13bteide+gS2hpFkaO1fnLsI/zKf7O
	rkxWATiGWeY7elzPUPH1igyFLVNZ4OJH6GWf6mOe2g6Z0bUbH+7KcdspI7w4oC95PC/Haw6dNHb
	3+7opL+/yjZpyZi4xI6ZjOAiwnwUbv74C90hThBcjw7tj8SariSxKvnEeBzAy/4dXbYl+rxf5mA
	o+xuXC0WqdUzSk4RIeSWGBOAAqjdsIEnZh2iCYQMDbb3MHI14cyFP1bnmLf8VprbAKHUzYiHIMJ
	Lnu737UjggZan83zjDbMmonwDmM46Y1sQJZU+yueYs8geCknLlkXI4hT+x762GRczaQIJfuB68L
	67cORQ5INpzXY5OeGcvrCZbNE+GMfpGTzkpVQLwY6Khvc8Ncs4KzDHh+XhE3qcEhwHiO3Z6NEOS
	ERGwZAzhWKtNKb8qcEfNk0VFjVorTNw==
X-Received: by 2002:a05:7022:b154:20b0:1b5:5a87:5862 with SMTP id a92af1059eb24-1b85922e485mr3141982c88.21.1797442650026;
        Wed, 16 Dec 2026 09:37:30 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:29 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:20 +0900
Subject: [PATCH 2/3] pinctrl: mediatek: mt7981: Fix names of wm_aice groups
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-mt7981-wm-aice-v1-2-f98ec6b99943@gmail.com>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
In-Reply-To: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1669;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=gTCjk2lxPyhXuvSG8Ep+ckb42t8mSp0FuGuQsFO8YhI=;
 b=/mz39SZb/7xRpzvk9/sgu93rGdfcdCvOGh2SalyRr9/idWHrsBoc2aqbq1jfk1Wxu5MgKtTkl
 h9OSGtWd5qRBV5kna3CPS0/WGUSlO0VWOikTDbGqiEB3b8WmZVF8Gmc
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_093731_062325_C54509D7 
X-CRM114-Status: GOOD (  13.81  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The groups are registered as wm_aice1 and wm_aice2, but the wa_aice
function lists them as wm_aice1_1 and wm_aice1_2. The pinctrl core needs
the name in both places, so neither spelling works and these pins cannot
be switched to the function.

Use the registered names in the function.

No in-kernel devicetree uses these groups.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Compile tested only.

Fixes: 6c83b2d94fcc ("pinctrl: add mt7981 pinctrl driver")
Cc: stable@vger.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/pinctrl/mediatek/pinctrl-mt7981.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mt7981.c b/drivers/pinctrl/mediatek/pinctrl-mt7981.c
index 62fec9094..4d82c7848 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mt7981.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mt7981.c
@@ -950,8 +950,8 @@ static const struct group_desc mt7981_groups[] = {
 /* Joint those groups owning the same capability in user point of view which
  * allows that people tend to use through the device tree.
  */
-static const char *mt7981_wa_aice_groups[] = { "wa_aice1", "wa_aice2", "wm_aice1_1",
-	"wa_aice3", "wm_aice1_2", };
+static const char *mt7981_wa_aice_groups[] = { "wa_aice1", "wa_aice2", "wm_aice1",
+	"wa_aice3", "wm_aice2", };
 static const char *mt7981_uart_groups[] = { "net_wo0_uart_txd_0", "net_wo0_uart_txd_1",
 	"net_wo0_uart_txd_2", "uart0", "uart1_0", "uart1_1", "uart1_2", "uart1_3", "uart2_0",
 	"uart2_0_tx_rx", "uart2_1", "wm_uart_0", "wm_aurt_1", "wm_aurt_2", };

-- 
2.53.0


