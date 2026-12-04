Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCAF606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qBL/HhuF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHMc6thf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WPAtgMgxEKWKs98SMk8PjA2m7IZXyiYi3zLjRxfu6cg=; b=qBL/HhuF2gL6On
	o2Qeu3S+VfnNLRudmXjD7g2gJrFKifWHebLs1AMdrsKtPbE440SYPVAabckyM1w2HH0QtiuAZteij
	X8fSke15/ng+SN8Vas4yJ/tZSOygHODD7onW9sT8aPe3ecm6hJGZ/e/OYz6z1O3vkPw9VfPFG+gjE
	UBWwzO7ePbReTRe8rbqGSMJxplON5azOAd2he/Z5ilO5OFlEy/9zY9ws+cwJ6acYv48dlSCn5IYSK
	nnHzbc3QtR5YuVig0Lkhf5Z42sCn3hiN7snN98xsrne9rmwsB3gqcvKlzEAt8CVJs20qRH1cr6Cky
	ucd95+4zUtMf/4tI2UDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUIK-00000000aWK-0OVl;
	Fri, 04 Dec 2026 14:29:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUHW-00000000a5E-0g0H
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:29:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E697A42443
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 14:29:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ABE71F0092C;
	Fri,  4 Dec 2026 14:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394541;
	bh=WPAtgMgxEKWKs98SMk8PjA2m7IZXyiYi3zLjRxfu6cg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PHMc6thfarzzqnTG0aXph1/+IOSGMBWJx/qi6U1LxRx3bjkn2VywTKRe/g8cVyWYG
	 LynlgOgBWEGqan+PhsxFETcMeWUE1nPh4a9dyxPTlTPun9M/FqG2LA5Mb3ZH+7kW8c
	 nJVUrlUayeBvWJw85Lelrl8apZhE2hbzO+pA/gIT3CWxHOEVwldcHL3Zknppxucc0x
	 6QZawsYIucKJphvwmDwXfmigi83cnu5E8ij6JD+0Hr6KBRQOyr1SXAjnBrz/bArOYu
	 3FNra+mtg6bsHRnEyw5sxbjHcngxwvQemk7H+FDWBESwBVA+aVxVllv0nxamtVHZmm
	 M+LFcA2iVDpjA==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:51 +0100
Subject: [PATCH v2 07/20] ARM: dts: ux500: Encode Sharp proximity
 hysteresis as bytes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-7-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GP2AP002 binding defines the hysteresis registers as uint8 values.
Use an explicit eight-bit encoding, matching the values consumed by
the driver. Found with CHECK_DTBS=1.

Fixes: 2ae6193a1b95 ("ARM: dts: ux500: samsung-golden: Add proximity sensor")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts
index 3f5499a7247e..369572347222 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts
@@ -248,8 +248,8 @@ proximity@44 {
 				pinctrl-names = "default";
 				pinctrl-0 = <&proximity_default>;
 
-				sharp,proximity-far-hysteresis = <0x40>;
-				sharp,proximity-close-hysteresis = <0x0f>;
+				sharp,proximity-far-hysteresis = /bits/ 8 <0x40>;
+				sharp,proximity-close-hysteresis = /bits/ 8 <0x0f>;
 			};
 		};
 

-- 
2.56.1


