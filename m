Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B09606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d5kEe2EW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQbZSNyZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NfEycvGb3Oj/+3JYIoIBAQcwxzSHzewS+HiPXDQHQyY=; b=d5kEe2EW+AlsV5TkoJIqwpTud4
	EVRjUylQ4veMrjNSc/ord1w3sVKR+disWnJBsdOyWWxEp/KIBzq8cuvn19EScuVkAU0RziIme2+EV
	kzC6BFduO0DGqdB3iHbh5aLybPB6cA7h/d/2Yi92zrt3ZDbHYir2RgJg/wEI5KOdU4M10wQEB+Qxx
	u3qzNb1ozpsEGoUMPyLkqRWRC2Wl3GSpWSMct1/0qG6umXjXH9uVBTjF1CwadScYKmKFH0ihoP0ND
	q6pwBWozmhyXyUe7S9+emiQnVtiqrDYsb+mrMpRHsBM4y/UJ3VBgkyNrHgdNUdrOBtnmLABXYDFqw
	BcP2Ww1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaymz-00000009nJs-487i;
	Tue, 08 Dec 2026 17:15:43 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaymZ-00000009nFt-2WYq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:15:25 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-3874cf7625cso6099062eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750115; x=1797354915; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NfEycvGb3Oj/+3JYIoIBAQcwxzSHzewS+HiPXDQHQyY=;
        b=FQbZSNyZ37YZjTPTsR/2cidDIkIYLLRHHvuQXhDZHImmXkoRIuj7kFZFhynRvd1dvA
         /R0t0cmnqKMEtF1mcy9EKP7Qq0Rkts51ZmyCx6V2QxJt/f/4SWiJ40IVfDNpuhaN0FWJ
         h7ZnaxIiH6TbVi2A5+wxxRwDTyimytS+YoGuSy8OakLSauvYhYPrUP+33FBU+Fc5uhqr
         WjDORSq07AZFGM65k22zLxU86xkBMoPEOr6bCsIm1Rw86ItOkGafHzkF/DagPADl2nFW
         ULuwMoLubJdh0puJDCjpRFt7nVgOCKRdz8sjOwc9qkLHpybWOmnVI56YoZ6Yc1oYUg5X
         M5lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750115; x=1797354915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NfEycvGb3Oj/+3JYIoIBAQcwxzSHzewS+HiPXDQHQyY=;
        b=E1ivRRA3gHIfXgeGagu1i9j09RVmolAEZxLTIQyH994yo+DUhWBWRhaviWaMSLDF3/
         zyMVSS1X2c1NiZtq83NDA24EdrP81lbDFtunsqvicTPkjvD3utFu+0SQ696B9DwJTF+l
         bUfOJnM58zIlvLi5FGfztzv2baXTV/eaasf6dFgvjBF5FgExQLxRqmzG7FjdcqWqf278
         xY2KEf3xYKDDBDJEDhdgGe8a1Iw3AXJ8u7ezqaDe43CtjXePjSnWVRcNWfHZaIKeVMBj
         GGVYAW60F/Ea8wLLyUOZrXDGMqnAzy81IofMpbLZqp/5jXhI0sdeV8d1T06VSkH5leC5
         yGkQ==
X-Forwarded-Encrypted: i=1; AL+hErGic26yUfhBg8GrWJbN60fz5M/feqgI8WaEB2WTlQWXLCwN4jtEPrxMkQNFj5sFlNT9YlUrfVOuVTsqYyR/jCwD@lists.infradead.org
X-Gm-Message-State: AB4q+uHQKAZAR9QGhVuuV+sEG7hjHzf9BaDTyuAr4P065JiOM82vGB9+
	BpC0FlRmD3ijSGMGoBADSO9lD0i+CKZDFCDlYgpu21/PuCR4jqEjKZf+0ZCtZ9+R
