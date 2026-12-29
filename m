Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FAD606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TvrYT4ko;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=R8ehbRnX;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cFJnkd52
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=; b=TvrYT4koE5ztn5
	A4dornEdr6w89mFrE1QaDC98So/ulP5Jex+bRQ70wMuBANn3zH/+aGfj2ZtNOXpZFGhaUbcJ+WkXw
	gEd+XrT3LgBntRundTI3hI5ijcdzZdqv2zE/Cd8RAxsz7NQvVRTY0+Mhi8kfwnY5iiswwqV36vngR
	1CL9ZcFEiAoHXhR2fjSKMy/D+y++LiLInA4ejno7S97yG+BGDg2BZUonq3YR416A/2C6QzeIe00Te
	MEbTwT69kbh2nH7fb1dt3+YZ/GIQipxXush9NFNYt7orihZ7qw6ozOEVCjz6/QI3RKZI+YtoavemY
	i7b8UifB33FehpVJOJ7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcr-00000003sQe-01mc;
	Tue, 29 Dec 2026 11:44:21 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVco-00000003sMS-1he9
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 29 Dec 2026 11:44:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=; b=R8ehbRnX/mUPLGsK+B142NmRo+
	raSPDn1FzM3qQqApWrshxeVovRCTpv9AX59v5oVRfC1XyyUrWZ660Sp6QRoxwYwrBJ4aT6UYK7l55
	goMUeMzUqGsOPr2kXMkU0fGn1o1ln7WF7oJb91rtEbgm2r2rBAU9PqFPbuieMhnUJCxoMXCoO94wa
	qf4LJ/1q3uSeQiqHB5LOZtbS9C7JWF3apBVLBkIfddRCDGm3g4sOqUIIaFJvojqsgLP6zHNYppqD+
	XK/KW1pRgqtD9nt+Gq40mCstug1+vCC0Y/Qq5Zt7iERVusJWYFeaIBhiQboNVb7JLcVJnpPEYouIu
	qJXYe19Q==;
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcg-0000000FZhc-22jD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:44:17 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so40602105e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544648; x=1799149448; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
        b=cFJnkd52b/I0RK23doagZuyCA1wMztdUTgkfqh8jd6SKLuyMvpxNdroAqBu+lFZ8wq
         NYQQojnTbI1wU5Kpwi9Or2kG2lB7L7K/3NkWNPX6bOnd8UW9R3U2H/ubYIbT97pnK2xf
         B5NFcGiFjaj9vKwe7geK/B1SqcaLdVELVEe/LGkfRco9VT9TH5oNo3WYrQXa1mEghRQK
         b8IJvNL/bHSk2GZ6y7752E4igTwiU4yCP9Jt05aK7pMwI8Ku+/j/ywqUMuLjwR45wYRm
         IL1i5wOre6+Na9wlXJrJhNUnZieiRcRu61Pbt+iSCmXBpRiFfkA8hX/q4TFLaDq3f7s/
         4KyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544648; x=1799149448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
        b=RV9peqzH2Z1/OgJ9ydKH6R63PWJAH3eHx03ADrge4eiypT2ttu5ZqzHn6pm+71RGcQ
         9hOg80F5YaJB/jdEQgwFzZ2YZmxZosS2sORYks8XIfNKFQBxozXM+9yJEBzUPT8EvCCT
         X6bHyxOmtl1YuafQp2lP9ZjM6l0+TMOsSH4aiCz0Kui680dBj5R7BJzGcZLKMee6OLAu
         FJFwRqpky5+uOJJ/sSYQUQYXXt7vMn7EBjuFtMI6FuAKjkByNV0RWGs/R8GvOSkYN5Om
         sE5uWAsLLm1tpF/o1kkSO64Hf0AULEqrEZcvfgLwxu6qJZZnyLABt1cYTi7497TroEsm
         GOjA==
