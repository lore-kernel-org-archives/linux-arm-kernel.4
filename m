Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3E0606A688
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yz46P34W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iinsbnto;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=apT5a4E6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QpsjrIsfBY7KE9Ea69K1DwC8j7JK8Vt86Vu2S0vJCCo=; b=yz46P34WwQD8bl
	HfigeU+XY9Sl86CPDx9OaJpBu9P5OUeP0eHUvf0jbvHTQCTmnIKSVMSIV67dV3S4TzXVo+81zpS5M
	jqVOd5UEiuJzwOfQZctZNRQSsJYKAuzyyBqSQbFNTkh9P/pbDiqb+bkeyZpS0uJc4xW9RHvbHuI8R
	8WXzbYh9bszE62EMVPQPfXdZdn3fiXgWOY+RUpA+Dw+vES7fW//Cdzt7TyLM2zH/tT+IfB9Y4Lb5f
	t2wdSv4m/Ohsl9o8GRNs7Exq8UTgYggjg6XvvdjRa9biA6Kn1Df49uHCS6A3W9Co74LQ34iXVnPcE
	9LD9GSCIoc9xaGNNYcNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJjQ-0000000CTbd-0K5n;
	Wed, 09 Dec 2026 15:37:24 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJj3-0000000CTK6-2fPA
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 15:37:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=QpsjrIsfBY7KE9Ea69K1DwC8j7JK8Vt86Vu2S0vJCCo=; b=iinsbntohH36CgNIKi415pdUcG
	JgDthrADZmq8DfWjk4PvY2SqZE+A9gQ1Sdo+Q3cGVGI3m2Nunq28GVZMSms6uSzxvm6Ae3lwHcW9B
	KALmkL9iecK2yGNo8Dphngp0qTcVc+PRSx0DCbFlTQuAY0wLEhFVk72viVRg6ZSJheaWtlSTIuaTr
	urLTQtKkxoFBit4OuvaU55jKoQV+0AdmHxK7ac5s6rmbKIn5Wn5yRY4wKs3ZRo9Hf1aH42oe3DHai
	UERFqyJHscOeWT0cTC3Lv4/I2jNSHWBkj77Lp4C3iQ3P8cRgPw+Pihen4/iIouC5A9mNDuVrrxm4s
	NXrRRlBg==;
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJj0-00000000qMq-1L2S
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:37:00 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso7646845e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830616; x=1797435416; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QpsjrIsfBY7KE9Ea69K1DwC8j7JK8Vt86Vu2S0vJCCo=;
        b=apT5a4E6LnJdejTnZ7zPQYRJE/f7z4Eh9bHTrVqcJ+Q6Po3sEda1h5h62OejnFsJkq
         q3ZPUJTzfa8NQueVoaG+jLRBw3JpNxdwDpvorJZbj6uLR32Lnr7BLVLTwTy8g1NnTUZJ
         G51NmugVpSFxtGBOrQ1wVHy78A+p1wzF5+V52Giyb6xBIMb75IQ4exkfu3MDjxzexICb
         gh9iULJkPSJyuKfsG+BpDz/4swjtW2mL1NlCrGVshPpKFOeiFF1mJjamafonW8DKypc8
         6EQ+D3VNtDKFuJyDN/0n/0nExvFdri48GDdzYoZrHmZOdTDEbb7Z1lfS0gzu/Ihk/9k9
         LGTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830616; x=1797435416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QpsjrIsfBY7KE9Ea69K1DwC8j7JK8Vt86Vu2S0vJCCo=;
        b=s8D+QqBCwMpd72oVaRWVXaxbcCLhKEqn9SNZOiptQaHDKyOLgi20VHoYiNeaboKOMl
         f3NMOwESQh2pvVW20F7BM4qoEe1iRexfZPySD+yMBR+AYXF7hFR98/Twhe5djRid2hGp
         p3MmBdOwXTAhgDBxJY1oczspqjzI4z1gWGgpfvtcOrP2xG7JQVZOLCYCRHHtXdeVslz1
         7ZEBGsz0k/4EoBi/lbHm9Bu+dDQRY9qdvQngIpxzIRixTsB9SU2m3+cBvWV8UPtafirp
         GCUuqjqrtG1SkGEqoRPh4RqYbEdZUvY4dMctg5Puce8MAfqPLwdxQ08hYBOJxuZjxUv5
         GOug==
X-Forwarded-Encrypted: i=1; AL+hErHeO2eTaftCZU5aE1i2VKpcBMNjjUf+Ea8HZsq0JzAajMWwe+8unk5gXBXgY+2WZv0OTWUEq1qqIyibeEvEN3Qo@lists.infradead.org
X-Gm-Message-State: APuU4Z8V8x4LbQj0pd2SKREvcwvH23maFogn8ZjNee5VBeXeldU9VE5R
	tdEh+PI1ys3fsSOU0e1eIhglTVXiYaoi9mjVXOu8cjz8bjlhSkQ18Ga6
