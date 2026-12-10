Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972E9606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VamhOkJb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RwcCl2gp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=; b=VamhOkJbKMVHDM
	5jebS2HYUGLybAnoLTX4EKuSYhiT5dIxBrkCuPondtNxy1SVsOqQeNugtIjk7zsQhj9RGRGXZMYRJ
	nX+2uzvsTNMzXt2aqFi3lhlPBRylUH6jeGGUHDeV88uadnaiCd0LdkjH6ohEuzIcZOAoIfmZZJvIf
	lmeLgL542xR32jFM5KDFe3LhMpSnBJJddlDMtw+KyN/T5pwhgbbDsjLL7X3rKeV1pkkP4/jwekH8W
	lbam+GR3exndK93D93ovmIuJFZ4bU6k3esiMQpI7I6nN8suV+GRLxvl50goRAKY0m011Qzsc+mW1e
	j0fBjKpiMbOFjfvVHyQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1k-0000000FTAx-1Whc;
	Thu, 10 Dec 2026 14:21:44 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1b-0000000FSwU-0BzZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:37 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso4147935e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912493; x=1797517293; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=RwcCl2gpvuPVlCRgpz/3gJ2+Qpnb3ab0ldj63ppv/TLfzP4eRIr1TUrzLZvkvVlHc0
         BjQlgnw4GJqDgdX/ODmSbA3Dnj62SX+bpKyZDTENvtEiGWIbtfTO4BwzWEd+xKQKcFFK
         d0+GPLQKK9fm3zC6Nv3BdlMp0/xi6Y8K/tQlseu3mnjCXyyYQ1NBtVXD3DF2jIUU5MAy
         oOU33obPw21WgIOiUq3JMqZahvc0djQJiUqYHYU0tATZBatbymRt/woqvmusdM2Lg0Eq
         jCnhns2Rz4tzzHzegNZUhJYeIWhmQjouUF0qDcRvddvsUCgf49hRKHkv281IT7fzIRCS
         wEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912493; x=1797517293;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=IN8aza0M/U7jImADTETCHiDrxXw8p8Ekrh+PwNApoRyd3wGZEjRxxt7bCh/MxH5zR+
         uVBZGePrMZ+lBcxtByooWUcgrnFE2XYkn97xu7Av8Th5/7QCRfj916HzTF0AJahH7hFW
         a7cXhVfGfzcWDs12iGSpehebMd1hEmdh5AAxlcRUSrMCx88ibt9fYPges5wBIeRPBUjT
         IIyoyvdZPAnNBYvrDzjTpJXrErZJ/z/HtzBx2D03NXFRdihPkoCr5Gyc/RgPgvFBJDkC
         oKa4hBMWhUk9uqY1iebxI2Wip6c+5rdx6KMCas3O8xSoJEe+HPjJaJWWzcY2P374zJ5n
         /1ow==
X-Forwarded-Encrypted: i=1; AL+hErHw6Jdte6JXlmkafHeaMRk346YIJMujNPRKf+vYwo94ULfHx8CPcdq4IXVswF3thYWevyBhdYqYOXNtPYFkR5S2@lists.infradead.org
X-Gm-Message-State: APuU4Z/e23lWkd6CNKtD6bGkN2t3AYoCgCrhH4cyCg6nUeDuhu+JO4oO
	nHNxmvCbbKZJsxECazZl7ZsQyY3qVkLXzr6H7qQ9/Ps5w2U52s8z793X
X-Gm-Gg: AZFdTZfQUkGaqBkJnWoGGsSBgoaeHQSKdTYmgmfFMtUHtCRlHvVZ95HjHQF+iIeK/0i
	kdB2NubXsgt+bsHNas8d0h4pTTzs63uHQVdVHVOd7J6MPh7rrRqdQJV3J4Ndn2rjtJGVesa45mb
	h2HouNRh2neXAW6sZ+FuGMd7nT/KqII/yyfLPn3GTinkpdmu2Cw7MmQ7cAFdvgW2obasQ+pO081
	umB89cEeedMQW/yN7zDF7Ujnn7fL2vG6oXKSYPkytNe6/i9tAtUXfOmXcoUS9IvA5jltEp55tZN
	ANSfzNnhaQaysof28el8gOEyo6ri/NiCXxYFzyJh7qcWk6DqEELrNpFQeibMNonw2eydrfFmbNV
	fMhtPQ072vvKbOAzXLHuraiexsyK5sm3cJ2bOjRIGmKjSaUKkyXjdHOdaDh/hMzfVB2otl0IucV
	V9JX9Z1IYrUHoU/PqIk+Oa4g+DdI0kOJ/9/HyOXfjxxxPLnULW/tw4z27lJnQtouPyEbafdMwlF
	y6BY7gRcLrfwHuHI/ovCyqztsKhY0jXSypTQ/g23M/K4gAmzgS+xWLQVnHCXB5K9OMBjl5TC1SZ
	yVdpukmu2jogwCehwluhB66uJ1YtS3PEy90iTN2TGR9viSmuWUq0tI28xX68TzkFfEFdqvh3br2
	/
X-Received: by 2002:a05:600c:3b83:b0:4bc:1f4e:ba0c with SMTP id 5b1f17b1804b1-4bc1f4ebccdmr30694645e9.12.1796912493325;
        Thu, 10 Dec 2026 06:21:33 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:32 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:45 +0000
Subject: [PATCH v5 05/10] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-halliday-dts-v5-5-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=m1sk2hA+3Nxq6t+0dlLFRrQWhQuwxbCLoMu+SE1/ne0=;
 b=TZtxs0l5jlX/tdV3NkOSVg5cQIp+kbW+dRZwweqy730O0zsLzCsOm4II9vimNB+bVfDYD7VQZ
 IMhKSOjAvzICYluZ190nux/I9bIGUYCpPjlzbR8VFLRxVQD+1RaebNb
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062135_131898_5D3D8099 
X-CRM114-Status: UNSURE (   9.65  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.56.1


