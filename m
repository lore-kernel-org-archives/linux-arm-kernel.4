Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98280606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sLgvORGS;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=0eQKr/J+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Shrsb6ttcAlgZtZK0VBAnvj/jFVDKrn8g8fAYSfeHr4=; b=sLgvORGSkYj3YN
	paKVrezj2FeglFnO3V5lBlW5dWBatdbDmzXijNOA+Y3Th7N4S7ie/sq7lgOU50NI25uHYypvXJGMC
	20anAAfmwjDEWSoA36jGYsh0m8PIl68uOYg8CfZrdpPOyrqS4yfPJXpSXQTa4kLFgV5Er5wjov6sG
	LXUa1VCpvq5Yj8MAM2FKKAIkjQOgmBbLOjGErX/3HnoexulmBCgPCJpkkBuu5tgaCLTusxOLP8Wem
	yPneJ82o2SR01ern1Dh9iZoHvLINe+P2LbAVk0JzEQzEEm2m6a7hicbg/HO0FbtzGrGG+dGZPTC+h
	qCxhv2Uh6dhnxwTOoqlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXG-0000000FAJU-2CPu;
	Thu, 24 Dec 2026 13:07:10 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiX8-0000000FADP-1TqH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 13:07:03 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so26060945e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 05:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117620; x=1798722420; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Shrsb6ttcAlgZtZK0VBAnvj/jFVDKrn8g8fAYSfeHr4=;
        b=0eQKr/J+h8uJ89ID0Yobrm3/j3KcMu2RtMdM5FCcm5AV91x7f7RFO6xnuXj2iAXvCt
         mgnp+mU61qDazrD7AnXZheUVRvlssp5vF8/yQxEurlcnZMwr69ZXGDrWhvmjteSnNVq3
         nNCQCF/ESBva0ijtzdndsiwFFytMbzPN45wAIDLz+jr2r0g7+bfX1SZXpB8OgtivDG3+
         KPjS0i0cG+GG76W0nIyb5mctpbd7aYeNXOc7x866JNhoYhs4XH7T09XA5fUcXAYgwqq1
         nfIOIgeZoEIZwftfy++xg7r6TR9vOWlui/67AESVDHDEzdFRCmX8os2b8zfNurrj4PMO
         31IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117620; x=1798722420;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Shrsb6ttcAlgZtZK0VBAnvj/jFVDKrn8g8fAYSfeHr4=;
        b=tVTrsPgTAsuLSLzX8adEFyv7/ALM702C5d7xpeBfVqqcc8uvVjxSptYIBruI+lAvmc
         TXKGGeeZKmWhNUokQLQcGNRtUzJfgzjLqBOMraaNTCvxEL/cNRbkBu7n3UC6QJEMJunW
         mqqxpJ/J9Qyn700uGguKf2tSt0xTjTwAHVCuGZ5d9+jR59sXbqzKiRiTMpvjEBCK1nmJ
         yKpFm5x5WZLLJISd33QOpP+PTyywuxAWekUD0g7+moba1EdNFAGtEPhxoY08/KYfSEta
         WvgmxM15oT923a+Gl3Lj0gw0OoVJpBX5yr1XsC4BUHC2h4A+6p+UitLTzORn0aaW+y4s
         UO+g==
X-Forwarded-Encrypted: i=1; AL+hErEcNrvj4Ha4ctZl+nkiEZX59uJz+QNSgP/8MXKBYHVNGDBkYlftonD0zNVFT3r1ARrJbCzcyZQBUpqZKPpLr5Pr@lists.infradead.org
X-Gm-Message-State: AB4q+uGPO1n9cpvokbWJg8ZBSEpZcmRe3mmncs7Y6pz5FORGi5G1BKNV
	2tejoIPEiC+zeElVm/XXvg8cTHLL2aDQ1SnplnHc1OTeSv+gQ28H5uHhPjZEucsWM6Y=
