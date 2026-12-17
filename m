Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DAD606A338
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hZR9EHe2;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lORZRGOI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1YYZVh6G5TtZZdiIVp7DyU59y1SjPkP2zEjhxfmQvhc=; b=hZR9EHe2Y/sHSB
	YKU3AfJSU7G0c9gXn1dWSSExgGPciNhb+5JaBHkgpKla7n8xjSY9ZAAvfs085xtkeqApfmaxBPJ/V
	ohqnOc5vdYB2wyIOEnVedBEIKP6JufAcjHCzbwyQ9EhPgoNGY/Pw1ND6K3cVfhzwb97HXxVjeXhZY
	D+iqerAiRnNHwOOng1SQ/CHm3BcNEZW6v0fAGL5NRhubyvbU31JUdFUo6JKxCsZwXiZGKLs+ODnjL
	bbH4Nypm/DcZXwixIgNAFjsh1Hzds02qcuCbSZEq4GkqY4OYNrox5XeOptT9qbtRLgLCwGaHCuB46
	s/kEhachqLZ4vS+pMaFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7cC-0000000GBUm-3u3q;
	Thu, 17 Dec 2026 09:17:32 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7c2-0000000GBQv-39YL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:17:24 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so3690745e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499041; x=1798103841; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YYZVh6G5TtZZdiIVp7DyU59y1SjPkP2zEjhxfmQvhc=;
        b=lORZRGOIkJB05K8faqXRjXFAL7257lCRhQLCIDa0za7Jix1TpzVHSxPXJY6KP9FX94
         f4QzEo9ogNf6BrIkUzLuXoX0bhAQ+MHE+zspMYANAYRIbifldZf3PRpoRH1Z3ipvubgK
         Tmmj2/n9hbbvqAgp2yt8E9Myt1zDwwZDfJsM46uqcGbPxUAP3eP4thjhFf+3bro92FG+
         RMremW22dfvqniEAiNIo2sP+a4sCXQ63MFEu2sL9zvwe9KBXljqlsDwdz1ot0ybdEX9W
         aGJA/i9beupfWCLIZjRL3hoMI5kMc9Day5huyGtMOR+MZawU8TWV4yiy/EshHccPydA7
         GH8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499041; x=1798103841;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1YYZVh6G5TtZZdiIVp7DyU59y1SjPkP2zEjhxfmQvhc=;
        b=n3L1+Pd0UsJ0Xd0fhCA/urMJfnW9IFzB1xzPp6sESH/exfaMmBwlBfFmMG+1Jke42n
         mT2TRGS0oCcqWXgUPziQROKnnHxvc4YsJdpZqrVD0V8Rtq5/AN6W1XMxPP2OefzQUf9B
         heEBY2Ilw5SubJf8ZT27cwT7mGkGSf2TevBIPLDwCxm/hkhV5kUvcrNO+kllyR+p525k
         oBR0Q4fscAr5+xf++qO3ef0Sx0gTBb2YIfNeBi8VDbE/s7UqaSRcTUD+LQWtVVixK8vF
         oabhUlvo+BQoTTpGXg6gIHl5C/0hV9QLZhroCYuSXBzq+MxKxBiEdvZfimCd9j1XBNlM
         8zaA==
X-Forwarded-Encrypted: i=1; AL+hErFY6nJA5H9J6fYdfPX25HFz8x2DCgRLhcBpR8Af6pALVATkECw1lTE2op3qIfoS+9ikyEWxs5UgEhsI0pOK6rgY@lists.infradead.org
X-Gm-Message-State: AB4q+uHMk44tVrp6+kIeQsRo6NEEIMQqeUCUki92rCLZhptbCnfGJFUH
	2F0SuLmC67HG8UE6fdTwuacC8dig6Ubd1QoL8nqEahx7YmhIxz4p5S9/JmN42iP/Iyg=
