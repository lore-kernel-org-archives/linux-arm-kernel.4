Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1AD606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RO+HP+ax;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w0FkI777
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZdGsJoBTpL8x70vwwMTA7epJi1hHRsNyltuyPqWKDJY=; b=RO+HP+axHsZ/gN
	dofJpJPKVa+miPYpYRQkAVGCEEBtE+hhibnPsTzyaw1n0g61uOFLGauCxF0PvwThSBUu+QjUmpGbQ
	AMWHH+dFqKI8CLue6VhtnRKZdy/eo7I/zOipuoOp7HibVMsubUz3eh8eebTzh+hYVbI1Cq4jJ/9jC
	DbrPbdjVWXw+Wjnya2yZJlYdtp80bnjjmuo0HGdx1K7RUQt2Jsv0rjArZWGy8bW7nQf7Cshvhgd4C
	dt5JdIQBzPA7U4T9D65qEGLcX1wNzWTap2iYOJq5EmcZP11KTPAmRTz9coQG/TtpfrBVLGgs0NRnA
	8Cm0R/v1XjuPz18ccrew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAxW-0000000Gm7L-48Sc;
	Thu, 17 Dec 2026 12:51:46 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAx3-0000000Glkg-1o2g
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:51:18 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4ec72108a00so315925f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511875; x=1798116675; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdGsJoBTpL8x70vwwMTA7epJi1hHRsNyltuyPqWKDJY=;
        b=w0FkI77719pexBMY7nr48QEB22nTJMlVvJBWVSeAsRPtzVdFy0oAuZc1K63JnNaxW+
         7BVQZDsEOuUcOIauICXuzyxOApaY3lA1afDVUUM2uUtaPKbdsbNQTMpoSJo8ytlquxJm
         sPWh/3Q6Vh0DnMaA/AOoUdk55BpbESH8F06PrINe98ttiOpUWyISlJD5/NMk9OKXM3Cp
         n5oRKcnTJataLa9gBSY4BxNTT4mrJF7LaFOAZEViSsDO5L0OVgaA6b6TJr3v/bq5xNyM
         v+29tcbswXrMRISW3Ja7ClM3URiVY//IcW95SEe5TuinknFIi/iZaK6BryinkyJAY4Xr
         z0fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511875; x=1798116675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdGsJoBTpL8x70vwwMTA7epJi1hHRsNyltuyPqWKDJY=;
        b=tyBlEFQwjXFxl0MpIvt+1B0XhTdTB4cMixz9ENXhRnDcHwJtvXfCkwIl0bHUNm38fu
         +yYIKLutAOo8F6ikTr0hZQcgYe4ziHcsol+hV37nD2/d1jldI3UpMEgSUzCk7U6wQzzQ
         NYCQaCUvouabjYzxV5NZ0+/qlerxRL074utl2dkqLynYkYNdjP+iYEk8wJ5eCfHfhwFZ
         MbB3cRRpQhkMOnpzlbMxnu0vIgZK2CdPXsxOnqoQipwGtq62UM1CrKSHWRurvrg8jDCl
         Uz91KZwQLqzvS6QLYJcPKe2JT4ho7lzJ0b9tjGseeAHff7yVMJ2Z7tOso87BZahmqvBB
         oChw==
X-Forwarded-Encrypted: i=1; AL+hErExfwqlqFo2nyACCGaDqQQ04TcAhdMehfw0eAiqrizhljBWUYyqJFkqvQYc3yrpFnWArOenWx5Q0gL7fe8vWXaK@lists.infradead.org
X-Gm-Message-State: AB4q+uHS2DIzSnpvqDvPid/AxkrBA0FEPuY315j3Lq0PdsIym4e9yvnL
	UYqAMfNopQpgLfVwNQHI20BN9YkX9dlVyq/dew4FOLqejsnB0VsFXmx+
