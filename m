Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373F7606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P/F/YNay;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWPRHV+Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=; b=P/F/YNayQc3H0V
	Jgq8WSPCiwsjCadY9UMHnX16YJrI/lQpnJyBOnbf9c0HUmBnDAl066j3d3Hn/6hblOvgZqLvW5peO
	8MnjyupIY/8QetlW8hse10eYn03ZGVYDh8JDBja55e9QsQSM5TsH+8IT8DHj3MhheicjHNWQMeQxA
	DSkfqeYo8jsFwJfrBJN3BHXvGZZt2yJ8ZFdEoCsdJqGss9aZFgL6aP30Sl3jsX9XTHcTEKlwe14Oy
	maNprBuRicmJIDmFnSXdDGiEZMkjHxYOd0Ix+VqojP5U8uRPaM5Rw1WkgiNurz64eUUqvFgN3d3y2
	9CpBhzbeQmh7sTXEIi9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1l-0000000FTBm-01gn;
	Thu, 10 Dec 2026 14:21:45 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1e-0000000FT29-1AUp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:41 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so7064115e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912497; x=1797517297; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=fWPRHV+YqzkvLlcj/Xh3kOlF6G2xxDsQLe2qLPaG0Kk9LpF0P7YYVkFmheuknyUKk4
         hm2v+Hc9uTRiEJFjyvyilBZUeU3t52wgEcVHiLpLqjwE9T84nIkvuOMpGMXmtOFQgHby
         4OLaJNZHoAuYW4JgMoYUm0KXY6OActS6dcBBW0mUGOHEGGoaIZuCoGR0y3KP8iaexaUQ
         3TalAxhM2nWHdO9oEjf9WL05edrX3q+JQ5JYwpfGwLJax63yLjpgp1MM8h7+7HEPz9yW
         C7Oug0pEeXvMA7x/3Mpre3petELgigms20mWSmWQWpo/e3zAuHwv+VZFlueur7WrUZdZ
         laeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912497; x=1797517297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=jGM9Rr33qlC63LI9OC8p6CxQewdWqvRmrwY7EQfAdPwyiV/cS9sKAHG/+/vtskRlBv
         ZD0vKzzXas7l+cGV0S8kOiBp/q4b/EVLuDrG5QsOfqRWcJezRuc1YUjzM+oR0G/jCnT0
         tqLMD4Mouke0xW7F9Glp+Jw7Rii4Hu52A7vgY5iGi5c4u0f51LJk8DHOMKLYkFNvhXjk
         J0I2wDueZHrZNa3rb45YORIXpyR63w/AvDiWzL4yeLYbbMiKr4+xqK25/8ThFyOoFfZo
         28nc+4Ac9kKwBZe8Nrd6cuVdQr2+A6Jr+ohU2nM7+K1DPigydcC82mR5BGRbAQ5Qx+Ug
         F0Gw==
X-Forwarded-Encrypted: i=1; AL+hErGlDxVSXNEoEaHrIeS2PZ8h1z3JrQ6x9tez+aVGXPyBHxN7WDfdPxpFTrS20HKi8p+y0mONirPvWFhWTejDmyoM@lists.infradead.org
X-Gm-Message-State: APuU4Z/s1mG2lPvBK19aFL5y8z8qdTB/V5W+RcsWo+X5SDX/skj14LXM
	UDQ4athbAqiCahav8eNHZX/A8d7dnbn7RCK+/alSrcyR1fV6l/Da8Ydx
X-Gm-Gg: AZFdTZfu/d/k+rOr2+EooEg7aKHA0Up4nF2G0+0+PIQZ1pmKbseuWz6RRWzg877A8v/
	jkg45QKZvfMsLsPdpiGGGBul3K8bJ9EQQkjpLQzx0CkLwHEM6VQmjaqIiF0AM7L9bxGcS5kA4K7
	CFbDovifqx8k3GTXJeWC7jJQwx9OhHY+cxEFrVJ3tDjMpeQvMg+gRrKKQm7zIdJc6K1+d80MFxs
	IYlM8LhyqibxpyX6iJiIS3nx7abwI77PaP5lru+RWyOQQxLxVkJ/eKI5eNlYWFUBMAFQ3w2a4pk
	KHhERCSUVyMTXoSdD8C/RbFoluBqtiPfpklsQ+4kK1Isu2yamFIRoRppI/kRSPpMZsbXKsO7oME
	0zJ6a84pSE1aEVHe4W38diQ8f4vXoOElQlXTDNZnB772upid5N/90B4cWMueidUcOlGGuUEZXC4
	oHjnWYOD5qFHW80Bm2kFypW1o+830DoBBDHsCpM49dXP9B8692k+xSYxAU0FjhpT3ootutXHbAM
	xlzgaMB9g87y2UhFC17uM7QS9SN5RWmmcF4ApzmNvRoGZAUFO4JOouEmcQv2nCgjR7993Fg1l63
	llkATNxmBbRXA/QpC7njAhwC71QpSTuiJTmIh/mmbilC4Lx//JT0MdCaIk7qb2hoDe6DIre6NdI
	cR22kJDSBh1SlZc3H1Kvh+w==
X-Received: by 2002:a05:600c:8107:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bc0eccb770mr115312895e9.2.1796912496658;
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:46 +0000
Subject: [PATCH v5 06/10] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-halliday-dts-v5-6-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1025;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gx6+oorRYQxdJ88+wpQwCGVo7rFRDE93IJC+jVTJI3c=;
 b=vHyrGsk8Xs5lXX4jMu9nh5UixIweBLHnMc7a5tiyvLVlsp/HQWXzPE+Xg5c0XnR2vmx9cttVU
 EQnauaOZ+8kB8pyGeG1XUdUJooBllDvU0xQYYE6QdPLUS2OdrrkToME
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062138_382733_47D2FF1D 
X-CRM114-Status: UNSURE (   9.06  )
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

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 51068bfc7af6..233edc9afcd5 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -15,6 +15,7 @@ properties:
       - enum:
           - qcom,eliza-inline-crypto-engine
           - qcom,glymur-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,ipq5210-inline-crypto-engine
           - qcom,ipq5424-inline-crypto-engine

-- 
2.56.1


