Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244E2606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zg6Dvxej;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wk9Ko46s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=; b=zg6DvxejUijGXq
	AfjnIn0F2uv3/J5xozs6lnnNEd+9T4AIth+SJjmagimlIUf/+bPRRqvLtbcQ2MnlYAYx0HU9zAOMs
	aFMtripuvEl7I/wyWt0SboO5LQapRDs6pyavvGvOGsU8f6txkEz7gytSw4HTRb4KWVSmJXm2KXnGF
	G+zf4V7js2GOd8zm+gqzYhuNSfSp1BesjY1exhtEkS4mhouyxQGwm43IR4CiKnpMSsor9lYu3dctY
	xKm0OUVLomJQV/4NjtA9C62OTqCgOEDyjLBkp+PtwurPifwNNVrC6VQJ5NMPoRy5F8//iQ8gTi1sv
	gPsI5eu36WMHcSy0GHLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ir-00000004lvP-0BAx;
	Mon, 30 Nov 2026 13:47:13 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iM-00000004lbh-3ajS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:46 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-491846221ffso9258830f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 05:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046401; x=1796651201; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
        b=Wk9Ko46syR2niMHLWER1NPLjSmrUw3VGXzIIe52xv2KYHDM0OMyC80VolTogfoo8VL
         SFAveFZqZqVi0N4BzdyclHK6SVwn8jQ0F6Hlf3g1CB6tls01BO8IzYMrzmgHzh8l7e3Y
         xK3zft0YLudReTGMGnuBR76wu7+X8o4VX4fHNasPUVJvCVxD/XH9oDTwF7j/uGVQZEzQ
         NHJDcTgxqUOBTfQt/VOHOMb4OTgCS7Co17ABDXgNVSSKgWLJ6uezv8cvYgJuFp34HFzY
         zo/JXpmtOX9/d/7XzuJC1oNv/Yju/Iam5EJFKAMtqs0to/6qf7XpVJN6m4LuwQ1PVHoM
         lTTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046401; x=1796651201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
        b=RiF4wUVoeu8Fy+8pKO8xBTLJNeAylrtDXcbbMecPPl8KARGGm0VcVPOTyBoXLYdsMW
         s3vYDDoBgBmTlXpQvcKIjArZ0WpdUS0XOnNARMfo9RfFCkEbSo6IslwyUyAOdAhGLT1e
         iDEj7pxYZyhAxyktbSFjGUqGKHvXTbVGlwSM2ORtlAqM9ylk5o+Lfb0XpZcsacr+OKF2
         OS1BGzmFBzOsW8Debgz2IuXCSx053zP8KWSPr6lrnpda1YpbFL74HSHrPgnACB2xLwYk
         cmwx2Q6wdhUttAG5q1RpdOOfW4nz2lnjegQt2X6rmXo9W7/p4isiuvO0q1Fx/ogNwKYG
         EZrA==
X-Forwarded-Encrypted: i=1; AL+hErHwwQXJ1PX+K9GTy65s06oiy8WtCVx/Vut8KgVoIP/ZJApKQH0NBWBTifX5nOD/t1livbZIenO4Mbo7dsttuP7Q@lists.infradead.org
X-Gm-Message-State: APuU4Z9uCAbExKLM1YLj7C63kWz2prz3+2QW8NUbiSJbiv7C5FSsNZBY
	13xMOhD/ckDEr35vULIFeLh0fYhPgsnbchj5OmV1DhjNQHcXYs4uQzuV
X-Gm-Gg: AZFdTZds83cDuUzYG65BKgRvwwnPSHgjinfF0fGDFr9vrPTwYX2CPsIO/iHKgKnpcS+
	dj7nWjAqT2HAQDOSehmgVEdgYG4nwcCQ2obsv4GLo+kGQy1L5b+nBq/yxPeZUWuMNvo6ZXP3TPw
	l4IoyJE/tQprL811DRA+3XipyiSueQJh5lYiR37sG/r3CY/m2z5TRaw/SDpBfaGU5VVnPvnS5mb
	0qTCVyEsyy+lwSYFv7VK63dsXnVE4LWQN2KHCyP5BtYYpPUQVpsS8cS4hvutqaDgIxgkFdroTaJ
	4n2h2VoEo4AvAku9EYne0FdUXt3s+jHqiJzhbKEL3UyXqGtCU3MCEjzfipB/TCaQWmkTFeUlsff
	ivaWCTx9PZ2nz6tOsI1oqQQtlbLcAxmMxO91G7f9UoJS0Fs/2CjOI3NLDmoASZAFHfThD8nQjND
	tBA+pLZkP2GWsmb04/+DlyOnOdmRnWO33PyEQ9XDHaKuJNCpjRYF7LXdvKZ1QzaVz2IkhAom4OE
	yV41dQ/QQqOU+G+yQjtgL5DeubooCkF+gEyrxgyy3a5qgzCP6bQY5C6LuSqQ1tahHygCC0nYva7
	CEJat+pRI6JejBl28cBP74ql9EL8g7EU62PyGQ==
X-Received: by 2002:a05:6000:2313:b0:490:50c1:f359 with SMTP id ffacd0b85a97d-4abb4d70071mr67707506f8f.39.1796046401129;
        Mon, 30 Nov 2026 05:46:41 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:40 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:18 +0000
Subject: [PATCH v4 04/12] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
 Halliday HS PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-4-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=vc+yCVm63yJiTEyLJCU/ghFkRJa2TidHkMEEWzw/3Gc=;
 b=gWwu75RZh5tSMl+LYVXf2TolDngGBrpAoHM/xsVJ48w29n5sjrD73YTwLIcKgcOqmjyH7MKQX
 QbDOtEB2EWbA0hESSqCpNj6Bc8a89ixeBkxzWBxGFhFJRa9aDL0kdOb
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054643_770823_E5C93C49 
X-CRM114-Status: GOOD (  10.66  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Synopsys femto USB high-speed PHY on the Qualcomm Halliday
SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
index 661759b25064..8ff1db4a1d79 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -22,6 +22,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.55.0


