Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0004606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ImfjGEPq;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=nSDsUMbq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BuEP2G3rbM9F5bGdSaqswjZ7W2FE+PycFE2ntCehBAE=; b=ImfjGEPqFQBDUa6QXg1cgdsYDy
	4ggQGaCSgI0Y9/3SwAw5SWcz4Qw6+cJ2VmpEMgfQKAkU/5UzQoxc21DkQIExSj5+E6bm7ijWGhcC0
	LENNmIOTtCmHguHS7TSbxjvbZw0wGkMWezvj29Iyxw0LS9DmOoBaAGe9caFZ8ODOaDzs3LFpdQdzz
	CXcO1XbhcjLDR9cIzkI0vx+GlHTFpGNPMcRQLxvNk71bCqISYJWJvYEU2cmLWEuit6/ytQI4HorYv
	pQSqg0fyXhRIFv+KWIFKToXbj5O8nvz7tgxwrmBzv60tvetSGLzLWgvckTgz6eXKiuaJR/afod0vt
	gUjTLJWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvYZ-0000000A8zb-3gTx;
	Tue, 22 Dec 2026 08:49:15 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvYW-0000000A8wW-0fuY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:49:15 +0000
Received: from abreu.molgen.mpg.de (g421.RadioFreeInternet.molgen.mpg.de [141.14.13.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id DA61B4C5E4F5A8;
	Tue, 22 Dec 2026 09:48:42 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Sam Protsenko <semen.protsenko@linaro.org>,
	David Virag <virag.david003@gmail.com>
Cc: Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	Sam Protsenko <joe.skb7@gmail.com>,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Menzel <pmenzel@molgen.mpg.de>
Subject: [PATCH] arm64: dts: exynos: exynos7885: Use SPI 16 as ALIVE wakeup interrupt
Date: Tue, 22 Dec 2026 09:48:20 +0100
Message-ID: <20261222084822.92042-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797929323; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=BuEP2G3rbM9F5bGdSaqswjZ7W2FE+PycFE2ntCehBAE=; 
	b=nSDsUMbqi2ZYkyQL4VV9BYEZUObXSjCotDgFLfIrgrJ2bBhYfBXh4rPnKO3AiBIZutvmCpH7g2v2
	Ws93QyXIzPWrdNfA/ib4CfEMlp42rHyCFhjOhxv+tnNpyaS5Dl5LVkWyAVefIj0Mrth5KslgiJs3Kh
	G7I3wQBvFFytQJaecAc6CpY/Ha04z95BudHgs+jp2CHuPY1ow/lwhMNkAxb1btl0dXHpGvY8HogbM6
	gkeU2WwPGXHStnB5vHO0mJRddzGTv7/e2m6rkkxEcoGvMFzWKCq0TcC9q4HXdvqA54NMWz8kFg0S9C
	9PIyLYKqJLffBUtQA9g/fUu4C51/oP+g==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_004912_635141_7FFAF681 
X-CRM114-Status: GOOD (  13.73  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The external interrupts of the ALIVE banks that have no interrupt per
pin, gpa2 and gpq0, share one wakeup interrupt. The device tree gives it
as SPI 130, which is also the interrupt of the DISPAUD pin controller,
but the vendor device tree of the Galaxy Tab A 10.1 (2019, SM-T510) [1],
as also read on the device, has SPI 16:

    $ cd /proc/device-tree/pinctrl@11CB0000/wakeup-interrupt-controller
    $ xxd interrupts  # cells: 0 = GIC_SPI, 0x10 = SPI 16, 0 = type
    00000000: 0000 0000 0000 0010 0000 0000            ............

SPI 16 follows the interrupts of gpa0 (SPI 0 to 7) and gpa1 (SPI 8 to
15), and Exynos5433, Exynos7, Exynos7870 and Exynos8895 use it as well.

With SPI 130, no interrupt of a gpa2 or gpq0 pin arrives. On the SM-T510,
with a board device tree that is not upstream yet, the interrupt of the
S2MPU08 PMIC on gpa2-0 never fired for an RTC alarm; with SPI 16 it
does. No board in the tree uses an interrupt of these banks yet.

The sm-t510-ubuntu project found and fixed the same independently [2].

[1]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/arch/arm64/boot/dts/exynos/dtbo/exynos7885.dts#L648-L653
     "Vendor kernel source, arch/arm64/boot/dts/exynos/dtbo/exynos7885.dts"
    
[2]: https://github.com/chelovechishee/sm-t510-ubuntu/blob/e7c7d61858461500ea708aba72e2315828d6dd55/mainline/patches/0036-arm64-dts-exynos7885-the-ALIVE-wakeup-EINT-mux-is-SP.patch
     "sm-t510-ubuntu, patch 0036"
    
Fixes: 06874015327b ("arm64: dts: exynos: Add initial device tree support for Exynos7885 SoC")
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Developed with Claude Code (claude-opus-5-5): found by the tool while
    testing the S2MPU08 RTC alarm on the SM-T510; the vendor DT value was
    read on the device. Tested on the SM-T510 with board patches that are
    not upstream yet: with SPI 16 the PMIC interrupt (gpa2-0) and the fuel
    gauge interrupt (gpa2-4) arrive; with SPI 130 they never do.

 arch/arm64/boot/dts/exynos/exynos7885.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/exynos/exynos7885.dtsi b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
index 6b994b487107e..33075eb98c99e 100644
--- a/arch/arm64/boot/dts/exynos/exynos7885.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
@@ -273,7 +273,7 @@ wakeup-interrupt-controller {
 				compatible = "samsung,exynos7885-wakeup-eint",
 					     "samsung,exynos7-wakeup-eint";
 				interrupt-parent = <&gic>;
-				interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+				interrupts = <GIC_SPI 16 IRQ_TYPE_LEVEL_HIGH>;
 			};
 		};
 

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.56.1