X-Gm-Gg: AZFdTZc8aFCZzyhmjHSbLktrQ6u/cnGazcg0aKB4KXEb36FJfhbyDSnfNvhlU9+41OB
	OpRJNQvb+jJ+Y/8lOV8C30pkWd6UN0W+llsJEAuNgbmkKJBPtEqDRXyriU0U68HQ4ww3sPEH2Ym
	1k3T1qvD+BwkgtRxMeBQvJNnyDTx6KvHtCKutajDexHmvKmoyYmxyTr3IKzTVAwma441J7el132
	b9Uhcu4KLjcr7bD5/d1QgQv2RJgfrVGXJRgvU/VYFEqqBEF2GkFINXKlmdHQzxweJnLGlEfsJwP
	nE6e7EkXKiwEKgnQ8nz8TS+SEQJHRKVIGXLG9NxSEf+qnVe9gM2P8pg3yV6oc8CMI+GwK4OVQux
	ZqTOEKuo3FxzSnlm3KbVMCmz0f6Uchr8cOIN8begC5AvH+akoR/cqaJBWpRSW1EBWMSR87E2lhr
	c35xktD77Q64h8VTJ+7fPCTHcffwQNQXC4tGkWyFOAqgZsoz4NwAX4roCcxvhdjIP9PsuyJERvf
	7Lh3wFUjKR+gtPFSP3RFFR2wIdA3UlUqgyMT+JxteBh30tIx1mmhlZl3+LdYJ1AAFqHEtqLZgKS
	1D4LSH8/kuRusHBcyscikrMPg+G9G4Jo9VLj0seLUTejXZvJ+eLMIfZE92LJY9R6LgfuQSqRLnm
	ceHzdJQghTJF7si95m7Jq3zi5/mMDhphT5zcwGyZKEVvUXrfRoslqrQSCvtChaOouT+acIcim7J
	LRR4irVXTdyizS
X-Received: by 2002:a05:600c:6385:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bc0ed1cd85mr55649195e9.20.1796830616438;
        Wed, 09 Dec 2026 07:36:56 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:55 -0800 (PST)
From: Peter Robinson <pbrobinson@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>
Subject: [PATCH 7/7] arm64: dts: broadcom: Add Raspberry Pi 500
Date: Wed,  9 Dec 2026 15:36:27 +0000
Message-ID: <20261209153639.727669-8-pbrobinson@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_153658_630518_2F744ED6 
X-CRM114-Status: GOOD (  16.18  )
X-Spam-Score: -0.2 (/)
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

The Raspberry Pi 500/500+ is a model 5B built into a keyboard. There's
two variants that only differ in a few minor ways, the plus variant has
a different keyboard and a NVME drive which is detectable. There are a
few differences to the model 5B.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 arch/arm64/boot/dts/broadcom/Makefile         |  1 +
 .../boot/dts/broadcom/bcm2712-rpi-500.dts     | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcm2712-rpi-500.dts

diff --git a/arch/arm64/boot/dts/broadcom/Makefile b/arch/arm64/boot/dts/broadcom/Makefile
index 01ecfa3041845..65ae2f517c84a 100644
--- a/arch/arm64/boot/dts/broadcom/Makefile
+++ b/arch/arm64/boot/dts/broadcom/Makefile
@@ -8,6 +8,7 @@ dtb-$(CONFIG_ARCH_BCM2835) += bcm2711-rpi-400.dtb \
 			      bcm2711-rpi-cm4-io.dtb \
 			      bcm2712-rpi-5-b.dtb \
 			      bcm2712-d-rpi-5-b.dtb \
+			      bcm2712-rpi-500.dtb \
 			      bcm2837-rpi-2-b.dtb \
 			      bcm2837-rpi-3-a-plus.dtb \
 			      bcm2837-rpi-3-b.dtb \
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-500.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-500.dts
new file mode 100644
index 0000000000000..aaa58961bc2ac
--- /dev/null
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-500.dts
@@ -0,0 +1,22 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * The Raspberry Pi 500 is a Raspberry Pi 5 built into a keyboard and shares
+ * the board description of the Raspberry Pi 5.
+ */
+/dts-v1/;
+
+#include "bcm2712-rpi-5-b.dtsi"
+
+/ {
+	compatible = "raspberrypi,500", "brcm,bcm2712-d0";
+	model = "Raspberry Pi 500";
+};
+
+&power_button {
+	debounce-interval = <0>;
+};
+
+/* There is no fan connector, and nothing is connected to GPIO45 */
+&rp1_pwm1 {
+	status = "disabled";
+};
-- 
2.56.1


