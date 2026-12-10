Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2CD4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kUzJmPL1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdrkQRkZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=; b=kUzJmPL1LCRwBo
	gpZj0cY/+dpJJmCbs0dU0TRgcdCLYg3yzUjSEdjthC39mL4dqtTVggfp43qgllw98P2irKc1qJ10c
	obifv0fqhtAvWlx6mvepFOz9sA6wptEfZeL7faicN0o/r8vUFAXJNIY89Vg97VG3sLbm8QGVVZGkb
	pPG3hX7tSC/PsHEokWC7pCzNKV6YkR8QuIpQq8A8KNMuUaXmBPxXBm7NnsWSfMnoP1sCDlG2Kcc9d
	zLi0wE26tcEG5tnkSFR/FS3wwhSNJiJsB06dAMnWedy93IVWscZ05NkzPZ9gtE/O1iLrbsMMP+P/D
	M/5F2U63S4QAX5Rskamg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg3r-0000000Fj4G-2rYm;
	Thu, 10 Dec 2026 15:27:59 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg3o-0000000Fj2t-3aJf
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:27:57 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f402a5e13bso12797915ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916476; x=1797521276; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
        b=YdrkQRkZ/QE/nSNJgjo/FTMJdJYnsYHGiUsbm1GZ+S2PEXaiM9xqBg4IgcdLHlPeXV
         a/3uGjPz9Nf2d99oq8De4M2x/1pDB08/AWvQx8nYbFjuBRxN5r7jJohIPvgBRZnWQcrN
         atNnv9yhRkIxkazbJCtn6oc7oIAolI73AQ2nMnCba6OYapfY1Wse0sQbh7+Asw5QD7yt
         MBUoVbL/lwvJfWUB0K1Uv4wSuqUnio5JzGN68EeEvVcn0RkWm/HOtOKwQ3z8M8MKCvAn
         j5ZGhs4YtndJWkGhsXjQDFQIMXSiER1yft3s5h+4nigWFW8Iba+AprGu7QE+GVic3q9I
         lj/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916476; x=1797521276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
        b=0FWuu9FN+Z9ymqeRT573jh5A5Vz1bjMP0gYK6sLvU8u/YUibOTmls5a8a6jhqIE0jm
         25IoDWsCAxybZkPiBmKxO+Xi/jXYPTmJUxtB6ZYbHlrQLJP+RBGgTu0QstfWBz2ZrjFg
         cWQl4ijqNnO8fEdRGiL0bcFj4UTeYOU25ie/Rv9uGJZUueVEkI8Ybr87aiy3pILfR3Us
         KniK4RTU+rOWPnSmvJwJp7EXL5LyMYaVa3u1RvL6T4YPf4d5YHrIdxwUyMYQp9jIzPNv
         4jlIjdhtQFQ8Q5l6k2sZoOLen8HL1FyiqekRxY8LNCBn47V6VFp1q1QCG4OWNa2D3Kg1
         Utfw==
X-Forwarded-Encrypted: i=1; AL+hErFoTWcqnkygqc9gcCa8kIFb651KFAlQWOm2ruVBGBuJ4TiBwkg7TwrGH/k8RrZMvMtztVNUarxoHXKL/HG8mtFZ@lists.infradead.org
X-Gm-Message-State: AB4q+uE6MPBIXzGoxXD4CJS6Jyzm5BJ4rZFg/XT2cDrao8LpRk1lZZKS
	pbqUVPxQv+RNC7hf6epkHGcPCFGK3xKbEaPyQmvYkvTlQfonMnpQnf4Q
X-Gm-Gg: AZFdTZcFD7p5M5wSM7Dz9CwkI7KHqJESV5B0nu7zY1BUoCouRx7zQ8cFM6aOXTdodLS
	k5xrXsAzgHFnRsUQPV85UB0a0w4rBSjTIA58KRxL/FnSTiiX2Fc2aNiKF2a5UPjR+9t028SnqEC
	BkTbk5fVi/TzMWnmQNgdghKp/qS/cr2ZEvll834byVQNmQ6BJcPRoImbG9dug/uGCqVM01IG+bE
	L276/dkTNfIzxQ1vAi1wSeg+aqVcNJxEWd3Fh9+wGVxiBxlRoFuTzEA+SU1QgvoUYGBsgBd4VsF
	rlXCxr7IAXe/AGd9yczHBsmpxN4UODz9ni8JhyHlzVYF9NPsCJq5/w2U1lZerbGYLh5pBB7DLtQ
	cb5/PgtYGcJUf9Okuh3eAGLBsfZZGWUeZ3+eDS5b+G/m9v1+BgEujcd/B0hDsTW/yRqmQk6T8r3
	lLUxkLsQOmbfs/UXNrAtarJS/9UvBjZqEG8GXo9Db7tn4NJYW/YsCTJsBnqP3RYSYPw6ezqhIzj
	X8o9X/k3XDqGXXBHPVXGkPYt7EiXpaRuWoklxr6RLf+GwzczI5S8mEUx1Vs2q0JrjAW1V6ORUJk
	e/DWpxxGazlmRe5tvproS2M=
X-Received: by 2002:a17:902:e5c4:b0:2ef:d82a:e148 with SMTP id d9443c01a7336-2f42c42aad8mr70175385ad.41.1796916475809;
        Thu, 10 Dec 2026 07:27:55 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:55 -0800 (PST)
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
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 2/9] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Thu, 10 Dec 2026 23:27:24 +0800
Message-ID: <20261210152731.95070-3-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072756_897094_FB6C0516 
X-CRM114-Status: UNSURE (   9.51  )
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd9..658da1fdc4ff3 100644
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
2.47.3