X-Gm-Gg: AZFdTZdmaER1rGkJh9T/8bbLVZcgR0+4q24/UYXpOi9eC5Y+yvvFn4HhZtki8AjJqbB
	gp/xQUp3tZrq6mqUAvS0CJM9dU2T6SymVWXE5px5QK0qPn0WKwu9zSnjN1OuZME8QUjtrZLSaBK
	qQfe/bxEOtymJeAlhhMLTva7f0ZFX+JvbIrSgiKgQLkRJJeenr6IXth9UDzy4c1MaKgtQmk37/r
	Kb1OI7EfDGLNoxd9VH/PEP5uc9ImQ2VwEEHg/4pBS2PeGWVd2XTRPHCR9nmv+9Wmn8pB46TNT7m
	0Vd+9cSyXmpJOHAGY/GehJXaZLji9X75NQ5Xu+PtXiu9fXT2kpjBuoqAwjEfE0V1j0SJBBSbJgu
	1XI4Z6Iq/rjpxdD3ZVoiUJDChuDZvEv0CzeymF4OSzo0ntznxp7KSuRMfZZs9wZCZAPweNN/7tY
	zcVelLPcB8sUyxqE3syGcfH39RjM4txogco9BlB/ENkodrCCn1vzG1EPt+yK2oMmGt3Y/negwZB
	GFvdKwBorJEUWINn8ogfFwZHuSQPalVPvjGqAtlyNN6EgYv150mvb6excU7KLgPJZaT6Q4t4CLB
	E7o4J5/u0q3h9HWNqls/tW0JxpKNAwl99HjhtwhaYM9rvBeEa4Ss1NSGxCEnU2oG4bUWaX3Zg6A
	=
X-Received: by 2002:a05:7301:905:b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-389bc59de69mr104199eec.23.1796750114281;
        Tue, 08 Dec 2026 09:15:14 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm55130351eec.26.2026.12.08.09.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:15:13 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Fabio Estevam <festevam@nabladev.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] ARM: dts: rockchip: rv1103b: Add the virtual and hypervisor timer interrupts
Date: Tue,  8 Dec 2026 17:15:10 +0000
Message-ID: <20261208171510.1282508-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_091523_711584_FBA88950 
X-CRM114-Status: GOOD (  13.42  )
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

The arch timer node lists only the secure and non-secure physical timer
interrupts. Without the virtual one, a 32-bit kernel that isn't in hyp
mode falls back to the secure physical timer, so its clocksource reads
CNTPCT while the vDSO reads CNTVCT. The boot firmware leaves CNTVOFF
nonzero: on an RV1106B EVB2, user space's clock ran 110.46 s ahead of
the kernel's, and came back 110 s off each time ntpd stepped the
kernel's clock.

List all four interrupts, as the binding orders them and the other
Cortex-A7 Rockchip SoCs do. The kernel then takes the virtual timer
("cp15 timer running at 24.00MHz (virt)"), kernel and vDSO read the
same counter, and ntpd's offset on the same board is 2.8 ms.

Fixes: b4dc241c68f5 ("ARM: dts: rockchip: Add support for RV1103B")
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
The same fix for the RV1106 is in the v4 of its dtsi series:
https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com

 arch/arm/boot/dts/rockchip/rv1103b.dtsi | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/rockchip/rv1103b.dtsi b/arch/arm/boot/dts/rockchip/rv1103b.dtsi
index 39f78e073..0408f9f65 100644
--- a/arch/arm/boot/dts/rockchip/rv1103b.dtsi
+++ b/arch/arm/boot/dts/rockchip/rv1103b.dtsi
@@ -40,7 +40,9 @@ timer {
 		compatible = "arm,armv7-timer";
 		clock-frequency = <24000000>;
 		interrupts = <GIC_PPI 13 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>,
-			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>;
+			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>,
+			     <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>,
+			     <GIC_PPI 10 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>;
 	};
 
 	xin24m: oscillator-24m {

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1