X-Gm-Gg: AZFdTZdCVbUevTFGaEyhlaxj9yqdHxw0U8oQ0Ra3Elp2KSqHEW0WTcrY/0B3j4ynsRz
	A5XXHb1kv2dc4r5HiytDBXQj/EWlZtzTocbSlrnC9wQpxx9AUq/6vU4TSYh4YUXyAe8uWNO6wfw
	IO1HQdPm4HC+F9wWohcTF9uW3CNBJdDdfDk80OKUWSqwamNZLUqiRd1n4X7EaGCd+JB7BzlRmVX
	KcDAjd4G4e7VyR3P/CcEdpEP3v89QJEGcZNtoH146E4k7E3YsRh7zV9Q2TCQAfm2H3w5B1FvErV
	VCpjVgseiAxxhyxzWE0SlRyagvia/e1OW5wuFRnEjFyvEZfM/AbKsxqJkOOd/YZDUEkwsKHmFUy
	L+lzb8iTB/t2BNuXjZ801ChMMCdUn3PWQ798UsLQdYNdOvI+0/QSAczvjwZI+ppv2YtXWFpYxAt
	7OeelS7nyjcjRUMy6p3yCpwu7NWHrrCB8MK5wiN8geJxSuvsdAnvVf/fd8Oxd+4y6uNCq6dGVFn
	9nofVMwGbbQJ6oQ1mbN8CXTKFFYdZq27IAEJzmITJHPg95E4DpelB7f51OsyvW0r6B846NlpsDy
	LXCk7N8ChCboKJPHWjbTPhNF3yjbh8J3GFiYSdEEsylQOmM0u5YatwX0eGxZurzSw4s=
X-Received: by 2002:a05:600c:a114:b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bdcce21d0dmr157789905e9.1.1798117620423;
        Thu, 24 Dec 2026 05:07:00 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:00 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:46 +0400
Subject: [PATCH 1/6] dt-bindings: phy: rockchip,rk3588-hdptx-phy: Add
 supplies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rk3576-hdmi-supplies-v1-1-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1827; i=alchark@flipper.net;
 h=from:subject:message-id; bh=PRtOLUds8f+0KMTfQkSnEGkmgdszyI1pUUxCTRzZ1HI=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSrxm5/a/8OHDcf0Upe7jTNkd52qiX3DwCwbt3s4ks
 PGt8PPejoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY68yXDX/EtSS/Zv+6NEKj4oB6jKlfZEJostajtwYaMHoZXJk/UzRn+cGxTEjT
 gic/m8DezXvPrfYdVWKyGG4/qd9WlXqJtZ4w4AQ==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050702_444774_B4223964 
X-CRM114-Status: UNSURE (   9.53  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HDMI/eDP TX PHY on RK3588 and RK3576 has two supply domains: a 0.75V
one feeding its digital and analog parts, and a 1.8V one feeding its
common and I/O parts. Boards typically power them from switchable PMIC
regulators, so they can be controlled at runtime.

Describe both supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 .../devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml  | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml b/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
index 7a307f45cdec..70233e923d1d 100644
--- a/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
@@ -46,6 +46,17 @@ properties:
     minItems: 4
     maxItems: 7
 
+  avdd-0v75-supply:
+    description:
+      Supply for the 0.75V digital and analog power pins of the PHY, i.e.
+      VDD_0V75 and AVDD_0V75 on RK3588, AVDDD0V75 and AVDDC0V75 on RK3576.
+
+  vddio-1v8-supply:
+    description:
+      Supply for the 1.8V common and I/O power pins of the PHY, i.e.
+      VDD_CMN_1V8 and VDD_IO_1V8 on RK3588, AVDDCMN1V8 and AVDDIO1V8 on
+      RK3576.
+
   rockchip,grf:
     $ref: /schemas/types.yaml#/definitions/phandle
     description: Some PHY related data is accessed through GRF regs.
@@ -115,6 +126,8 @@ examples:
                  <&cru SRST_HDPTX0_LANE>, <&cru SRST_HDPTX0_ROPLL>,
                  <&cru SRST_HDPTX0_LCPLL>;
         reset-names = "phy", "apb", "init", "cmn", "lane", "ropll", "lcpll";
+        avdd-0v75-supply = <&avdd_0v75_s0>;
+        vddio-1v8-supply = <&avcc_1v8_s0>;
         rockchip,grf = <&hdptxphy_grf>;
       };
     };

-- 
2.56.1


