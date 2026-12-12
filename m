Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B02606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 22:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ORSB4PFO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VfBTjnPV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VJNbi1AVCCpcU9Ca8Jf3xriuWZxwdFbaA3jqCvSANCc=; b=ORSB4PFOOtI2L0XdHfgq0r1/rV
	Htl/uHTHN3BW7KCUyyHrQViwk0f0OuHXxEmky64M0cDjjsDVCIvEUpNnzI6ubbYRdmQ7umdgw0afu
	OKvqsH/vVJaZ1R/GwjRMeokjGmnr3Y5u1Lj/pfhpx6s2DZQpmN6yR3nhwuqAHMSUVvli6YOJXEVDi
	U74AYlRMkE5e7bTPC8f8jtfLRkVJl0qe+DLLZF9nwvgQgOGuhtkh1LGom8E+Ld8KKZs+YOycHnQmj
	cR4W+tTElmx0WDFJdpzqP9/MgkAQA1Ca6H6MBD5Gh1f6FNxoaGkK3FcNlUgZ9l2fNkf1F1BECeGcg
	vd3c3C7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcVl6-00000003i7I-15d6;
	Sat, 12 Dec 2026 22:40:04 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcVl2-00000003i6Y-3Y16
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 22:40:02 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso1081276b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 14:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797115200; x=1797720000; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJNbi1AVCCpcU9Ca8Jf3xriuWZxwdFbaA3jqCvSANCc=;
        b=VfBTjnPVdG/4o3uP2A9d7GTlc9L6uCe3xfncUDJg4mU/SY/FpRd+h2KmmgPp3MM+98
         uSlT63gxn6wCVJ8mhljgy1b1/S5AnjDCbdoRYFs6EB52nDzUhsRqUiDLKa2cQLhCqBOA
         8ls4MccNaSHQs3LRC4/91wo8HO4yWD5a7sA0ZjPrHdsOu9Stko/omrWv9vkoExEV/pQv
         1kjmUBaXP3kQlCGJUngVgVlUtdQi0UnV3QDPRJNPZhkWYn0GnEIYAc9hX4GMWFaP/q5X
         /CplvwuSOUrrucXqJ3v9ZDjaCr+703rllrlNXWWbAYRjWBEvCWBcVpjqtjsosmmAR0iV
         hTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797115200; x=1797720000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJNbi1AVCCpcU9Ca8Jf3xriuWZxwdFbaA3jqCvSANCc=;
        b=cRznM4WyepyxnuOyCN5fsP4jjS5GuwHsIkW+K+dA/O0Iirepk4fGN6R5drBHet0GOk
         NIaex/9+YFcsKIzrncrJbRf8tQd/GERppVtP9NtQFYuj2MKkjXSwwq7UTlvATi/UYpZ3
         tXqCownGLqWBDs7RwfcyWgk6Bn0fk3V4AXFwhr/a7QiUpd/YmxqY3EWywNX+ERmpkYE8
         k39Trs34TwSl4qDF//VdxDwkaSC1g0jfpSHHAQ1BVzjDr1rt1yAlx2fagPkYsBoNLnT9
         DNw4MIDCHBdgbM959KhrlBk1O/7Gb8fw6lHWgPmgcI+wHA9cLXk7dSZNFf4kCXc8RJAZ
         P9xw==
X-Forwarded-Encrypted: i=1; AL+hErG/1bRvFfHPECJYcyMQIvM7gCVlTfWO0GvWr6E98zdzNA7v2HIorYLju26e8foFOgkj/7trOtVDTAdoF8cfDWlZ@lists.infradead.org
X-Gm-Message-State: AB4q+uEq99xjLP1sdWwRWDi4fFRLKgx23QCmIBrWH5DzNQQHbRbir1Ps
	mCNffXSU6xHZo4yX8xOfcaNgT4J0KsfpsDKA3BHPg+nJTPfK8EqOPSvJhj0x7g==
X-Gm-Gg: AZFdTZeK1utdULVZKiWyfWpkcH2KwyUwB1chXv7DHoSFtuAyu/ULGk/p50miPOAHYPA
	jNRPMl6Y95pbGiIk65AYqUTWhwDDN6R4+yJek1oahhvmZP/SPXSkUza3Oubfq2IgKOF8HxlGVkU
	2oAIgfvVkT7gCwy0HIPLz4/tEFQ/27/7CtkLZ7INqlgNpkSibuL6bcWtKc59c3sclSWyXlKGLg0
	yWfqDquj0FGbqEeG8rdPYcj6dpQVsfHC0D0iusBflvPNurwYRSKKXq3WelEgDAB4mmWT/JBvmTF
	SL9sgJyE1mGLxSWFyecquUeEHD2P2olksIBsHqlBH4pxSvY5jg7KlcKQEZkB+x41zu9F/AnPjWE
	bMmJaKHvb8AuFKqk27mTt50FKvXF+Ewp6IAWBo4HFlkVk+Q4oCTHVn6XD2f6wDhQt1FDscMy55H
	97fg2DDEafPa8sis1Hd/GdsBAt1XwCFvU87TPsKe5yDeNHPgH+5NS542FkWwaojiyBFIvHLtoov
	rFwldWH2EEY4UfF3J2aY6nTkciG72y6vsztWptG3WGR3XT53V8wM2Gp+hUcmnW7mpWEgrS0E+Tq
	SatXUK55Ga10HMkkYFFyBt7gZ97mTy04cMNmodsaYuX0oJbfDRV6qNyOyharzAV8JU7RZECyV5a
	weFzJcubcUHl8FYqgRANRpUtsMaZTwm3Uz/wBvMliCQ8MP9+/52iuQYm5aNbPmXTdQwKNWc4cTq
	EWzPW0TCotqoAdnUp2KYoKuUT6A4X76O7EQ0ioePdG9Zyo7NQNxuvXFGvlTiY=
X-Received: by 2002:a17:90b:3ece:b0:3b4:1997:3495 with SMTP id 98e67ed59e1d1-3b8e0723b06mr2112582a91.57.1797115199780;
        Sat, 12 Dec 2026 14:39:59 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm9773203a91.16.2026.12.12.14.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:39:58 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: devicetree@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Marvell Dove/MV78xx0/Orion SOC support)
Subject: [PATCH] ARM: dts: marvell: orion5x: describe the SPI controller clock
Date: Sat, 12 Dec 2026 14:39:55 -0800
Message-ID: <20261212223955.127814-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_144000_890245_0BB8E0D1 
X-CRM114-Status: UNSURE (   9.48  )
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

The marvell,orion-spi binding requires a clocks property, but the
orion5x SPI node has none, unlike the kirkwood and dove ones. dtbs_check
does not notice because the node is disabled in the dtsi, but a board
that enables it gets:

  spi@10600 (marvell,orion-spi): 'clocks' is a required property

The controller runs from TCLK. Describe it, as the other orion5x nodes
and dove.dtsi already do.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/arm/boot/dts/marvell/orion5x.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/marvell/orion5x.dtsi b/arch/arm/boot/dts/marvell/orion5x.dtsi
index 939259c57e05..0c3868a42cf7 100644
--- a/arch/arm/boot/dts/marvell/orion5x.dtsi
+++ b/arch/arm/boot/dts/marvell/orion5x.dtsi
@@ -82,6 +82,7 @@ spi: spi@10600 {
 				#size-cells = <0>;
 				cell-index = <0>;
 				reg = <0x10600 0x28>;
+				clocks = <&core_clk 0>;
 				status = "disabled";
 			};
 
-- 
2.56.1


