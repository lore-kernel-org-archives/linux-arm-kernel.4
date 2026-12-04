Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B394606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 01:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2rkDcRVv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ydnk+4zd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=; b=2rkDcRVvyT64zz
	iY3T3YqckgbEM8qxDCsdU98i7mJg7WBrALl4zmMoDE/tL22pi828LRUkZm7xprJMjMPJ03c3HQc3V
	M2vDh6NHcmYulzhsiWwJpaKBdvHCVFoWKMZwb1AMETxQrn+vFtciLLgZM55E5fc/AJn3Fvv9wsSM8
	aJnIPgsETuOs0Ydl4PHI7t7YSyD35rDZ6z8ydJRWKsUwrBsxluAyCHJFnirBAh2S9/91p/hEMuZKc
	AF9UeQSmuOLTY7VbxbGzoihxjqJf95fahnY9xv8CGVIUK1LbFg7lUIEuPbPYT/yQLIHaebcnzaPZK
	5rcvpFDs4H/no7EYgboQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHf5-0000000GIas-0HQs;
	Fri, 04 Dec 2026 01:00:31 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHey-0000000GIXE-3mZr
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 01:00:29 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f0414c1062so2965185ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 17:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346024; x=1796950824; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
        b=Ydnk+4zdLdG1hS4nsAdnBScbdcO5WZT98lFWFIh8GhPSTyLGly90ruIy1n5W79az8T
         xWUTiKqlvhSPKlOjLdVlu4APnirEKtvcIo0XFaN8StTQmDQ1ZnQSnWp45qTpQE9Kd+HQ
         2cF6zvFsmjjUEHt+kUs2On17V6DKSHU1ZTv4PT2QBmEVYe3o5X54pa+LP7xfVyxxdoan
         G2zcT+GcNY5cK5Xd7CVstMvq8says0GeidNmmWC1aBkBWXuLVDQGmg6u3VQp1ch1nnng
         25KmiOI+GTV98S3RwKotbr1RN6Jf+77gH5LvfPnr0x+4f72gBpgHVOCGvwDGTRm+gXDY
         ca5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346024; x=1796950824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
        b=iyWgGh2UUBVVUmgLosPT6B1pEPKkAvqCyBqCMCiilfWxf6QUdzfp4AY08OhASCjeef
         c4KnSNiZ/ynUbJbSiAbTTWNsQHwsHqVfdNoP6zXef20cr04ZeWLZRuaX+AezdfqcRrNE
         aw5Z2rJiKD8/VF6meIlLdVZGUmXRfXKTR3h/irPn3wHgv9tqpNIELrxAFcChqHv+x1Hv
         EEzGXx3+IxEZUSMBh6QQX+OHONOFRunCNfiu0nH9hWM4cKRS4VnVvcHTZf8vyXgZ8XvE
         YFGnwOHuYYmZ2YuX0E8hYV8erIXCuhunefeKQOfwJV6KC01VWc9VUyty0wmS9S9u4siq
         EZnQ==
X-Forwarded-Encrypted: i=1; AL+hErFuQOK0K/6xeOmFV+hWJK4i08pV41WpnlNpJLAlcUW0OE7P3NR7rlsCoZWtpBNQctZLxGwlEj+ck1UmofnD5pb2@lists.infradead.org
X-Gm-Message-State: APuU4Z/8M5z3+0ZXm3ZM88nCXBPQWdWH11BMn9gs6zEbT0BNQrDbye0Z
	zsDAGVQA9Pjs1NUkQdOnq1CYhvB3KYGkeF7W7rW4nd6ZjQlaZ2iKEgv3
X-Gm-Gg: AZFdTZcxKNXlXBv6xakVRSx7rnGFMC4oe1ztsviL4KZ/QbC5sPD2I9+rfr2lWODs4hB
	9GsMDDlNQIQyKv4+RU9NOcV7ZZYl46IV8WwcP8WIse5oP9jfrQW3LotrRTUz806HmmhjEObjWp0
	TPzDIuFSylhbP6DwBFCx4yWX62YWWihrMTULfwIGXceAbTEww1JIGwc3Ah8/AQzYzhAavmbDBGu
	6d90qzuihdpQps9qkGYkomtJeUjr6IJdjBE+3hvB36vJpyk37WNTUnj9fXCAKJqTDJpcUcveXuV
	hIP3lCreTJh0xiPW0MADhy61M6+DERux0HAb/M4hGtV3o7Fe2crfx7EK8kb01dQU+SkHIlfVjdv
	rd8wybUBrZv4ba/o+QToGDTnx9OEu2On/Ug5eg/zWFqRyX1O5NXDAHdsUcR4xAGzYqk/dvr5lyj
	pw6bl02PHajkINNTuc97C2kzXjxriyKCZcbS9CbcfMDN8Qd8Ka92KDbFNO5+B+JcZ2/1QR3XFUN
	NhVjkR56hY25TCrZR8RetSwlKekKP2VC0zveQpGej/VUSFXzM9l/z+N3otnti0czf040YuNeuA7
	xJCiTWxmu1akvHIlOCCJf5RCfVt/Do/WuFp01G0ouvSIYREGQipyHzOILHI=
X-Received: by 2002:a17:902:e845:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f1ba1f0437mr2793715ad.41.1796346024231;
        Thu, 03 Dec 2026 17:00:24 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.17.00.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:23 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 9/9] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Fri,  4 Dec 2026 08:59:05 +0800
Message-ID: <20261204005905.29740-10-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_170024_953840_D1B7B5CF 
X-CRM114-Status: GOOD (  10.00  )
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

Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
Device Tree binding and Device Tree sources.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c..33765e001c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3463,6 +3463,14 @@ S:	Maintained
 W:	http://www.digriz.org.uk/ts78xx/kernel
 F:	arch/arm/mach-orion5x/ts78xx-*
 
+ARM/PHYTIUM ARCHITECTURE
+M:	Harry Bit <idleassetsd@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/phytium.yaml
+F:	arch/arm64/boot/dts/phytium/
+N:	phytium
+
 ARM/QUALCOMM CHROMEBOOK SUPPORT
 R:	cros-qcom-dts-watchers@chromium.org
 F:	arch/arm64/boot/dts/qcom/sc7180*
-- 
2.47.3


