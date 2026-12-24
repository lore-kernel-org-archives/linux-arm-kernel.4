Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E00606A324
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tMx4w25d;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJnWSuIn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=; b=tMx4w25dCJz157
	Qmrxab654JQjkb8db/p+y1tfKzW+R4CLELn/JBA6c4kz1NTyfTySp3QPw7t19OIhtWMqvQv6ObzbG
	0oQPfWiT5ZkQav3Qrwu9YAmHQMM4niufdmi+Ucw27P3fJiQ/HL1VCe7KxNEBlEWg+928tfBxjUXeg
	dP+K+pXCj2GYDBArIRFcqLfNib39EQK/5z2i/xwk16aS4MyrzBBbcbh11iwvO93O1/2Nu4VxSb46s
	mLvWc09Rq3rkbA1ratIFl5y4lKbYoOUsMVB/dTD29+I0OTlV5xadp5GXzU35sOrbbGLp+Bw1h0hAW
	BKJzSg1UCsCizx0qhhJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5E-0000000ElHC-2VN8;
	Thu, 24 Dec 2026 09:26:00 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf55-0000000El7h-2RwO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 09:25:54 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b9c7878cc4so355862a91.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 01:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104351; x=1798709151; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=;
        b=qJnWSuInjriF0tz3yp9VVNZNU3hRTSa5NhlTeVuwZFHPFs8LYDtkWuLD/v6RDraBZc
         l5fJmR4nU6FeQeQrhY97YmBzHsGUA1MldRKKpr7k1x4WeLA2viv11ZSZDckLzR+usq5f
         ac6JWcKoFTPfqD2JvQ+s+cT4xrP13KNB1FzGcwudI712luHPSv3g2hyRrdbs3E10mS6v
         Y7KeQg+Ad6wkqgJ3IJ+AUA2LEVRF/9TGK1QF0ybT6l8bkWCsPOU0IfS1NGjk8KsfiU8s
         Rss/JS4DR8EGkv/CSeJTKHqP8j7li643UGDlH4e602wg0OWkRy4zDnmFcCph36tMU4KB
         gCHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104351; x=1798709151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=;
        b=FveiCv040X/UW9rEfBNb+Xw3ogxfglfsH1ztZOO0MGM8qyi0x1tjd5kvK0FdjXbY14
         VvuG8bBRLBIJxCyU2snSKTVX+8YoRwPz7nHV9LStCErufbgNnTdmAk/TyovSx2Y/jTNL
         rXgMnE5k+jk1LIqTdpN69uox5pLvgKzYDmUN1xrF/KiLC7Dk00sG1zUKlcAGadb9npoa
         6Y8u7qKioiCp3+lu64hPIW9FJqV0haxLubCet1Bfuw286tZm/Jw/AWzCRjJOwC2KTVoS
         ZsWmbeLOuYccw73Y10wjIhTHYd/BxCJD/xTgmLqAQ01ECtUgXihHALpKyepR3dNI/0LF
         Ehjg==
X-Forwarded-Encrypted: i=1; AL+hErFz5aL7MfxHlLSTS7j4HBLOjt4JxNOADZzsrPFQY36NU5LsGY26QRXKImOinHrh64MNlVGu+tMlpkdZsG60rX6t@lists.infradead.org
X-Gm-Message-State: AB4q+uEn00Va0KuDE9aN5AFeEQmdpSDr4E0C1RL/DudsSm3li8O5JXYV
	ejuC7K8/YBj+4CT71oRDQ2VIb5lKmIIqmt54pj/ChM0GGXqMTqztQC4N
