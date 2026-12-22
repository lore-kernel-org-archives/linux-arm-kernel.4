Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0F4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 02:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KKJfJfzg;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yd2EHrnd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MwkZp4B6UaoSZ1yTBB3O7PpUa7ppUiybKBnA75BwQ8k=; b=KKJfJfzgfSX0hZSXT8WMkySKP+
	jYqnuMwCt1mY9c2YgejvAVrBK8CJ3eZxvDQ3Com7j902BcaVKjlyPUXpJngezRJezYhHbCpMSy9g+
	lE307CJtxGbTqkPSlolkidRDe36hpC2M4sKJ8FnGnzNGpTjJQc5tZL3ixCuLu3aTNxZGF1/HQAJa8
	2S30Nz1ALUFG2Y8/I1CB5n3WLtKKsVfyMw+r1DHmdQsIobIjVQb7h6Fd4zMQLY84pxL6U/XsesbO4
	b+ULLekALNe8IqEP2CYI0yLlsrg4iU7AM/i4FnelRdA/RokhMlFMV2XVv+qogWyxwoQ9CjPRNI+jK
	VmjCtpnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfptk-00000009Wbp-3JvB;
	Tue, 22 Dec 2026 02:46:44 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfptb-00000009WZZ-1d36
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 02:46:41 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8f156ce1844so191816b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 18:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797907594; x=1798512394; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MwkZp4B6UaoSZ1yTBB3O7PpUa7ppUiybKBnA75BwQ8k=;
        b=yd2EHrndUdYxgV501CvkzRHNcJOqyn9yGitmedjB9U/kM+kxuFTxHeVoPU5iTsBeql
         n2IujmKc2Juclpz96giSonnsY9j7kgHniznZwXCXF4FCEhWyQ2r71chup23ERceG+hXx
         hFPfrb7BvKueM1UXSTi4abP895dEhP2b7El1gHY9vhrIFf0KlbWFyvDP6LDuJ+z01z2O
         93CY7iV5WuxbV8jIYaj/codtdnScPBfpprOUytV1sz1R1A56cXJVNKalmhy9IjV090nb
         SIttT0bGuqEEOAVrRUAxhf+gvnZ9PkA3gw5RhTFV0hZmwe4Ku1sI72VwbALNJqdrRh/N
         RRwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907594; x=1798512394;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MwkZp4B6UaoSZ1yTBB3O7PpUa7ppUiybKBnA75BwQ8k=;
        b=oqZk4F0eEf9YTCSvxAtrZgGfuv06T2HcBrRMOzGD0t2OLGYDkLG2fyCjDusTquw+26
         LDIFpP9Qe/ra17hS1IbNYhFCWn+NwJMtNEKoPBE8Hz9zBuA0U4vuMciu8aHMm8E+lIpZ
         paxune8BGfHwCeTiNvT26axljThnHcOHTqlrIjxTrLhagbMAMCSA6xTbMLCiCs0oDxAl
         DpW9U2Llje6Quiw//9hdZNTyVSGCSKMj9k3+JGjJZJPMqFoXGrN+pSO4k2vuykIlwyZ8
         XQCr+unFfzOI2I20ZyAvhIOML35ddhCvdaQd6DcSH0JQa+K/VU3/YXcZaxKQd0o+gDKU
         wPXg==
X-Forwarded-Encrypted: i=1; AL+hErEwNxLcpKB1edGBi1WJZcGsslGuxqvAgMBo268DZJETDSE303zXBcRwGAdgFJjd5TPwFd2kgLiu3Zd3FLMpMAMt@lists.infradead.org
X-Gm-Message-State: AB4q+uHdH9kCkZ6P9hn2fjfPQKS91dfE3ckCm+NxJZmB3bwAWTmQ4Fyn
	N5Z/BbYex8V3hQ9P7s3e6UaGWJOX7QlgkWxQMJIc7G32xMnrxsH2Ft4lGG344i2tBRg=
X-Gm-Gg: AZFdTZcUcAe+9b4jF032s7uUgLfqTR/nHOlz7bUf9ajWtOho+odOsEg2ZMAYsG0x9uc
	vq1AdDM9XCKfst9I0Qy3oOyGve19TplQXPiiCVMj+w0FeLl77nGltM95TQZMWctCjz37vikIqZg
	HAtFyh8rTCvzj6zhTxlryZUFmhuN2izWkp8AuLlUVScOHAiO3pJoj5EF93v73RYyujSNw8fwRfD
	Btiy5O6B2vuWKbpKXQoseyMik5k2SEJIiQ9VyzToqa8u4fFmPDgSeeFCim3sEUsZknuQce4/ckN
	wro1Y2iEWS2lCdLj6kbQ7S+VlagkRJZuDJDqH1dCjbYt7rnTBlvg1UASwPb9xTKXSp7ME2NiNFg
	+sezU2CPTKJxDaoUGShqktg6jOm94AxNX6Lp5Hkh7EwLarTkFvbya9GuY8rDr/5GRsWyMzniHgx
	36zpzXEi7olNM8N7yjzdi/GWLB0LYGtSnsdaIMc2faVOvQFYplAFC0YudXWoYCbn3mh3/zSOwrT
	sJMMdZgVZozE9Xbc8aG2EpsOPQE1saPyL13CumJX2ggiFabdx9LTlSFa0KbbTaN9MxjgXCf0AZ+
	IerpkUJxoxkLwWdoG79P9YSb/s+IR+mPZzHiSiKQcu/WARGCZdO3e6I4VQ34xR+qS/1rV0b/FwF
	yMbBzSp+cxUEsePDn5t3V7kPg6AFElktisGc=
X-Received: by 2002:a05:6a00:3011:b0:8f2:39f0:5d77 with SMTP id d2e1a72fcca58-8f274e21ca0mr486210b3a.53.1797907594355;
        Mon, 21 Dec 2026 18:46:34 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm6810895b3a.29.2026.12.21.18.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:46:33 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ARM: dts: nuvoton: npcm7xx: Add stmmaceth resets to GMAC nodes
Date: Tue, 22 Dec 2026 02:46:32 +0000
Message-ID: <20261222024632.2155150-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_184636_176350_5896BD6E 
X-CRM114-Status: UNSURE (   9.50  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wire the IPSRST2 GMAC reset controls into the NPCM7xx gmac0 and gmac1
nodes so the stmmac driver resets each MAC on probe instead of relying
on the bootloader to leave the controller initialized.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi | 2 ++
 arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi        | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
index e9765fd..af15079 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
@@ -143,6 +143,8 @@
 			ethernet = <0>;
 			clocks = <&clk_rg1refck>, <&clk NPCM7XX_CLK_AHB>;
 			clock-names = "stmmaceth", "clk_gmac";
+			resets = <&rstc NPCM7XX_RESET_IPSRST2 NPCM7XX_RESET_GMAC1>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&rg1_pins
 					&rg1mdio_pins>;
diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi
index 65fe3a1..59a7333 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi
@@ -53,6 +53,8 @@
 			ethernet = <1>;
 			clocks = <&clk_rg2refck>, <&clk NPCM7XX_CLK_AHB>;
 			clock-names = "stmmaceth", "clk_gmac";
+			resets = <&rstc NPCM7XX_RESET_IPSRST2 NPCM7XX_RESET_GMAC2>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&rg2_pins
 					&rg2mdio_pins>;
-- 
2.98.0.rc2.307.g244b56dba8-goog


