Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE674606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 00:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fkxe0/ER;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WYfNwLso
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=; b=fkxe0/ERpKG0Mm
	pjy+ck8+YByzNmJYjOxRzkpoQOgQ+T1n7Im9BX3zEKeEosKQdIUzQYW7aOm1MH+og/Oc5FBo0hnC4
	/N/cykXftsqfC1SCRexZA+hGf2IKPv4/MztfdO5ToqPTeERSC05QZy0tDE4nkrRwo1CC9PdEiy3b1
	t/0msS4YN/xCqRLItg0CIM5YsyAE93jG1bjYiuna0IsmDmmlOhE1k16JXjb8UDAByQbCvGYJAgpyt
	r+IgrgDPMJn0C81S/NbaL/ChGKU7HBIwsVMKaoiRqUr/Lz/xck+1ZUzFVWFwGUZf581NyUUYiCNaz
	GLXbxlQmZIS+l1AnVSKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHeD-0000000GI4S-13jI;
	Fri, 04 Dec 2026 00:59:37 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHeA-0000000GI37-2W0e
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 00:59:36 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso250181a91.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 16:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345974; x=1796950774; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
        b=WYfNwLsoRa9Am6D0yLyQh2jWSgfZRL6MRFrAbFOPwKOL+3cuZIiLxXWHVwgnvhGblB
         a/RHbz8YrDVVKDjnw1gsymzWWflAPUQ9iz2NL1bvrpff+ILynNEyWtovPkgrFC9+frrz
         q+f+f5oIow4qRvT7FJdIjoVCAzrkq3eHCrexu6mSBiT9Plx9zZSrqBugEwFjYT7nZgAA
         Sfuw2/eoQC7BoMT8G2QxUp89OJEkDSsUYtHCW4WBq6VhyVr5GkPZvvfniSYHT/aX7mJN
         WRD21q9gAuv6fuDssm2xdxBLk98KZBrIS1kC22rsCcgK3Vq/mqLShU0Ug2Y4Rfq39dJ3
         /s3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345974; x=1796950774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
        b=D1+WgAiBzcnr17PuxBUDHfuWWWRAdYxJMzI+ESH4tDnCTJ5TC/BM4eGj3fPfaJdtWh
         95nwtUc8DYA8skthE7X2KwoK1CCkGCVLoVi4J9BWsdJogqnrNa9FOkHbB63jZivH2CQo
         KEiXELgkavkYWNFRQxUa6LDEOxZIroy1D8hPH9HMcDF1Z8rs70BwtOheudJrYZetLqjn
         MfwnOkrPt2dUohbcZMyXWVnsRCutYPsPuGk+38pobbph9+Tc39/2vXdTN+G6uS6uEiwJ
         orGIf4gmOuFOtm+daYcNg8asrDA3QHhrM9tIyxnE8riYQkUf0tdrVzjS4HncE0H2GWNY
         +DLQ==
X-Forwarded-Encrypted: i=1; AL+hErFM8H6B3mHX53GjLAD/3LENb1TDNjX8N4453pYVPRzRqUgZxKnvMHssMcBEVEBkENaWMtpgXlQ5oJqaKWLtUsEC@lists.infradead.org
X-Gm-Message-State: APuU4Z/bts8jKyCLm895tmKcKFRb+a/TqKGFkeO9iwgP3K7hRLS855eV
	iMc3fkhA9gPDJJ8vp6pZjJ9QVYckiQOtSRZK6KNQnoNFKRMa/etGmXKK
X-Gm-Gg: AZFdTZe7rS7+0o899tvtBTUGhQQ+tHHEFUj4fj/+V5xW+/cWBD0UUPUh21JK0qGe4Kk
	x4ocmEzVXYiNuTkADQMppyrgxzJpONDl6kRCQ9RONcF6McTsdvwbuqA/8EibuEmmd/jbVAK7NjN
	iXx3k8bPgLoboSALBHEY4FlgW9/wEIG9Yi4tGliNWX5ScV5BYW3V4yxemwhlLGusDoY02lSYW4Z
	ncoXQR3V+21jU2zuA6nIJShrpcEg7uq2TCQVFLCqy/0L/NrJbDLgVrPTPEFyu9i+r2vdgWTR+hP
	6p9Gm9bYIyDXqNY3wWvXw/etAT5jRM4fKkIoL1AuzhYKXJFyAq6NzaOVQW1rDVpagYehqkQljhB
	QBJE8E+U8uDIYAS5YVgMDHAOrA2YtVLGOmj8mZkUAGGPVvKegFIJur1BcsCRWJzobiNW4qPDnIX
	MULOY8A/qQKAJ1eKSxn6+2i/A6fPss1r1hdVyyYOJX/tgBxAe3p/cdcYbbkkIJPU0xgg2Dwtn+d
	YSDPTFuKE69eoPfyV3NNqzTZibpcmsb7Zl/4RuoFo8j81lyzOnfLRGTrwlYrq5/f6KkP9LjEjMD
	7YCI19NxkBBxx0Lv4XZrIczOJP8zqQm8GTzhoQ==
X-Received: by 2002:a17:90b:4cd2:b0:3ac:a6a5:5757 with SMTP id 98e67ed59e1d1-3b5e0619676mr162376a91.11.1796345973728;
        Thu, 03 Dec 2026 16:59:33 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:33 -0800 (PST)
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
Subject: [PATCH v3 3/9] dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
Date: Fri,  4 Dec 2026 08:58:59 +0800
Message-ID: <20261204005905.29740-4-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_165934_804253_C5FD3822 
X-CRM114-Status: GOOD (  10.17  )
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

Document the PMU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/pmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcd..49976c889f 100644
--- a/Documentation/devicetree/bindings/arm/pmu.yaml
+++ b/Documentation/devicetree/bindings/arm/pmu.yaml
@@ -79,6 +79,8 @@ properties:
           - cavium,thunder-pmu
           - nvidia,denver-pmu
           - nvidia,carmel-pmu
+          - phytium,ftc310-pmu
+          - phytium,ftc664-pmu
           - qcom,krait-pmu
           - qcom,scorpion-pmu
           - qcom,scorpion-mp-pmu
-- 
2.47.3


