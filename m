Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990E8606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tQkNy7rn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8Q9DF8L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ftc0LGBtSc2488MAat1Chqm7QBcrjE8sESGZCJnKhNE=; b=tQkNy7rnQhDbUJ
	U0nrENLwmPeP5+LOllvn4w7OAgfNq+mYVddh+3sqOKWLMKJzaaRlPP34xA3njJ5eE9KHEXkEl1UjZ
	XvJX8Fxq/uc8EQhRs3A7CWu/1mAZkrRUpX4ny//upib34MF2ztAm8EgjOLWzRTeS790Mq9VE9ajgK
	s9ECKMfa4wArJLRNjtSDFklctPaueGsU+CR98gVn3O7D12ugJpgk1g3K21pSufZZ2h7SMBAaeXDDe
	pjCeGe/bwTv3kYwGMMOj6fQO57bE+AnNFJoi9bGeF4p3rdC5r90yTWSKqBdxj6Cu7ZnizkVM/UhKs
	kBOqa/ozz2QjK/oXSS5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVl5-00000000rdw-1KOm;
	Fri, 04 Dec 2026 16:03:46 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVjs-00000000rOi-202E
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:03:25 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so785878b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 08:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400143; x=1797004943; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftc0LGBtSc2488MAat1Chqm7QBcrjE8sESGZCJnKhNE=;
        b=k8Q9DF8LAdAooKJyTp6l2gPWkKSZtNG8xB7PHXyDAekZkaijBiA9niuluTIDogKAWP
         UrbRSsU68EuyU/hsi+kBVT0aByTIHlJ7AwP97sBnhgvIl/SEqLyU4AbjVZ1/phLmDzjE
         3Y2iK8U7tO7t3BSLI1FNmK1lCgcjDiPchZ+wBe9AgjhbafakVQsqKq3ttIBSN9xgRwbK
         PRFxhCO2HXbJ6TErJJ+HDPIetr26manNh2FKNL3s+hHfS8QA6X/cdXc2fqO10fo7FSsw
         j6o2EDQTsOP0JTP2eRpoXwOMfJ7KKhh0H7pUzuglPxixRavj6w/jixLtCjBwwfv3pjTW
         a03A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400143; x=1797004943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ftc0LGBtSc2488MAat1Chqm7QBcrjE8sESGZCJnKhNE=;
        b=OYPmeK9O42BimSndXzsN+cZqdchR+79L0iCs4+h4SSfd32kq2/i0Q4moBzaH4z5fk/
         OQIUgBr0Evbu4197pABqb34vJsv78EYfllFJzdbJdoZqBtM33yeK1gA01ajIGoNhvtoI
         7g9jKCJA2u/wvNjSHXgT1pDTZkeO//IZNQVTER66+VXYjWArFLUHQ4obn+unazAYoZGd
         PtDhbZkIrREmuej3YxuidpiLZJf2pqvaQDmJIG6A7APvCyOjS697CO8ScRs+b+UHlEz4
         UsPcKPeeFY3upue79vjMX4d4wEDCtDUq6xY+68Gu8zEHxcOwDdCFQnXBfpfnbYUOKG9g
         /4kg==
X-Forwarded-Encrypted: i=1; AL+hErEnfOJNXR1O8FF7brMYmhkNi8R3oyIwmbRk0KAFBG25W48HVHUdvi5rsATCJQkSU36LIxcg9k2Vnzv22SrC3fhr@lists.infradead.org
X-Gm-Message-State: AB4q+uH8iKlZWbID3BY3hgRjflW2C2iy8zoSjIxB8kzzQ5VT4xIScsXk
	DB2Z1I3U4Ar+NudnEVqpHVLDq9hbu5JbjGINw1e/osTTX3Jz/zkPwbSG
X-Gm-Gg: AZFdTZc2fW1nvsKb35njQNQwlN9dyeq1zK4C/mHTpRsvVlTfxOr5wc6OmFjsXMDuTAM
	gwPHNTPh6rX+3Yy8selO8pPkryPCUCBQc1N/yPplhXAJ8bb+USLcIbfDKPq/CvtNaXTL368S+Sr
	Z3QLcNMQbx+P6YZCy+9gXg3OcToN2juwGhGatsCZY4HUPXxby0qcPw8GaPaj9T8G3PRUBlgrLq5
	HZcsQ/R4Bmpin/s/3dcYuHJzW+iN6nOslsj58XGLJMO0xjgtZzPRN0wZoUmKpOfcnROaEqBASca
	1ep0A8grwj+OCfNYp1iHbIg1cG4k57ashWhFoRXweop8dkwEFiCfZtPPr+s95Wm3xW8HdomGXc3
	tR0cz5oKrhcAT6BH0npFSvrtMC4j4mh7DzMZjROJqNUgRf/+Mbe8UFk6mw09sD27SSkLmpf9cVn
	bSVS8Z2pORht/VO8LeLRGKKv6C8AECxJ8KNiL7rizyFJfOeLpaWAvueZ8tnyB64wGWYXURkXkyo
	lVIc9Ohk50EEnRIejCiwFhZMdsR8fuum1QhhcKKFlKaX7Th098XaGZryBUZ6hHMRSPIRh9XgIWL
	pDAn1ceDnyAQooYx9kNb2w==
X-Received: by 2002:a17:90b:37d0:b0:3a8:6045:5a19 with SMTP id 98e67ed59e1d1-3b5e0690dd7mr2156206a91.37.1796400143328;
        Fri, 04 Dec 2026 08:02:23 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm9886080a91.14.2026.12.04.08.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:21 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v3 1/2] arm64: dts: allwinner: sun55i-a523: add I2C0 and I2C1 pin groups
Date: Sat,  5 Dec 2026 00:01:42 +0800
Message-ID: <8489f8669cee9778a6db7ada124ba9a6acdb9b94.1796399781.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796399781.git.iuncuim@gmail.com>
References: <cover.1796399781.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_080241_769254_574CD1C9 
X-CRM114-Status: UNSURE (   9.74  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the pin groups for the I2C0 (PH0/PH1) and I2C1 (PH2/PH3) controllers
that are used on some A523 boards.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index ced544154..eda571c8b 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -156,6 +156,20 @@ pio: pinctrl@2000000 {
 			interrupt-controller;
 			#interrupt-cells = <3>;
 
+			/omit-if-no-ref/
+			i2c0_pins: i2c0-pins {
+				pins = "PH0", "PH1";
+				function = "i2c0";
+				allwinner,pinmux = <2>;
+			};
+
+			/omit-if-no-ref/
+			i2c1_pins: i2c1-pins {
+				pins = "PH2", "PH3";
+				function = "i2c1";
+				allwinner,pinmux = <2>;
+			};
+
 			/omit-if-no-ref/
 			i2s2_pi_pins: i2s2-pi-pins {
 				pins = "PI2", "PI3", "PI4", "PI5";
-- 
2.56.1


