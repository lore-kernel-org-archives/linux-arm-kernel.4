Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD62606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 17:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NEVrCN/j;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aL/EYyTk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=; b=NEVrCN/jTsUys7
	k/uBzVe3GZhPPb5eupvbPHaKeXUvrqglMmLSO+dOP8rihGe+I+UuaCCiGIqZdU4Y3qjrGiPvX0vm/
	YunVKvygWf8M8HFKy+gab0TtS2dtiZfQoyN8sNCtrYOFWWi4N0fsL8wQ/SShg2ec5I9A57faw/+0D
	gnrhrNYh6SNAN69v3J9TMIAdIi8516nfloPx24ZofQYUJZuEIr2APkhl6ZcVk06oSThdktg8iiXVc
	+9+9ZaJR7Widd6dXwI933h3hynBABUmodEyyxM1uKN94azfka/dKcuBEa4/4xx+EFvm4zotCzVG1J
	1ay//ol0uTTnaxoRshpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswe-0000000Eehn-1bC7;
	Wed, 16 Dec 2026 17:37:40 +0000
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswY-0000000Eebs-0fEf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 17:37:36 +0000
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-170135e43c7so2935371c88.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442653; x=1798047453; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
        b=aL/EYyTktPLaQ6qKLXf/MSwQ39cPHY6uGQYnr0YG+ZdC+L2SrVNIKv4kS/VskCsW2j
         NyxXVNt5U+LIsrZKcY0Iw4ZDvBtG8gdHhBZ3xj9EI5vlXO/u3by4qSRfiKyU02wgzUbW
         CXS1UEgrJcTwZMIM9AaexHKc8fiFJYsqLvrTzwJqfBp/nS3f6x7otWqDg+2cB8b4conD
         0BfB0gIpiSCraHXbEi7gbn5GmuPRhHCgWty0Mo0O7e29AB4G2vXh9BCaDmcu9QUytzQR
         AZ3o4QSaFalUJ16iGrrrfF6DfdNj2b8tlHtpIdD3xu8NjOAnnAPrKx9gz6+/OKidBuRr
         ZKxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442653; x=1798047453;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
        b=rZPTEohDmPMyVdTy9xh4CFHbzOMvOtozkdG2CBVtQUyYOMZFfZ+96WFJHv0IwfoJgu
         XZNzb4btrFb98LqjBXGQXImfjqU0ryRfvnr3+XbACRfECfpaFlw4r1dBZc/rffpm5PQG
         PU5mABmBQxpOurhE4nrqJaW9gdS7p0p1ZQfClO8WEJwEV3DNPPbTytemXBaWuC4+8QNs
         g2k3wxQ8hFDGjM9RTH/C0Yg0EwznnrVkj6r0V9oWfVRLSkttVFC+HtUAcleLRD7nYq2j
         56DBdx/v5ezWO3MwNg+S3HV3xReewrLq2YjM0teMC2J1cxSH0NsFIw0o/w0hWjkc1f0r
         1uiQ==
X-Forwarded-Encrypted: i=1; AL+hErFK8/X7HLBS5rWQMkX1DRzzh+musY2jxI5785cF8LuQZRnsAUGYm8dGaTH9g/gBtpRhXpkfYi+t9K1Uxi60yIU7@lists.infradead.org
X-Gm-Message-State: AB4q+uEgWm8UMRtJGdiRiulneReMQWR7ab0Q/9ZUrETEQXUYXqDCmfeb
	QJUN0T5OCSaYw831WHry2BxkGRrj5ouLTYI5U20rsjZy7zVMG4UChMZJ
X-Gm-Gg: AZFdTZfQT0UoWYUvGYzyVWLVD9z6mNUTnj4qWyYwzxTzHTIxtrXdMlyV+o2PrNcBMR5
	+WgGHYU4So5uYJd3SaJtTxEX6b3mF/KzNHn6yiyUHJnBNgy8vfpvqhVYl2XBJOquoLy1xxJUpKd
	nsIocr+mxvZJe5vf2QtOwqBx4LEC3+r0VvBrKn/NJyLsLghJMHIytEMdT6/t+1rAXK6KAYY+OSd
	C78CU6+isc1eCcqcLrd1A2iJshQ51iPDQWXdF/R5rmlAHKhbcHQFwrR42jxk+eT7g0te+1kTNwO
	15L/0KTLZDZpwqnWKySN+Udvegz3noz4I+BQyhgS4MwpUd7yDwkqWXvA/taaldVy/1LA79uIK5A
	o7CtZG9sv8yPN6ZX6/LBkghYHzE9bh0PtA63A7sb4oODWzSzq3SQbDZlkvqL9lJgLHHJv5icYzp
	t6srk46/yosZYZGyV1Efm3MESCutELGuQIgd/BWyjdvJzvkl+DPD8JuLOU51XDMKB61HJJJBYSY
	yrP4Hu6Nz6By+oNP6IhbzAp6YTGSm8U1YSOtVBVfo461/+44VaEm6Qgcj+VLFfj38bzao5ojsHi
	NbStPVhsvREFu9R7n9ejWoyBTKKG0INwDnyj/SOCPe7uGXuyzX2UlcfUbhkZGqHoLWg9YSkkRKH
	A2VtjPB2MpLcEsYmFooWcB6oyAO5Qgw==
X-Received: by 2002:a05:7023:d205:10b0:1b6:2d35:8630 with SMTP id a92af1059eb24-1b8e7ed86f0mr2731280c88.2.1797442653090;
        Wed, 16 Dec 2026 09:37:33 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:32 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:21 +0900
Subject: [PATCH 3/3] dt-bindings: pinctrl: mediatek,mt7981: Fix pins of
 wa_aice3 group
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-mt7981-wm-aice-v1-3-f98ec6b99943@gmail.com>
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
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1349;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=IHtZOmCcNvlCURy5TMPUka7H13f+dUtvianMhAEr0Ss=;
 b=Y92P9w5zrRelJkK7WO3z5RddOBldzxcD6J3DpCg18IrX5kGc1b3W5xA9EFi/PG29LL49peWaG
 5BugPNDDz1ID7eP625jPsQWVUfOU3zJRULbV2SLl4ubk5uyLpjVPX4d
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_093734_209546_16AA7D31 
X-CRM114-Status: GOOD (  12.21  )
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

The table lists pins 28 and 20 for the wa_aice3 group, but the driver
uses pins 28 and 29. Pin 20 is a typo, fix it.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.

Fixes: d4059de43328 ("dt-bindings: pinctrl: add bindings for MT7981 SoC")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
index eddbd73f1..991136c02 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
@@ -128,7 +128,7 @@ patternProperties:
           "wm_aurt_2"            "uart"      30, 31
           "wm_jtag_1"            "jtag"      20, 21, 22, 23, 24
           "wo0_jtag_1"           "jtag"      25, 26, 27, 28, 29
-          "wa_aice3"             "wa_aice"   28, 20
+          "wa_aice3"             "wa_aice"   28, 29
           "wm_aice2"             "wa_aice"   30, 31
           "i2c0_1"               "i2c"       30, 31
           "u2_phy_i2c"           "i2c"       30, 31

-- 
2.53.0