X-Forwarded-Encrypted: i=1; AL+hErGqXkbHEsLeD1NH7g65YAn9GhVsD+TfuMyAr7FQEIfDv1y+/j1H4t20nKRa7UrJSH5pSfjEy/EUhG3uuWaXHJ2O@lists.infradead.org
X-Gm-Message-State: AB4q+uFpn2DTW3eSRSa12n6z1TsNMzQVISG+mFb0+d8FqsQVqUMx2Fpx
	01SfSzy/+1lqKMyEaHE51uD2wlF8zH149Jihjz4njnrLVjFXzRWdGh1FQ0hsoITl7I8=
X-Gm-Gg: AZFdTZfERCCBBPZBVhqu0GSJY5qgVm0KmvrRJ0Q+7TsK3YpUklLajVV8i4tA9jM6hHj
	GimgVaOwQbMzl6gB0O61A5QokAGwoJaYx/UFRhASnCZ2qK6Q/+Qld1vfU9+CvXRksLFxC1udXrZ
	SMx32XLZ9WUbAH5Bxu5k+jjVQ6hYdKoOV25cKZsxyom1pV/ozDqrWlDxryoP6H+nTrAT8wq/SZ9
	uvZJ1e0B0anVw88rOaKJm/FQeyqxjjwvP5wXre3I2qABEgdGrFWvEmL/STMO7uJQn5evEPPf+QK
	+qdrLJSsAAKyiUAQxFEXYcbHYn3dRN8Uyf2NppMZU509NouXcQC6c61WKjGjvuNvifLn/cu+2op
	zz3iat2rrYGjoeJimjCpW9eDuovnssArUM7g5OQctB362FUd9ToFnk3ABDEWReD7mSatmV7HGDj
	kf22WLH5F5xTUgH4UXAx3On0G9Utku3a+WKkFR8OvLxrt5maYreRh6zfmMFUIOBnDPvJdUq/jaX
	ktb4IEqrhoq21/5vBBg7iPkkcv2gzjCYKTy4K4eCIhYxOP3477lvNRubY0B9wdSttSRjEoHvFj8
	bc1ZV13vhE83oYmxqq0vQF2DNdIqm0y39IuXWQnAdb5vTIPXRYKS3NfBkffHoKfiELXscnnOUjY
	24znq2Vbhm4b9vx+HQLw1Duy0229kHKzLOKoJ1lfpGP9JxvjdMgzhUXINZ/M0YJ0IDP7pWSiupS
	IeseQ=
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr367302685e9.24.1798544647839;
        Tue, 29 Dec 2026 03:44:07 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm775495545e9.9.2026.12.29.03.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:44:07 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:44:04 +0100
Subject: [PATCH 1/2] dt-bindings: clock: meson: Add S7 audio clock
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-s7-audio-clk-v1-1-3e46e97f5e82@baylibre.com>
References: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
In-Reply-To: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chuan Liu <chuan.liu@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
 Jiebing Chen <jiebing.chen@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_114413_273707_0E9AA1FB 
X-CRM114-Status: GOOD (  10.80  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The S7 audio clock controller derives from the S4 one, but it has no
PDM, eARC RX or audio top clock selection, so it can't use the S4
compatible.

Add a compatible for it. Like on S4, the controller sits in a power
domain and provides resets.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
index 75ddaf8d8091..a1b32c20c209 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
@@ -21,6 +21,7 @@ properties:
       - amlogic,axg-audio-clkc
       - amlogic,g12a-audio-clkc
       - amlogic,s4-audio-clkc
+      - amlogic,s7-audio-clkc
       - amlogic,sm1-audio-clkc
 
   '#clock-cells':
@@ -120,6 +121,7 @@ allOf:
             enum:
               - amlogic,g12a-audio-clkc
               - amlogic,s4-audio-clkc
+              - amlogic,s7-audio-clkc
               - amlogic,sm1-audio-clkc
     then:
       required:
@@ -133,6 +135,7 @@ allOf:
           contains:
             enum:
               - amlogic,s4-audio-clkc
+              - amlogic,s7-audio-clkc
     then:
       required:
         - power-domains

-- 
2.56.1


