Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51848606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 06:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D1pDoUon;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuVPq0Us
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x5YwNgddURCa60u6WnKh6DaFgzcBMtDCkMTo9y7dYns=; b=D1pDoUonUPPw4VPEwYIt0QnpDV
	3EMSWF9cE6zfkh/FySxQ1zCVghAvHnHHSU4UEHYzz9cIE5ezaOC2EeAyDMaMI5fultCpxcPxqaHlC
	pkU6CBD+G/DDSBX7pNppUqZQ5Ql0TINyuKRGTQhhD375wU+jqsJfmRII+S7v3l54Zis9RzCbrDjCG
	tq5Lcp8/uEIe3U+Rq9GbqsEw2MPqgpjnRlsb/SPfo4Q8ucdDYgtDsn3uBlyzL2Z9jmZzgw2qeqIiW
	v0/eNZC9hoPNhIFzuTRWTvYtgIXiUKdGWfmon16PqXBKk72IJ8BzsJNnhEjZ34J2+x7mvhgTdeIXL
	aXsbm3Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBCz-0000000Axyz-4446;
	Wed, 09 Dec 2026 06:31:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBCv-0000000Axx3-2I3X;
	Wed, 09 Dec 2026 06:31:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B95A061D89;
	Wed,  9 Dec 2026 06:31:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796797876;
	b=FtyjzZy/GEIZ1TwIErPYsQJ8jzP3bwmVLx4wX47XYOeV5TiSHaKYeYLTvUMH5fBvZcGv
	 DRWDYRX5LQNntvD3i1BokoDzJKrqjWVZ4XDnQ7TNc8TkSOgtg23HCVpK6/Z97/v/VCtEN
	 kLuXD90R/JT0AafXbqvgQ8lpJ1tkOZS3bW688opUMRnqf+YndqKAs/8w7YyoUYi+15iBn
	 0U0/vQ6BUPrTqAbdJ4MwpsJYx/YJrW0fCSeDOdagn/brYzz79GZdstHa52SHt+44KJ4B5
	 97KmsyL+nU9MtsgEEiUFyMdgt7KVH128IeN+sQX/H7a7l/5d1qN3Gdwkfxj+Ilif0MA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796797876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x5YwNgddURCa60u6WnKh6DaFgzcBMtDCkMTo9y7dYns=;
	b=3G8IOsdpiUczq0zRlc/ucJ8QmpQn1FrfQEscc8H5Dd9Sn1N6GSUKy1yj6rEgLszTiqtj
	 qTmp4RpPrKXNb5F5lOSd5EUq6YCY3NpEYR3p9GqTtkQTvz6rDXji0OMQC/0ijXj3PgV33
	 msqZzeQP4YeGducgcbf1vlNU7YNHlGFbKQtesafXoZlwDNU3gOOvWTfNdWrDNFy64ptf9
	 9vVWWX760leg+u9+FtWF52ArlTcd+0JXBiKzaJltXJg9pTR/G43LMq2POPziU4lR9pOOE
	 bHf9xSJYE0n68OldXEEOEyLMXcurXn97SNGwczYm4a8Qe3QbjOyWdgQpWn+3BrL2OWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E08A41F00A11;
	Wed,  9 Dec 2026 06:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797876;
	bh=x5YwNgddURCa60u6WnKh6DaFgzcBMtDCkMTo9y7dYns=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WuVPq0UskElVHr2bBil9QgO3HSDhx9A0a04dbHqsHWfgeCfJ4WGQscRqeUuAT/wdP
	 skQJTdt1TRqCcmnrqg+FL90nyJx2uR3AsjfesR5oMujN9bLVNbneQY9uoOqK170fzY
	 KTVnmO6jN61GuguCR1i0cGpozNALtjZ+nVXPOft3gnUxLacNxx5pxupEpi+NTDmBV/
	 dAwyzCa7S1iQD1tqm3CY8l2F0nfREAPWcL1a+Os5j2fvZ8HzQLTNiuCCUmpLgSd18f
	 IOKupB23Y5c5i+92alWUf2yUEeVV8OOiT5rD1e6uO/65VOXFpynAetBsnedeOdZiHZ
	 2wodZpQCn/qNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E2235175F;
	Wed,  9 Dec 2026 06:31:15 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Wed, 09 Dec 2026 06:30:52 +0000
Subject: [PATCH v3 1/3] dt-bindings: thermal: amlogic: Add compatible
 string for C3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-c3-thermal-v3-1-cbf64958257c@amlogic.com>
References: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
In-Reply-To: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Liming Xue <liming.xue@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797873; l=913;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=J/w87uliXI0xyAfTUiq1B1N9YGVHIvcgLGXxO9PbVK0=;
 b=J+Izl9XSV8nNyrQDjvDekj4nqbJ4K4ik4NwErtJg/1NnwFfUIk5pJGdrgoTyZCuPtt0TWv3FV
 dBFLDXM+fIzAzlhl99019pxfbMcTBTgO6viGlpoXHfJ3qfMGzQ/j2c6
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: xianwei.zhao@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add the compatible properties for Amlogic C3 SoC family.
C3 family supports only one thermal node - CPU thermal
sensor.

Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
index e72cb39ac635..ec9fc0399d4c 100644
--- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
@@ -24,6 +24,7 @@ properties:
       - enum:
           - amlogic,a1-cpu-thermal
           - amlogic,t7-thermal
+          - amlogic,c3-cpu-thermal
 
   reg:
     maxItems: 1

-- 
2.52.0



