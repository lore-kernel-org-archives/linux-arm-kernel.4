Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28DD2606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rLMi3ERM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hm+zyRQ6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=; b=rLMi3ERM0FrvAH
	FGj4zkwXvkZmwrZOFfklPIhMGFlWuP2QwYBrF2s76awwGI/wvC9fkvokzTlk3I6+mzfdGIFSHu/5S
	nHBdUNDQK+3uC2Zkll0fB2wOMokFMpNror94SBNnNu9xgy4E7EM/zpR85a6Y2x5FaZlAV4WWlMi0O
	IT3KG2WKZxcYnx9bMUvdwbuFptS3KGX4rGUZq9qaaPnl14Pd8rHhpxr5pYySLkTQK5sKoxEwViJNG
	P9rW76PLheToSA4Lu/96RkHAOsddYwUttJWwN7p+TE7a3f0k1g7g+o+XUNtsBBK6PmBrk51wSyYnd
	AtkXPE7jPUkvi5MgSsJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ix-00000004m4S-20JF;
	Mon, 30 Nov 2026 13:47:19 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ie-00000004lmf-16DA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:47:02 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so5793273a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 05:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046418; x=1796651218; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=hm+zyRQ609VdPGPhoyMIoWv81FeQUSOIXZG8Ykc1PwX8rEvmpM6IiApFE1ab9mMzhb
         W57wuvG6/EIm2u8aNP73gml/ZJOpPGI0cifpj5c7BAPfZdaFMlT/KU0Dy23wmdyDTcnq
         xc+TKlpPGF2bc2hMNNKp8TrJ+lk/1XnKo6G2vSoeK+nZ+xlHxGsMFPKxFy6q9LBfK+yR
         PPKvtD7DG6XyjfIwuzubU3x+xXQzcs1LFkvnMmiy1x/aXde5lBCxxyq8BKZbS7pbXDar
         daM3KOCUjXh58G0sPEoqQyoBdp9r3GrV8CUck4hfFiMh2aYCK9a+WcIZnJujzKRBocCp
         Sf5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046418; x=1796651218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=lNP18b255BkF+zRYoAaIp540sEOoqUpssiGi1uW0n6i1kcS2qzQHalqZ3o+bQY3Uh0
         bZv/J1Oae0oDW5gnX8zXSnGG36Pql+v/cTGZeQbwpCJ92bJajX5FWfPRqqvq2FyuqQXh
         y31wav7Cn3mUEIhtDNlcFt5OphcML25kkiaJIi/Z5i4Z+BKstpFumHX1NN5jlJbhNbEL
         5iWEyYwd+uXJOtKhfdLWA8RNSgqPKb4dPNJD6Q5oPRcv8J1QX0KYuq4w+9nurAXhBm+s
         cCeK6D/wyb3xZ4L+0Zgay+pSU8DIB3AbiGbyT2TcdnbzdU6n/ADgyLXwhEMj7m+qvtcl
         s6yg==
X-Forwarded-Encrypted: i=1; AL+hErHVe5HcEerMQl14kDrRCzHKrpqR1uAFs9DrUr0ETulq/PpGzRQssHM2Od1+5tBz3ImXLuKLEyo06j6382VNy2HM@lists.infradead.org
X-Gm-Message-State: APuU4Z89H4fqJ3k2AwhObJJG9Gd04j7H+zYSR7tJaTbHzrUePzgTburG
	5bK71lZC6ExVxV0e8TorS3NU3jNLZVZBklTsEpnJfhzCX30N7hcJABVF
X-Gm-Gg: AZFdTZcx00xH8ybRo7MY3yNqAr9y4EvMcJk4ldGLf1bGpdJk6H/csCeUbqWIkzJh4T5
	DiH3R0J7O7uqpY+pAcys0XjrC4MCC+cjYk1N/f43qawmuROr2qiIeUrIRH2XYpaqtRRpgy3KKrI
	xBUuydAqe7EmoK3lZs6TTH5ofhGQE5DazxdsXQP0N1xISOW349pIx5V7aaZY+cQGaRPz3dK+Q4i
	hphn8G7t8P+RUEiKsKy0uBHgzOXQhCV65RLWNiWoLXxHC81gk4aE1KD8yNddo7sXe1CEFfBnlCu
	aScUOLaJXcAUlGpDXk5Hw5msx2dMj2WBwmbZ6Vo7mGkiPne/UgWJPlCNuaiA7KVyfUV+ftoZBoa
	nCXLbuImArLmwUVQrViU1YTw/CSKXBm+qtmn1WoTlK5frONqFZBwSTllyly0GglXHVdjxe3ZiTO
	4BS2gbvtp2RHeAQEQBRPcmSZ3pZxaaN6tYlBR/yz5KhxyBC8WIvzuaGZbj/LLZXZMX289PR9fCK
	wOgqarAKn9HsWdy0hC8qWZyfK4VHCWO99eykCHBdpbeiHW++rh4G1x6aDFkuu0dxhpZey+jUmmI
	w2o5u0HpvgxT9oRy64bhTmAjBirjMrFNwjanuw==
X-Received: by 2002:a17:907:3f0d:b0:c52:11d5:d528 with SMTP id a640c23a62f3a-c5211d5d579mr200141966b.39.1796046418277;
        Mon, 30 Nov 2026 05:46:58 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:57 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:22 +0000
Subject: [PATCH v4 08/12] dt-bindings: firmware: qcom,scm: Document
 Halliday SCM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-8-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1106;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=OQO+LwEeY64jVYcmV4r5bBUUpcSQt6/n4JPVT4Z/sxw=;
 b=2dGOjP0yAnzCub1ul+PEcSVj/RAuvhsNHgVT/nZ7U3g4RAybqURd/nrxS9VgkdglP8rSiT6GB
 gmycYrHLYBMBIxoo0dLXlqAPcAvCVVHmbSKc/duSNRZ5ggmiyPJeRPs
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054700_322074_B06C22FD 
X-CRM114-Status: GOOD (  10.97  )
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

Document the SCM on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54b00..fb3da66443ed 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -25,6 +25,7 @@ properties:
           - qcom,scm-apq8084
           - qcom,scm-eliza
           - qcom,scm-glymur
+          - qcom,scm-halliday
           - qcom,scm-hawi
           - qcom,scm-ipq4019
           - qcom,scm-ipq5018
@@ -225,6 +226,7 @@ allOf:
             contains:
               enum:
                 - qcom,scm-eliza
+                - qcom,scm-halliday
                 - qcom,scm-hawi
                 - qcom,scm-kaanapali
                 - qcom,scm-maili

-- 
2.55.0


