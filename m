Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68A5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 02:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gqGxja7a;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Wjhi4ONM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RE+PfoEivF9yfX4LeCD7Gw3MyEyImiHgaCcA68bzNss=; b=gqGxja7aMtH03XWpolbNrTPnoS
	zrKmX/yxfF2pJDY3CngufLzCBaasA9f71Yb/iVHHimeoSRpYao73N57ZsAr+/1OUPW9/ZpaBuyuK0
	7Bb2UVIzai9jX8vQdSSXN841zSE2sGgA+4tnWazbw8amLoyl3snN2CCPGgeB3/Pi7lBRBgQB6J3xH
	HxfKe8hAmAFIcSPwRdwbwOo9ZlmdrDpqx/09+sjGbsQx1QxeZGYbzlBmW5ipggrpMztIjwJtZYfd8
	tq3AcdH1mfgvbTJIWZe4KshWDPgmVH8F5Y1gGDUe+0n0vNePC+1LwRMGFsINqZCsK4tqeVvs1ZHV4
	RJNgqggw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfptl-00000009Wc0-0qHi;
	Tue, 22 Dec 2026 02:46:45 +0000
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfptc-00000009WZa-0Rdu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 02:46:41 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-cd69954c755so274762a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 18:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797907595; x=1798512395; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RE+PfoEivF9yfX4LeCD7Gw3MyEyImiHgaCcA68bzNss=;
        b=Wjhi4ONMtU1tqo0CimkojvUuEjzxhBtUvfI1TcmSf4TOok1KKea3r0s3bczGpbBo8u
         4JSSxA6Xf0awe/CmlKSs88K4QgbkS2aaG4cMXfbH+x0jVjPZ3txEGTqOTQQoQcQPikC/
         ixIEbRKUbb2b020RDtPnoGBKvEmQ815+cfCKCLnV3UGTki3eNVFP/DCshaWjV62zthAv
         mUYsORr5Okbc8n+TqaboqrXyiBljtZAG4s6nVm/iINcC1lo41ED0YAhSL5/Vyt8d4I/1
         ceCghG7bjssUhpR462Dnhx3pL+XlOQVfF6nO21qG8PZiC4JCgHdtsfQmAo4oCgN8JI/g
         eKIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907595; x=1798512395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RE+PfoEivF9yfX4LeCD7Gw3MyEyImiHgaCcA68bzNss=;
        b=MpR6qCuZN0lThMUcYAhtYWEopnEAUy9unYyO/Al4O/99BaLwDIHVID3bAcHpkeDXV4
         B+0/0fAFZiSzqN3lsTGE50oNCQMJScsPYcLQnCtgOCX5r39VWISr7/UpL37ighzUpCO/
         zoXgcWdywxsqJzJL0IDeDx1mZBKxU1eINUepbSLHRX+/HXAZTSIuZScIu5tZCAnXRUBL
         vuAyeddqOJCEeUPkwccZLpu9qVYO3F5PQRmEZdYotYmSi7nIu1VGtKzw5qd1I0o/EeDu
         29qqJoNzZDJukuiPT1EF2KLCITaif6Htm3ZCV6doVX6b5aj0Y2rxEFqJuIAmVboyvxV9
         cJmw==
X-Forwarded-Encrypted: i=1; AL+hErHyWW7sXBi0EkVQ+aSYf0a9fc1N/hOB3MrmbhMyLgpAzv6pOgtO7+EvGtVjkCYz9aVu5eXYkcNmfbL93zXm3Frt@lists.infradead.org
X-Gm-Message-State: AB4q+uFLpUzQtTFoFp4OoIbpEEc2KibaLrQ1DUJCTS0KBVqHLRLLLObW
	4CLg/rCTPECr41b2+GTUXBk0GgQugwLcpwxLSvPZu/t1cAz59m3d4JJ/N8g38pXk12A=
X-Gm-Gg: AZFdTZcgE1Zr+UQggtqMGCF6BwKfulKy0lthkeGT8gtfpqnvA60Jm4rYde8ovWDDEY4
	2YBY0BjpxGtSCjNfo/qBkwXyk0MCRlMiWbbPXcUkLzQUzt7h2YWWTFBbE7Chjda1IafJBTce3H2
	aiCTNCokJnQ6nuaQxAhd5cOiS3eT9HIlfUbpY4XxrXpbbeo0OCOVH72ii1uarQQqX7SmgUCkCSK
	enCLXWUC5qDDkUfQc6QWeNbO10XJ4M3b8jx0zpFUEr6yMK8RvPckj04THniZgiX1EJUlUVtILEY
	8rUn59rNSsQWqW52BIyK78U16uO/rBkP38I2aKpkJmc0SasZ8nzGdm31fXdA+z9ApP9uHnTEhhy
	xesp067TkNGWtuufPmQoiy8MWox/T5r+bzi2xgwLz8IyTW7CsNVeDGqlpRW/RZVyMyBXwL3GMQN
	G3FkQv3QxAzdHJIKaCy6W1USMfABKcxCKdnk4HJAJMdOIHhQKTj5aFBYIObl0y5jeTiAu+TbCl2
	VfRqiWNN8Qcsg4s1f0qNfrw7MxFVZN7nMuChOKk2X/MJ14zywJtezsROf/BPMeHS5gfud6j8Eze
	YTrmuc7uzIgScDpt6fQvoyF2MjyuGoIky/+ioMVVzcP/tuG32TUpU38bStbtYZKtIoV3MScwJB1
	NyMehv8mUYH/OBAEJktSfhswNGBE86yJRASo=
X-Received: by 2002:a05:6372:4590:b0:41c:d3a2:4d9f with SMTP id adf61e73a8af0-430dd12c578mr702583637.32.1797907595263;
        Mon, 21 Dec 2026 18:46:35 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm7238965a12.23.2026.12.21.18.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:46:34 -0800 (PST)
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
Subject: [PATCH] arm64: dts: nuvoton: npcm8xx: Add stmmaceth resets to GMAC nodes
Date: Tue, 22 Dec 2026 02:46:34 +0000
Message-ID: <20261222024634.2155203-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_184636_166768_D87D7DA2 
X-CRM114-Status: UNSURE (   9.17  )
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

Wire the IPSRST1/IPSRST2 GMAC reset controls into the NPCM8xx gmac1,
gmac2, and gmac3 nodes (IPSRST2 bit 25, IPSRST1 bit 6, and IPSRST1
bit 21) so the stmmac driver resets each MAC on probe instead of
relying on the bootloader to leave the controller initialized.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi b/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi
index 4d1f8b9..da4796e 100644
--- a/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi
@@ -65,6 +65,8 @@
 			interrupt-names = "macirq";
 			clocks	= <&clk NPCM8XX_CLK_AHB>;
 			clock-names = "stmmaceth";
+			resets = <&rstc 0x24 25>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&rg2_pins
 					&rg2mdio_pins>;
@@ -79,6 +81,8 @@
 			interrupt-names = "macirq";
 			clocks	= <&clk NPCM8XX_CLK_AHB>;
 			clock-names = "stmmaceth";
+			resets = <&rstc 0x20 6>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&r1_pins
 					&r1err_pins
@@ -94,6 +98,8 @@
 			interrupt-names = "macirq";
 			clocks	= <&clk NPCM8XX_CLK_AHB>;
 			clock-names = "stmmaceth";
+			resets = <&rstc 0x20 21>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&r2_pins
 					&r2err_pins
-- 
2.98.0.rc2.307.g244b56dba8-goog


