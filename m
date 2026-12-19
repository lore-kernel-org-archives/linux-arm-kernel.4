Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52538606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 15:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EHdC1f5Y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsDKmSIT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x8egbEyfxPk+wTuwc3XMvmDNllnhJGu93VgV81Ft9OI=; b=EHdC1f5Ylqsr4g
	Bm7eYEy/ZchI7rhwBVV4+czviEsapX30s7UJXm8/NFog3M5ENoJaTd3S/VqIqlDQNqUHnP4/P3Ykf
	0By6cKFJyIjaXjN9BZEaywFR42fJfyWW00ZApH1nTSuMCqh7TfJqETa+VVUrhVvlso/wL98Imp+Fr
	3sgIkM/slFyAw3YKDTybdWXIETN6da/Q0pEbQQlV/gt/Bdc7Z7R0Yms+MUa4Vj/ZqMwxxQt/oI+p2
	Ay414JuYW7qfmAVehp14eADyiLhPz9bWh5RIUh4m6+666gYr0GKvIspDtmxrL9mS1UhWgjsoVLILB
	U3RrW5LB87pmjt7AVf5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewlg-000000054DP-0nu5;
	Sat, 19 Dec 2026 15:54:44 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewlc-000000054Bi-02LT
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 15:54:41 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1496149a91.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 07:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695679; x=1798300479; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8egbEyfxPk+wTuwc3XMvmDNllnhJGu93VgV81Ft9OI=;
        b=jsDKmSITOgu+o2EWjkXXMEjy6Ob0B8NMUbncV0tcOYtWi4A6Fvdbu1SLiD0Hiff1bs
         7OJblGmKdzRjuzDbImlaIRKMb2APUXi5WY3Z7xRsMFCfkVL9X1Q/wWORhkIFQRKyeH0l
         ESjP8zHftA+5UBgIlbdqw4PDRF92SS3Ao+9zYrcDUQscottoTKaBXCUPBkMX0h0KggHA
         QS5G9/Ebtel805sNiCCsllFGS0S2Wqk6pJYVwjOe4tiyfZ1M5AdN5sIT9XS/8MwsUtUi
         I4fecDcgu1296M6tETFLIFewo/I7KWf62DwcfZdtzYz9MA87VSw1KNTQgkwbVJV78wDR
         J1YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695679; x=1798300479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8egbEyfxPk+wTuwc3XMvmDNllnhJGu93VgV81Ft9OI=;
        b=z3Phx3mDTQS7/pFOxPn1/a5VqOIZJgVR7Rd7gDV3Bwqdwwo5n5hoKRu/fg125D1gn+
         zuc5fe6ieuplAhxNd0vc6R/mH/UXA+NtYgz/NqG1KhUi+v6wCZB0y2RUQAt2DTeZ79wf
         L9oivsurMSS5nM6YFPhxYHRurqeFR2alyOx1RPifluwBtA1JxFwz3uBITY/eLVDqaMmx
         sXF9BTyTSx3yFrEPxohGnjwJnGpHWk4LP4G9/ued/+k3KEybzdloaztrs1tALUauyD4l
         4cFuesz73QZqszmXnmbGHRnKVZbHER47OKSlCIKVeTmofPPM30DDkU0ld0iLGEfeBObt
         QmpQ==
X-Forwarded-Encrypted: i=1; AL+hErFzKmUbyu2xa5/SAg8TKVUK0QfYMpZ1+WVd5u3ef8V/XOZWJofoFMjuQXmZrYF1EV7vBAsQGaFAaH4wiQ51x8Pc@lists.infradead.org
X-Gm-Message-State: AB4q+uHSpNkDF0+hP3pXvwIft9GoUdycelYSKUlPij5QsRvmCV8XPYcS
	DehLwCboyJOGYlFUa78MF4cz/QjmSdThR/TTB2/u1QYz7hC4nNziCCH7
X-Gm-Gg: AZFdTZeP4MR6gWbV77pDUI7ej1MZgtIFSPTz6c4arKkMCrS0Xo4eDG0hdU3nN1JZOsU
	QtYAUgvlrBmYy3jwVxc0xkmUor97klqLX5mekLLkk/NO4sCGPs2jOEtlFTXzXP9VvbL5uw9xeSC
	hKSVVpPngyplxaklZJYePwFDBNzFSfTQCONQDETpArT2K3YRa3TrtmC1SopOtjKE4DqH7agebq4
	FXv1y7oTt5A2ae03oszxFO7zxzxnsZMkvR9xXk3pgaPNuOKkapPAk4fWKaMePx3BbLE3oEbAoy9
	mlknOxR7sMh8zrWDO1pe0buRrppLaqvUt50JEX+00Nh504oQuyGQjnF8WNh/nUw0FppZwBLlzsi
	N8YZbk/ed1ejZk9DDyqUTzyVXq7uz9Zzqp0MB8YleiqjXhTNTHM4M3kClYnJNlaR28PCMVev2Fj
	aSFbRNV70nQmHPjd1QpCUQKIxMAd/cUqPrqiXiByvrW0Kt4Hc0azXYYZDpV9P0JeIWOaRXrX8Ky
	dhgkT3hzipTuBnJIJi1LjCyd7iuEyHzGxEwZMl3XCyb12hqm1kt3GW/8HJWOwhoKYvU117Fao+1
	Pb7vaHQTooHP7HIeRgEZJoMEtMjT5mApxYYV5+sff9P2Tx+4Xs53ApAheGKMMpxNArNpHnV15mG
	Hovgt
X-Received: by 2002:a17:90b:2643:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3b9b6a89014mr1562537a91.63.1797695679011;
        Sat, 19 Dec 2026 07:54:39 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:38 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/7] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Sat, 19 Dec 2026 23:54:00 +0800
Message-ID: <20261219155405.37268-3-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_075440_136576_428D52BB 
X-CRM114-Status: GOOD (  10.43  )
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd..658da1fdc4ff 100644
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
-- 
2.54.0 (Apple Git-157)


