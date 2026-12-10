Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0616660A2624
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WCa4mzaR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJkWqzce
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=; b=WCa4mzaRf9BpKp
	cJpC57uhE4OiXXnfu59B0tajFXqBE3r785FbI+j0+gKjBWOVHhtBQT0LR8KDMwGfsOd8fCYMIzonK
	aGjO+DwyySzQImNZZ2bNVGX/RxOWY7HCZyV/GPlJJJmyeEQHdYDxIqqiXo99rWhPq0Vs7Uxag1Wsk
	+Xzu00MJ7z9v2InQ8skT4/+kNN4tejp1FXaBrU+hOm3Hmo8X1Gg9vasKsODqsLiRXFuozfpp0YZCL
	2uEiIPEsIb/+xVIrlmsUCRuD00phTX6Q0slmBDhW4enZlp+iLG5cuRguvZzFHcYnxpo5AZ9SvsCDU
	z1gCByY/tmJQv6mp5r/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1a-0000000FSwv-37gU;
	Thu, 10 Dec 2026 14:21:34 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1U-0000000FSoM-2x87
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:30 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so19221345e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912486; x=1797517286; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=lJkWqzceRGXvieNC/zwrR+gezZlVX2GMjzkjK1N/Fri9Abi+eG4RpKbUSJXfiaAbEj
         p4yEFRvKTmSCLTJkp9McPF7f9k8/VJjqAIEYpgquhO+zMGnOJ4aK78sUW/V0SxiQpwbe
         MQJG8e84+BdRb9g8m1In09gbqX54HHXuPjJgQ3fbgxTiedZAWJDAn31hf/VV3kfXW8jM
         BN6ccEl1AQJrwmlsAQJkLp+YF3nUEuKXNDHYNActwds2Ls46gLXYAXcjflrgkDbh8EZg
         9DczW5M7AYoPdth1xUJbh0en8KjvNMDnz8f6uj+o1q90trRUpXgQXdE8PCeyOwJonoQl
         RPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912486; x=1797517286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=07XIB9dZNDquDCBxfid2c/9R5GLDTtmLeQUPsSsNoP9M/kwWgRMDfaD5zJUjeOWDnU
         OLn5GtsNuSOi7cHKk/8m88p/DpCPCLtc15zWTjxRoy2mTWr2qWwzIG896SmRKOrEbcub
         hhItGvPoFO6IRyV6UI3W6gE+BZgqOWkiZ91Y8bQmf78QyrbU9N4JBxpNBLgKH4txqbs+
         R11qgvoCfnC/FznO/+L2nIiE2okVdwpDG3h7at1OrRTKjbUWhnZjEj/Rlyw2heFrGcZX
         cGITWQpmKgOasqDgaQIUPl9662ZVBRHRiptE3AaWIy2NoDuyoC5wh0s2fFaegEzLGJNs
         /ZFQ==
X-Forwarded-Encrypted: i=1; AL+hErF7tPSINLW0uzBQqKj9hiywdJPY5WpMtyW/c3qD7ckaCuU/etitm0a9dpkByVxAY7xSoZtaIOeVQGRdjOI3GTHq@lists.infradead.org
X-Gm-Message-State: APuU4Z+fL2zbyNG4pihyIyL0z/I3rUof+/hAcxsenj1DjEgjCexHOHzN
	ySv2NHs2Ots19wxA7LFGni7BePsuhHYY+/xilUnpK4iR2wgCCXRCoFqA
X-Gm-Gg: AZFdTZdA00AQEwzxqwvRXZaX/IbmKxApvS53BJjXAip5+q4VB1p3NcElBcoijkq+yes
	A7U9NggT3GjhMjM5V7Xw6iUgJu6V/wxTm2nuFM6wWVxQ8h3jN6aQ0yAZ0t9hkMj+SGz1l2+4KyC
	4jsRpIjwmI3q+0UV6K4T0K2BcmMRkCzbd2jjBH0p3GM0NqF+JvciMSi6kVaeaFZsxhL6GkTvxja
	HdAWroHqOGh3UfJBMdmiRT8in0mw71ddcveUoHwYuY0hAdHAfY7Z6mpEVEbF5u7t0H/6e6wmHN9
	+LXqnw1og/BG69YlwYHvnDBLqL4oLEtqQlW7sTHJy/SKJSoHcaN9fx6O+6BKgezFnY8Gkr9Vv4N
	XCMD+eGJiCb0MmhaWSGoL+S4mmQV7cBj3sw4+xUnvR6aPM9CwAWsasRoEQAlKX3bZQpf6X9PrX8
	FGBLWfvY/l339SeUeWZl2WaCFXAxz9EfJDD0rcd7OsT4BNCGJp7lGGY9QjGFnXlRoY3gGPa0q/k
	hJX//V6kIHY8Mkta4hXXkYarRi2WNNnvU7gyI0W7+8NcOoGnkqsFVB0MlL6mmTALk8WFeS8+5Ct
	6ySkwu+CMrX0V0Vu7JW7O2CsjAffFY6nVH1R1Z3vYozir+BUz27K98OKSnN5+GklHfOvRox2atb
	g
X-Received: by 2002:a05:600c:3e14:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc0ed34192mr105093825e9.32.1796912486172;
        Thu, 10 Dec 2026 06:21:26 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:25 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:43 +0000
Subject: [PATCH v5 03/10] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-halliday-dts-v5-3-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=T6Bx+QgCplBIk44s1jvyUqq7jPtQUkU1NFN4lnle33E=;
 b=O1gySPIwtLowUedpMEFlN/aH6fNi3Ep9NiN3pyQC847Hdb5s/0i79f3A+vAMrS48nZIf50QtX
 D/TPyVjuUQ2C9PoFYD8K98j4zJ9BOaedvF9nhGpbDPZGFIw8qjycwaE
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062128_784665_A594968E 
X-CRM114-Status: UNSURE (   8.95  )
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

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c585..1aa7a35ee226 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
+          - qcom,halliday-dwc3
           - qcom,hawi-dwc3
           - qcom,ipq4019-dwc3
           - qcom,ipq5018-dwc3
@@ -210,6 +211,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -573,6 +575,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.56.1


