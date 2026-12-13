Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7087606A681
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SglrVCm3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzcr5lVz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=; b=SglrVCm3QcgXlj
	bie4scmQ3uZSn9UBN+MVoy/cLMzVAoDckIemY2RcEe3itJ7VWvPTtGMTFgH9cD6rfnbfbipoiv8du
	mcBcwK4VMXuMlQOakp1fn0qSXKDSYVzMtRxSFHZt20juTJ9pR0xvOI86jnyxXiROsIIER8vSNINih
	lw9XKSOrL5J/I0uYr6kFCJlRTBFb1zqRK8aPz1RxlZyYGlcqr9+f/CNYe8AA8MUouu0fvriMkdMM+
	tr53ZJqzjaGkE9mMyYaKJ9jJ9Bz/RqtUPPPxzz+zBHIThGgM4wX0w1RYpvT8v3hJtsyaFnTj50WBm
	jKZMeBy1P9fpEt6TZpCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqZ-00000004iyJ-2q8u;
	Sun, 13 Dec 2026 11:34:31 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqS-00000004iuq-3Gir
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:25 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c5235be7be9so314079066b.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161663; x=1797766463; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=hzcr5lVzeP2P9DBOlvaGdo8rDukN/0Mu3X2Ic4jIZtl8mZ+AKO9Xi3/uRMk7d92DZb
         qU3reB/+wr41IM42b36e+k2vjT8uQJDkipCIp9RjuHfsf+PcWIQzhIXn2P3+FoYr4Atz
         pKIs94nowuzuf4JLMS9tJE+e5HpmHRdReDZ80L7icmB+8+eaofVX+8YgPdBykVhJzPeg
         hQCd+yFDlh3zisJuWX5dw2XGWfRkLFcnTG2Io9bunyrGeyfmLbp2oVJD/qxYGdjsyULk
         LJMiaHVnXqfKUi8168M//RwJ4jWiKSLe0rwXXsCFvwHKZlM20f386rRLFBXOYSLkETLE
         X/iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161663; x=1797766463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=LlVMXK7kG0uqoYDyqF2SHcRERAvD3c07D5runPY1YW02Y5jYyvCmyrUjE+JOVm+WRJ
         p0DqYKUW1XeIqjQeMNtV7x/UOH3+coasG6h4KKVsL1IHrjpRmOs1Z12HylDq1VvIeXg5
         szNXtt/pp7fWOJWmXuPXwJox1Uk/F2zdABq2I5t5ThBypiFgcKIh7q6efpIRCE/vunqZ
         M2uw0YEGusWoxmQK3oah7a49+SWKrWx+xp3bGYtnwkdsjQ2tHOvJPI39Ek1BsmpbNwjf
         lu/ar/boH2REma2MK3zhr84P+nxnnI8P/RPBGh8w10BY7vLPWPSuJb/Sq1wdGKkicGem
         yArg==
X-Forwarded-Encrypted: i=1; AL+hErF3Wb1OhuXbfFKnVI/Xfxv2hLJm32gE0VhqnBeH4PlpL3ajGNcZB5k2Abu6ZPoMqJRfHMWHvv2O85qIk4u//6Qt@lists.infradead.org
X-Gm-Message-State: APuU4Z+pPHgKr3jgyS6UV8klvBsqSsWbQeAHND6Qd460iuUs+mNX8Apt
	VtED8uI1NbHegY3dajgWPpGGlxR+JCrF4k1l32kkVCKl67vaY3axYmQM
X-Gm-Gg: AZFdTZd4i2Fc1nbiheNlmbI+al619AWvMYlH1gBjjXrLMES7nw4DnPeU/P11zNYj8gr
	x8oTGtv4nRO4F6vZ9iIFWvqWXfw3ztt/hoKXZkJlfrbC96bJHb/hiDq99Yiyi34WKX68Zncu+RV
	/A9nPEUYwcgaoYO52gN2PJkVpcrme5FngVMxi0IhqgnO3RBP81pv2rYPWwuG7K8vfMdBA2e1NUA
	lcqSUEmRttf1eG+lFZ5h5cqIEQFYHrKlYm+Hhr4yLvtA+cilCLFNOrf9kPVUTpP/OX/ova1kQJB
	ufL1z5F2nlzDy3uGBBeha/e2RXZNxqCCU4RMHqHkgVum+T46AozcWsmOMOJfW10BHho0LtJ0W/5
	ESenKhraivOI5q6j5hk7wubY/2nlpBSvW2vCKFN0n0anmEtEEPuRu00CGO+F8FpuLiZhhThgKXR
	hZSOrW3nluZdc1BpeLbTmeV8PiTVcs66O2BBYhRkw6h+SJItbSO7VJ78uPhXYtcA8UAGOKq9c06
	3FJcUmGmg7pYZkzSTxo+P2WvRClgfRZeBmfDOwbldvN7wlZrK+ldft8FcuDy2uApU0quYXEPZ3q
	/SJOTRfdLjt6mUZo/PjHipdzSKRr0MHh/NKNT4Hw8svR94M=
X-Received: by 2002:a17:907:6611:b0:c55:8a32:26ec with SMTP id a640c23a62f3a-c55eddf01e2mr229392866b.49.1797161662804;
        Sun, 13 Dec 2026 03:34:22 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560180735asm55964766b.63.2026.12.13.03.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:22 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 02/25] dt-bindings: power: brcm,bcm-pmb: Add BCM47622
Date: Sun, 13 Dec 2026 12:33:37 +0100
Message-ID: <20261213113411.2139181-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033424_837953_C6EC6FB5 
X-CRM114-Status: UNSURE (   9.50  )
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

The BCM47622 has a PMB controller with a different access path.
Add its compatible and IDs for the two WLAN power domains.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/power/brcm,bcm-pmb.yaml       | 11 +++++++++++
 include/dt-bindings/soc/bcm-pmb.h                     |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
index f8e7ddbd2705..25bf6dc2631f 100644
--- a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
+++ b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
@@ -16,6 +16,7 @@ properties:
   compatible:
     enum:
       - brcm,bcm4908-pmb
+      - brcm,bcm47622-pmb
       - brcm,bcm63138-pmb
 
   reg:
@@ -34,6 +35,16 @@ required:
   - reg
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-pmb
+    then:
+      properties:
+        big-endian: false
+
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/soc/bcm-pmb.h b/include/dt-bindings/soc/bcm-pmb.h
index 385884468007..dc21b84f89bf 100644
--- a/include/dt-bindings/soc/bcm-pmb.h
+++ b/include/dt-bindings/soc/bcm-pmb.h
@@ -8,5 +8,7 @@
 #define BCM_PMB_PCIE2				0x03
 #define BCM_PMB_HOST_USB			0x04
 #define BCM_PMB_SATA				0x05
+#define BCM_PMB_WLAN0				0x06
+#define BCM_PMB_WLAN1				0x07
 
 #endif
-- 
2.56.1


