Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F25606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hw3kNWPv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5UaPPTj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=; b=Hw3kNWPv5AHly2
	Ahz8kOrY90lDLdrZYa3AdSHLSdj3rxbjhqAaI5Tp1WlwNCAHOKWY5LKHZlviVemVvPhj4xlgsFw3C
	WGI2VKmgt5fk++6HWXglhNmGq1gS+tSLyhI31dw6QKdHJPK5jHUhOojqfpauAQ/AQxLfx+LT/nPEb
	q0c29mlMNZESR1nCf6LzLEY2ROM84bHJTJ8TTMixudjz4V/SG7FpZm28onwlzs1PdWFlzHlX8ujIc
	aKUlLLIm5sB7ZDKycaMu8W0sdvdhDWRZsdoE3jxZ8D4meR5nemkZAArzaVqseG0cUjzbSoEtiDtYE
	l+43qKwzdRutYYFE61Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY9I-00000005g2d-34tl;
	Mon, 07 Dec 2026 12:48:56 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY9G-00000005g0Q-25mI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:48:55 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so368602b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647733; x=1797252533; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=G5UaPPTji+SBHfFOaKXJAP5DkUahMTsGW+ppCLAgQ/cV/QA9AaNdDUxWOQbb7i/8GX
         OaSQVwTrpVCbS2UuXA+TC/4mj6AMvQ3hfvwtpdV5A5CBguNnUwKvzlbElyc8UCzwrKnS
         oSN87h+XdGIxoZi/aWY357ZOkhfDnSbVXWib5FM86Ces5Bju67mM6H2+5K99VO0PTh2j
         HTjurO51kqRzaSBDTcQOQwo1HpibaWsd59U+ZYBbdvmCXGVp2SV5B4rr8XB9UawumEcI
         lhSBTT9cv/akbPBYS2eIYggtBjN6MrXVIKaGFlkWhGFnrx1oWFz6SgY+/NxKlH9p3WKx
         vrqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647733; x=1797252533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=xsMz8yn48XJAxqd27DfVRNofL5cSHj+YX2AsXKtMpMryrAEnnSLkMoQZrczMrUW4D/
         S+k6wjfoZIu1Bm+x2c3FsEJgoLWruXy4k4r3YSw47OWPobXbSR1as6gukEZL/zhKKXVg
         YTIKQv81oXszfss4YeIYlvDNuGpq30YV+JTH0r+d+S7RlHOBvd11aONB3KvzI4IsR5+7
         SqPEnb3nTlJOygK8UmUeRsPCdAeuTrCvwl+kp+D8uXIPjH/ESrvM6fxOZInmWRj9IauA
         s3DDGTLM+ygtwiY8KDzycrj0j5pfFBPhncqh9IASaTbqc6ANPCaHI05v3nwNlVjCjo6T
         XofQ==
X-Forwarded-Encrypted: i=1; AL+hErEoCb3+ocIm96duZ+8u/KeGtOxDxGSsoqb03kAsr1rb/1vAE/Mx/GDF/fn5LHriG+KXAAH1zxMsO/OqkUePnbsl@lists.infradead.org
X-Gm-Message-State: AB4q+uEIiqMQb9gHpI4EGf/eg/eAKqCExQTL5s6Mncgx6Sr6G9kgFciA
	0xLHMYNkapXGk3G9v1tmYC4FwQFVajog4RSgqILhPI9VissqoJai69LEuJzZNQCuS8k=
X-Gm-Gg: AZFdTZfk0KKiHYWad0ETAmm9gv30QKdoLYAu2l/W2Bk6GkN52OVrUnoMSRpnxZAxAi4
	aJQh6Wwd6NG4cSibbxMYu1YMR/ZXSQpY3sgWIhFYnY+TfAFH/Ef07+k0USIxz8N3M9zYH0CAwpX
	0UbPw81FQPga3NIh+ytD9bBKbvLsFN9kh4e3Y6FtwNgdGqmYBzryfq+0cEBCUrBJIoAnmnRBp4j
	hBY2qRPUddBn+qdVahSrIhN4+cdaZv4yceS6jhTLNoeCrVxJ+edsMRijlQznp4rSy448bP+2Rsg
	XahZusnT9g7O8541RsyyMDwf3pxlqFd5e+biPbm92yf2dx8P8KiJ7y5gvUR6livoeLbsRXNsLKZ
	rIijm7TvQx3Kcfwj7JQWBpnRqJdb1T8i3lEPlRxisTkxbLTHxhgCxzGrqjxql2d4XUNaZvu8EeE
	erWK3vTOLaNae+LiiXn22MFEAQRGOv5mqkL9cfK1dwN86wDCfeYA+D0iTMK+JSl+bTNN2hYMDjl
	qkLbPDRVVM0jNPt2msAqla6CLUrxfdw3CRBgzKVrrO8oS2jBN7qeLusUkzff8tSJtRGuU6cHiCm
	KO6I5s2x9xfBNOM3fnm9QhRomvVEeR4G6J8XqTU=
X-Received: by 2002:a17:90b:1d09:b0:3b5:dd3e:92a3 with SMTP id 98e67ed59e1d1-3b5e06c5da5mr10175228a91.67.1796647733033;
        Mon, 07 Dec 2026 04:48:53 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:52 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Mon,  7 Dec 2026 20:48:37 +0800
Message-ID: <20261207124838.434594-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207124838.434594-1-jerrysteve1101@gmail.com>
References: <20261207124838.434594-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_044854_534374_87043733 
X-CRM114-Status: UNSURE (   9.40  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi

