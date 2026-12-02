Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A3B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 08:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ltMg9OQ2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gL1iz15W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5gszBpIRSUaLeVeYa9wKqzdX2FBxljm5NfcmKVf/pYc=; b=ltMg9OQ2EAhYkf
	fC/GeB4WBKHne0j6q5sTYiiD4U03/LbzLtXlUtrzStcPTUZyLjTBVOC//EUgSGmcbyZE1wuBVMwYK
	osp4M4jrDDuXv3susIfVPhMe/jG+YT9rukfom0bv6uP4f+ln11f0HVFlPZ+qA3x4JV1p6X5G/xXCv
	BUiNQNVE1rQwavb49T/6ngAy1XgzZkzwYEBVWXOXhMuWdnjSNQ4jAfwhy/dc1S3lKE/T1btxskV7I
	68RvPerbi3ljcJmq6zUMuOwOAvMVT222a3txD6RxWzPGOmnqvPi7K/PqrI0P2iZIJpUrtKZOHgLaL
	GgooJvnUbuWic9zqVaLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfk0-0000000Af1T-3jF0;
	Wed, 02 Dec 2026 08:31:05 +0000
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfjx-0000000AezC-2DPq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 08:31:03 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-cddc250d815so4992421a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 00:31:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200261; x=1796805061; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5gszBpIRSUaLeVeYa9wKqzdX2FBxljm5NfcmKVf/pYc=;
        b=gL1iz15W7hOJYBgHVkWFNdPsHKnnhZXrUVcFQAerGnL1CjPzO8ibucd7AU2fP+RQuU
         WZhFiJupEdkvKIR015A994RpvPg1jcrOuFDniyNJHfcHnN0hw0NyLsKAop4b+CmQhk5C
         J/9btnDitArN8fwRDCCswjkorii446nA3jRYhJP259buJ899PSc2N7F7zIe1t0MAoeaK
         JKHEixE2aRiQ4d6CtXuVzx7V+5jPxu8NWCRGZ04aFVVHmhIq/oT9KJIrAkZIP92oEx0E
         RyFw/ncGwE6ClLsEQ1Sbicn5LJVZ+63OAbv39uiOcg+ynpW4dOANqKajrmFBv0+vOrc/
         lHFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200261; x=1796805061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5gszBpIRSUaLeVeYa9wKqzdX2FBxljm5NfcmKVf/pYc=;
        b=UW22qOYcOnze8Db8e4gIx7CSO/y9eVAeqtZTZKBY2+GEIm8AtrnwxeXxHVucArWOXY
         ExXjep2L/8pnVKYWqvBkJqKmCYqRz3GxnXGz1PUNDYDfJ/lIrMFmLe2fba5DXpd4BvIK
         C36VzNQLDsg35kdJP+eE8ZZ2WNY/pKWk34RtilNmiiRJz2+GwBDquEKNHZt8duEiNnC0
         iCASQCOILtPC5ZrBWFiKZ0DLB6wbRY2eQtQ5CK5j5NSwRktwwmdt3tfgXoQi47qEJhlK
         qnvdHEWi6uvuWv6kn7KDgS0qX46lHLoQ91A1UCdoFryZOdITv1n2QLo793sStV0os5Wi
         erqg==
X-Forwarded-Encrypted: i=1; AL+hErF7Jq8CRzo87WfAi3tIP+QwEtolU7HbMvP3Trw+wj+VCKEy9mD4u4w1VcIFTE75lw29i1Op4wAyekUhtOeLzbwy@lists.infradead.org
X-Gm-Message-State: APuU4Z9T7GiO5SGVO1LKZdq6uV2Hc0ZVLRVqAoboXVTm3Cxv6+EzUSYZ
	6l3rGg36ugQfHsD3QfB31Zq8o+FwvozW9yf6Mc4WKSrQh3U40Cr2MpyC
X-Gm-Gg: AZFdTZfBYP+6Ie0qGRcOcf9LBjByXw8WioBsYzxAhx3xibk8gfIt/UEHINml+5yr/1d
	cNnTcytt2862Kr15sUp9PC6ndb9p0XdadiJKAvA0ifSFoVaVz3maz0AWGoBf2xAz2oLb5ybh2eq
	qEVFjx6oDnOorQ2raIL2UvSNYv524j64nO9L5Y0Gqw15fQJlTBc4PgrKitWsSZ61nQtaiWeRyF0
	2XguO5YhkJKq6RftIHmsUY3S8czOUFpniqshEe5td4EH1pGJtvMlZE6qHUTcYYBdBesi67CgHof
	klLGYG6Y15If0kBge+KK4DefdGw9Oq7yk9Z6cNHTL2mCscep+SQUUzqkQJiJL5PNmt2R/UbyIrB
	huEpXKZ3yMfuojyCWA9UMn5jftEayQ+OcIhOeMDBxpz0UJ+K3TtoEygBQqlq2hKoe/KBdQHrvhd
	2fbyrGPMY4g+bOmTXcENHQAyxY+JtbGgBind/eYQ/1kTuV1nUXPd0kx1wgQriuxbNKblQk1bxSk
	sxc6TVDE8K5spN4RzkW6PBULcnsgdZ6QVJjW8oWlwMwznaOYu+ZWYKxaRoDRDQlxgzF49+A0lzY
	EA0fsX8wvUTp+81PIHaA6RZpCeWY8kUwUj59PA==
X-Received: by 2002:a17:90b:2b50:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3b41c98245cmr39743851a91.62.1796200260703;
        Wed, 02 Dec 2026 00:31:00 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.30.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:31:00 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Wed,  2 Dec 2026 16:30:45 +0800
Message-ID: <20261202083046.13304-3-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202083046.13304-1-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_003101_567811_E91CC740 
X-CRM114-Status: UNSURE (   9.71  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the CPU and PMU compatible strings for Phytium FTC310 and
FTC664 ARMv8 cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 Documentation/devicetree/bindings/arm/pmu.yaml  | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70da..658da1fdc4 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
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
2.54.0

