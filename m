Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F55606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 02:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=46e/+X/C;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9u4KMTs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sO6DCMOkusA1T3Yq3QVmdgLV/W8NitYyGUFvjc5Yh1E=; b=46e/+X/CHmMeGO
	FyzNV3I54lUvnlVEz0O60tgFF8856+ICT8LOcMo+sn0I3tRWOA1hb5hrp1CmH6Ci+K4KkaizL4/Nz
	l6JhdQBkmNLqNTYU5A3r7Y3OOiOcSGdTYdqo8d2gYKXw/o8qH1Fa0YdtfMLSQY+zcxes8Xn9K1Iq1
	W/BP2gRvuGKyo60m6UnEV/HI3tRalwyLLwBuTWTJPq3Yu31kulRdPBSr7tin9nbI1OiDHjnbhFu0b
	iQ+qaqfDf9RmQEzh2S+AbIf+jTarivV3FQLkuLo3HMwft3R7CqgOqQWCqMTEQ++TpS3q3SdksFH5B
	2+5i+2WO42sTqB6OMYng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwpw-0000000DH3i-3Qca;
	Thu, 03 Dec 2026 02:46:27 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwpj-0000000DGvs-3deP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 02:46:17 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-3282db206d3so1821169eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 18:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265967; x=1796870767; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sO6DCMOkusA1T3Yq3QVmdgLV/W8NitYyGUFvjc5Yh1E=;
        b=e9u4KMTsecuiR7wPq3SUiqQHcJVrD6U/lDl1h+OveFCN2/2LsrXJG1rh4kAvR6E03w
         SeNd6mlrzyYOnFI6ptfvVA5qFhVYi/KyMjs+GYQI47Po33sQTmxgK2bPIE2OnIS2xr67
         ETRNiC8Q+QRmo5ABkNEWJQWV4Io/48m5IXLJF18+LCkqUoXIbdeC7fK8gtFt1jAtUI9P
         F/Yp5rXGkhmUiYlqVtgdTUyP86AvtmMGnAo9fEtPNLhq9To0608vATW85q674KUDVKDF
         ZI1h2C6rnbrUHdh7uT/uQXUISWd6NSsare8L3aMnnVZh33VX7lgM8IhPvbF+ZAvWjF6T
         H9HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265967; x=1796870767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sO6DCMOkusA1T3Yq3QVmdgLV/W8NitYyGUFvjc5Yh1E=;
        b=vMouiZcKGsSuMB3OL4Yl+hu69ukroAI34aXPofR3O65aouyVZz3rTcdN9cSP8L3NbI
         wIdbwGSVVDuxWCGnhDOOlgfjwhp2RXPyM96Cm9OAzYWzw3PdT7Cq1FC8rsTbpENLBuHb
         TJFezjo3+iRDYEL3z8sFuu3oMxI3EPihr92ZCb1iLn+yJTNyon8GgNYCgPIFezYafNCQ
         Kfx5fyzVaG05RVx2gJeGQe5OzvsgWbC/68YVLmMSpzJf+e1l0/6R8zNVkJXvveXDwNwj
         8KebE8CYSTF+ma3+PoRbOmqZCwOXAO2eNKsh80wg90jbETckXbSpABJdEl5LZRH6R12D
         K6dw==
X-Forwarded-Encrypted: i=1; AL+hErFw0i9YshJVsu/IS1kYMYEsp5bPMDvIPRuoqBGlFNYlCrJ3zLvq4LoSZ/N63a9IJdod6SJNV3pC9tOE9elpxK0O@lists.infradead.org
X-Gm-Message-State: APuU4Z9enzUK0sJCyUh2liiY5VymWkiwvLi/OFfNoVIMZ0oWf6MrIOLk
	5TARxYJw4v1Lfptoboz1/lEZRQy0WfE0BYiRjts/KSBvHF8mfsWKAYcm
X-Gm-Gg: AZFdTZcu+iBuouoIHd/yKbXwSyG/Zzo9tcmojQPhUrdB1ylirL8C5Laxa+I0TN3uM8F
	oLbPGLdxt9uZ+JDb3Cn45KR4MePuRHYTeOhhxPQOQNVlokwi4hcKrlPeUgYxootZfX3dYU82Mzy
	xo0vnbfEvHS2Rd09RdfGjNuxv6drl+tuvzJURdmmrhFeOv8x5YVFaWNh0s2lsm/uJOK2GrKqvyx
	icwJjsdWBivYTow1ez1op/velpogqbZPrlWv19fow6nIMnUr3EiANQMTghD7QO0VeoY4BEyMhW6
	i2sWQcdZtCjeHQwdfmtkPCrfITME0HBrOWCO8jjypPd/ptjGSXgtpXiSTzQEk6sTTSCZfsRz9w1
	/Nvhu5TWzhMkaYfsjGYL0JWzORe2zJZq8gHsffRlq1vw6ezTYj8W+y4i0BNXPLo/mbmIsBI4HEn
	xIy2VrgC5s2+SZ28YfRNSYxYEAldbe5HTI8eUD6vJr38w3Sbt53fhzq/d7mxi++1U28SlTEF0pu
	oYe75/3e/EYXaggSjUSeVTRA+wnQoCZeBTZuL7+0grpAmcGOeLvXHeEs2OEWHBeCWMeLGJXXzBu
	Kf7VftVVA+G0Aje4KS904sU43fIc/UgBjvgxAju7UbXhjVsY037W4g8=
X-Received: by 2002:a05:7301:4209:b0:369:fc93:eda5 with SMTP id 5a478bee46e88-3857054b988mr44986170eec.39.1796265966831;
        Wed, 02 Dec 2026 18:46:06 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:06 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v4 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Thu,  3 Dec 2026 02:43:37 +0000
Message-ID: <20261203024338.13729-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-1-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_184610_323379_2EE6B5B5 
X-CRM114-Status: GOOD (  10.71  )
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

The binding now lists one interrupt per implemented IRQ bank, and the
A523 has no PA IRQ bank. Drop its interrupt.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interrupt")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ffeae..fc4d714a96ea 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.52.1