X-Gm-Gg: AZFdTZeKTEUWOcuT7hMh+uDqN176RE0NkeABSOgCs5igs5iYhcQTyShvd18qgpKKszM
	2Hg9muMWSt/Ae/qrHys2R2SUA2lQjkflDgqvD846QId2gyfOpS37jFLhgiP8Ba++YoS1f/g4Vfj
	lLlegUS+tIBhNEi7Cw5na/pDiCBa4fYw8G0q8Q1dviLj43rVV8l1X24Aq/iYW2ZtRgS8oU/h+0C
	ZnAYO0Lr5P8ntSFlb71gPrjNlfVwPsfYovSBiAABh9IM47J+yhBuI7zPeJ4wGUnsEXfWFnD4WGL
	8JuVKM3DAwcm5VAuAEBLTWOXt4TelWCIeZHC4hA0+sxRUhKk4mXzL7qli1+q+M7kh+zOrM0WkN8
	v3WsN9ChimCFC35ZMl3+XSNURKTkylNR8mlnXWYDHcw1n2Ug5YOMQGpzqAP+Ec2QqE+GdKHzjdj
	0kyHlXfhak0HHSF+pESFg+QIALSr0TtsmRjjeIzznkr4ZixjR3ZNhscZAnDKmQNAsFNF/TXarce
	5LwztOSII4fuDZdZwLWTptXxBCXB0ctrN+UAArkgMameEB1+B4aDyg6PRkCiYejYLto7oKFytcY
	u0QfwA/O4q3gdDenGqQbIdRC652BKEgB+r6x1CcKbLIRAqp3OJrfZWbnq2BPOzXNC4Eqw+JR1xk
	7oDIAHWuQ6MyY27Bx0uDnV8hvrFW/Berl5Xw6cTN4QJ7LHjV27XaQf6K3uTCcNQg=
X-Received: by 2002:a17:90b:5844:b0:3bc:33f:648a with SMTP id 98e67ed59e1d1-3bc033f6891mr3733392a91.1.1798104350180;
        Thu, 24 Dec 2026 01:25:50 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:49 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:06 +0800
Subject: [PATCH v10 01/10] dt-bindings: phy: Add PHY_DIRECTION_TX/RX
 definitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-dcphy-rx-v1-v10-1-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=1350;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=V9Jl4j/8wH/cPL16mM4lDIZcf3D7roBRf/wZlCPTwMk=;
 b=0JIS1q9VYh0jtCxRpzeMREU4pY6s1pA1OdpUWSA95D9ogmVlgfMTXOKg4FgESMCrb9Fg9o4PA
 kgDyDx8SU3tDHpYb7RTaKbOkpZ+pllfQ+on0kaMcYCka3bISAaYozhY
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012551_628920_369B17F0 
X-CRM114-Status: GOOD (  11.21  )
X-Spam-Score: 1.5 (+)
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

A MIPI D-PHY or C-PHY can be a transmitter or a receiver. Some PHY
blocks have one of each and can use them at the same time, so one PHY
node offers two PHYs. The existing cell, PHY_TYPE_DPHY or
PHY_TYPE_CPHY, selects the mode of the whole block, not one of the two
PHYs.

Add PHY_DIRECTION_TX and PHY_DIRECTION_RX for a cell that selects the
transmitter or the receiver. The first user is the Rockchip RK3588 MIPI
DC-PHY, where the transmitter serves a DSI host and the receiver a CSI-2
host.

Suggested-by: Michael Riesch <michael.riesch@collabora.com>
Link: https://lore.kernel.org/r/7425ac83-f6d8-4443-a26e-a47f9306aa24@collabora.com
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
---
 include/dt-bindings/phy/phy.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/phy/phy.h b/include/dt-bindings/phy/phy.h
index 979b5dfd8353..9ead74d9a172 100644
--- a/include/dt-bindings/phy/phy.h
+++ b/include/dt-bindings/phy/phy.h
@@ -29,4 +29,7 @@
 #define PHY_POL_INVERT		1
 #define PHY_POL_AUTO		2
 
+#define PHY_DIRECTION_TX	0
+#define PHY_DIRECTION_RX	1
+
 #endif /* _DT_BINDINGS_PHY */

-- 
2.56.1