X-Gm-Gg: AZFdTZcxaTaZHM6F95x3CDuTZiXuncW8742pNkR+kibFfQel1bEx4Fv6yKBXdjmZ0OI
	omUFH8bvSxs/lLdFFqc8X4GaTL2dEHbmv+4reApTBO5wYdRqmCwaqhfyP4x+sWtBIb3kv/v1ud1
	2yNAvgC+brzZljKGcnHv4Iq5CBmlMWRlaT8h1/yVznsr09L+RYKwpehcuaiDuSvhZi7y9abe5I8
	aNAKHawA5aK4czX3S20Eqf6HC39XwWrsKQ1aULSJ3dWMUo1Od2xBauIIMfasQfzpGlxtsmtvAkf
	mfnIEXK1eEubeUprsfAcAhUJ/23PYBz/vHMOZMeKc6vVdY99CQuQqA00mdviJPSX4PCdPbnaU5i
	WqD8zIDt8PykGSOrZITCTbgcazfQmEYEcPotZeaPnTWKDt/y9P1feSMHDrXPVhJqa7LuKu3pI5N
	qEhdRtpIfbfHaysrtlmrrOeucXlyDt8PdxMhWANRdJxdwYuWIJYGnOsqc4pBXW5i3my4kWPTTt0
	18edNv70EhfsEbrYbA8AAtguyc0mR9RvG0n7d0nimjPpMMMLXDMC+AWAoQampcUhcE4fy6NMXFi
	3bxW6xhDU+Pph81uqE0wjq7HRv9a0pj6PgiD68EjhRyKPfySc5WMJ0AqmfPl08A=
X-Received: by 2002:a05:600c:1988:b0:4bc:3399:c9ad with SMTP id 5b1f17b1804b1-4bd9e0badfbmr22131705e9.13.1797499040721;
        Thu, 17 Dec 2026 01:17:20 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:20 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Thu, 17 Dec 2026 10:16:23 +0100
Subject: [PATCH v2 2/3] dt-bindings: timer: arm,arch_timer: Allow ARMv7
 timer without interrupt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-2-2e3365a99012@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
In-Reply-To: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
To: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_011722_812830_D144030F 
X-CRM114-Status: GOOD (  13.19  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Qualcomm MDM9607 the architected timer is present in the ARM Cortex-A7
CPU core, but testing shows no corresponding timer interrupt at the GIC.
The vendor software uses the memory-mapped architected timer for
interrupts and does not describe the per-core timer.

The architected timer itself is functional (CNTV_CTL has ISTATUS asserted
when the timer condition triggers) and the system counter remains readable
through CP15 even when timer interrupts are unavailable. This can be used
to measure elapsed time and to generate periodic events for WFE loops.

Allow the standalone arm,armv7-timer compatible to describe this mode when
no interrupts are specified. Keep the existing interrupt requirements for
the other compatible combinations.

Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
My thought to make interrupts optional for arm,armv7-timer instead of a
custom compatible was that the timer itself works as intended, only the
integration in the SoC omits the interrupt. This is somewhat comparable to
a generic I2C touchscreen or sensor without the interrupt line connected
where we need to fall back to polling.

I'm happy to make this conditional to a qcom,mdm9607-armv7-timer compatible
though if you prefer.
---
 Documentation/devicetree/bindings/timer/arm,arch_timer.yaml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
index c65e48a155ab..34364b78fa18 100644
--- a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
+++ b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
@@ -108,6 +108,15 @@ oneOf:
   - required:
       - interrupts-extended
 
+  # Some ARMv7 SoCs (e.g. Qualcomm MDM9607) have a functional architected timer,
+  # but there is no visible interrupt in the GIC. The timer can be only used as
+  # a counter, so the SoC must have another working timer to function properly.
+  - properties:
+      compatible:
+        const: arm,armv7-timer
+      interrupts: false
+      interrupts-extended: false
+
 examples:
   - |
     timer {

-- 
2.54.0


