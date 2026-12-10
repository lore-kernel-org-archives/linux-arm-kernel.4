Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29D4606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zWUt8tw1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKYyhitT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=; b=zWUt8tw1ynZUR3
	f3+uJ1WzwXQCy/+U6pZtxoFXGcz5+SH4QyrevoqZqOpkw6KulO/qXdYvq9hG8tVCBShT2UBoR7XTW
	2pPsTExTyAwMQecQRJsZKLqYw4Iabsix9TQKAlL+v0UqDzIeygqj36PiA9X+FzevwIrwdyUFBbhM6
	Ha0dmV1/BNgVu3z6b155Y8uivPrVu7iuiUOKeYxu5MCmScfecQ1kXV9OxwyU4d3FI5EMtULFntM0G
	Y6Q9HF89sMlg5JZpEAH8rG16OaIbtD354smzpK3VEJmqKc2A9YAmhseK5uGNiC4UreSvWhmGLdTuj
	qTxiniXUzohicqeKARcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg3x-0000000Fj9L-3cFS;
	Thu, 10 Dec 2026 15:28:05 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg3v-0000000Fj76-0ocp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:28:04 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f02f04a426so20213995ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916482; x=1797521282; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
        b=sKYyhitTe+SMxLP22/++ta60hF3GnWBHTVHO0Iiv9r8Gi0wWU0Qda22xGpf54ZxIE5
         xMjc+cIWLECsl2V/XrSs6+qZlzMsNcRC2G47d2kHROouZ5PxrKnMCYw+EtbXQXjWUwW9
         Q2J/GthvT17O0XcNovYlECsvtW9ax3GkZ78so3/k/GeoT+rF4Y9oqtHgrvRPzFJFEsQh
         pAny0uxgVjhQtvrYBAS/z9KbpQWsHBlccfb5vXi3ek0XF3nqHBAjbEBB9Pn/jSvGBHBJ
         +Ma6lalnuikZkhE6b/pyQozfOiX9L+uGxFynUgRc5PZrUWS4EAjNRO06i17Jgqe6c6Fx
         InfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916482; x=1797521282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
        b=SL8KNTbK9SDD4Cy/Bryu2HCB9LX5bgWfucpihX9CbIlzP4rNhGUNR357xebKlI/ywt
         RHDAdiiRRKnPODGvCWYDi2sacGGELQE+Sz93WCJiLSx+UBLrPgIBWDZ6fbzbUjT9lH9o
         bGIYe0gLiZHJASvytvPl3fgIa9+x+Y0R++whxrUw3ehyZhaXVocrsUP5pGf669Op9biS
         eYPdkKkrz232cssHDElOfY12e1DZvFLe5Fz0SYztaeoOEMsg79k9Mm/G9YoOQy7ElSsO
         ad1iYusjVSoObGx4QjaNbozTyPi18vlqX8wLsZZc3JhvtQHKCKRJGTv5nOhV/j+0w0RJ
         Oh3g==
X-Forwarded-Encrypted: i=1; AL+hErF9e84C+BBY3lY5/PB41tdiEjGEgHAxAjNVCSjNFRy1eEQ4u1/C/I/BbMBVocbKn2g1sNzHt95MsvhKhQpYVwEH@lists.infradead.org
X-Gm-Message-State: AB4q+uEXXIE/LzlHnCfd8bNzWHQF7HPG00cWxvxTpR0G5kbTjEVo3ECT
	5tzmUxOAlrDfsdp9fLYhmKyVW9/yA9/sBZcIwG4Fc6noneqFuZX9vsfm
X-Gm-Gg: AZFdTZd9JN/wRJy/eA6l85yJwXcmF+8cnG5drMrU6YDhtmY7vId6AXt8Dawx2LzRh6T
	LrmAon7QIOrmAarYUehLrrfQo6tw7WT+wSXBXsQAHfR2bXOIWvA8Pw43UAfDEJyEZnNPZADJqef
	B+V70EecRT/NxJlufpTiATv6uVCNnF7hNiqTDnfl3V885+b3chRZiMrg4ZUkO+6QxhmDDANeDik
	GAT1iV0XoB47OriwklvtGmCWG/WG38ZJ9+VcP8uF45doYjUyMMegpqvmQ2b2Pkq8L+fJuK4S2wL
	KpojCqlsF08aJs70ld8XWqt25OTEz5W1Gq0UfKwQ/egn/VkJx6eYMRSG9LaZZr9zDWT82ho72UM
	6aKIUm+XdWV+eHYoLJsm7hkTdNpr+Gl+PbCxkU8AXRJFyxTXJ1PO9alK+X1rPa6BawIl0f2KMY1
	RhRvuCU4saEGrMPuetWfGpKPDbN05HTVOZTh9b7T0hjcexHed28F14M9qr+YukSUybhKhny7Iq9
	1d7rlmjAMLqcG75QCGra/hj29+pRebgHBMG7hIG4KaS0wGRNt6YHyaI92vWPMk/FQxvXhGuRLwC
	7/qxkP9qZJeOUGntISfFoLo=
X-Received: by 2002:a17:903:1aa8:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f42c56a545mr63596245ad.41.1796916482431;
        Thu, 10 Dec 2026 07:28:02 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:02 -0800 (PST)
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
Subject: [PATCH v4 3/9] dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
Date: Thu, 10 Dec 2026 23:27:25 +0800
Message-ID: <20261210152731.95070-4-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072803_283078_23C56087 
X-CRM114-Status: UNSURE (   9.61  )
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

Document the PMU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/pmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcdacf..49976c889f123 100644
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