X-Gm-Gg: AZFdTZfRWcZztNkB4f7MjCYelmAVtTgZTn5T8QyBqKXGdi0dccbfeaDZtwz/c///3zk
	IhHGLEoJ43oX+9nuCEhwk47J+OwLb+PaLUZooPoh1e8c4orwS52P4e6RMgtd/1vUCWORywFPUPh
	Jx+ePt5o7xGarrd8DB20Scjan2uLb0r5CYn6CxySK7ndvb/TLqkjXaTbTr5goIfb8qCCpJ2jRez
	aCIZdaLSqedac+20rUVo4woDdSKyUmk+QVd341zlnAH5HM50AfgcgfQzxSLz2F1FZeSiPModFpH
	sXXHZvTUCE3iGPvDNRouAlgif9Kja2UUzV2K2/NrCorHM6TyxoD6AVvd5RnXfKnQwKOE2nLU2pX
	xE7ubdvrnepiSkunPxLOhED71edzvtBmAwNXUwUVzgSRZgPVG3nNwEDqRKag6sW6vMpF4Eq/rFz
	FQybKStrI4B6ILeeYstI0sNtgbtE357hv5YDhECin5VFL0u6eb0GmROjQA3ntrqclrYfvjOVL3f
	xtVSOiDP1M2motApdgLNSI7nJkedGp5xuBNHvWeZKbYuw6vsS3gG4HSNFUAuU9IuDK5NTE67Jjj
	ds/vFY1hJBO9SZCjJ32nnMMVKVl2KrE+ptJ/Ac/q2nmyVJKhcdmtg+PPtdJmDGTB7GUy7jtmR/a
	kyUYK1xpgrKm0sHS3+MlFLtDhN2Q3P2d6vAD0FpS5v5acBR9PhmuFBt0QK+dBeQEh/wDoReyhRn
	XrXX6yvi8I/QxOrLCpDUp0N+StUhEHKLaP
X-Received: by 2002:a05:6000:29c2:b0:488:7496:15b5 with SMTP id ffacd0b85a97d-4ec1dc6a044mr2561089f8f.47.1797511875382;
        Thu, 17 Dec 2026 04:51:15 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:14 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 14/19] ARM: dts: imx6ul: Identify the VAR-SOM-6UL Broadcom Wi-Fi option
Date: Thu, 17 Dec 2026 13:50:10 +0100
Message-ID: <edae9e1f792166f031ace2959d513bac5d689aea.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045117_515617_B24E5949 
X-CRM114-Status: GOOD (  11.68  )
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

From: Stefano Radaelli <stefano.r@variscite.com>

Give the Broadcom include a distinct name so boards can select
their SDIO module. Allow the host to maintain power to the
Broadcom module during suspend.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split the Broadcom Wi-Fi changes out of the storage patch and update
   both existing users alongside the rename.

v4->v5:
 - Rename the existing Broadcom file, update both users and add
   keep-power-in-suspend.

v2->v3:
 - Share the Broadcom Wi-Fi description between both modules.

 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts      | 2 +-
 .../{imx6ul-var-som-wifi.dtsi => imx6ul-var-som-wifi-brcm.dtsi} | 1 +
 arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts     | 2 +-
 3 files changed, 3 insertions(+), 2 deletions(-)
 rename arch/arm/boot/dts/nxp/imx/{imx6ul-var-som-wifi.dtsi => imx6ul-var-som-wifi-brcm.dtsi} (98%)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
index 7288122c26da..caac6c58e2ad 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -11,7 +11,7 @@
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ul-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-wifi.dtsi"
+#include "imx6ul-var-som-wifi-brcm.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
similarity index 98%
rename from arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi
rename to arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
index 6d16ff7909da..36db8b87e806 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
@@ -64,6 +64,7 @@ &usdhc1 {
 	pinctrl-2 = <&pinctrl_usdhc1_200mhz>, <&pinctrl_32k_clk>;
 	no-1-8-v;
 	non-removable;
+	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc1_pwrseq>;
 	vmmc-supply = <&reg_sd1_vmmc>;
 	status = "okay";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 62ff3a50951f..22a3232074ef 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -11,7 +11,7 @@
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ull-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-wifi.dtsi"
+#include "imx6ul-var-som-wifi-brcm.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
-- 
2.47.3


