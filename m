Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8E5606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fDlMf5dd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AOIYPgk+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fXEHMYnwlitoQQV4bz6xwNbHOnxB3JrI0KmlUesZ0Uk=; b=fDlMf5dduI3SUi
	s0N7ikAd+fqvFkWPqHysQQoP2p59MjHHWIL65rl3Ni7WVA779Q5xFi/oqpHz0LndxxAXZs8/N/h/P
	S+xJRKL5NnMIyhYBGF8wl+ndO3Si/zwO8jKFAxN4wa0/YlvWfS2iG+Zf8Z94E3RIUNuyU30djyU0B
	je2wp5gTzlp8sHVePJo4YgLfouqcpXjw6YV7fVSJLaZdDWf+Z5GwxUH8cz6GFtzbp3mNJJ+6hNO1r
	zfM03yPAEcavQQlJ7QW9d7fH4tYd1im9Y43PcdWbXtbyPrdWCUhBrrs8h7VsQdRJpiFTHoOGQo5EL
	rin1CDcsOtIBA62iC39A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyU-00000005CGE-15k5;
	Wed, 30 Dec 2026 08:23:58 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyI-00000005C9e-3iYE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:23:48 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4f16b711e33so1769522f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 00:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619025; x=1799223825; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fXEHMYnwlitoQQV4bz6xwNbHOnxB3JrI0KmlUesZ0Uk=;
        b=AOIYPgk+9KrPx049D/N8PP29Q/oXkURFbNV7W1WLradg1amUFEEbZOCj5gdPnCHDPq
         CKS3qIHVaNBWxRlZwfJfngXhf3fhTmHFiBitvX5pgMQEwbWqB6CF/u4G6Hi2bTNuqz8G
         knGPNUv5fyV/t0ICIVB9vJPXMecJuKPPpmch8kAjDn8f/i7K3aNLz7fZQM+CVj9QDro/
         GUErQ+Lz07NGAI2rxJ1KOT//vL59nB2OD74YS5t35lw2rPROtIi4eXBmEicaakH4GF9V
         Ip2GP8KMAHiewEj/xXKDYqlaXyuzyUr29tRRfookP4Z5JDNQgHTouh7SyYuIsZyoykNO
         9A0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619025; x=1799223825;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXEHMYnwlitoQQV4bz6xwNbHOnxB3JrI0KmlUesZ0Uk=;
        b=K7Wlm1bUNmK0Q3gAEzcrHvST/l8AtxgT7hyz56x/JyvwhopZGeCRvoWsE21sknQH4J
         xItUzmSC1sxoguPL5ixJJIEh0SBTSQXB3RPkgQezcS+cKn+sMRBD9JhscWVnbQtERmPa
         6t7WHPx0yRkK8U/swW8/2EowXJCtvPA4XBD0m0COqb676P2pUkvWmLqS4W/+n/AAT7e1
         XSkPxNH4bIzr3TWAoFTR+32CbUKcznemNAu030YjrofVfyezFbPz15LhsObY41PTgav2
         RwzvAyM0p1iZ6UdGgI+N/JkszEMcOi6mnCI4oQv+yVcKrj1smGSKSe0PII9zJo4Pd+bL
         puCA==
X-Forwarded-Encrypted: i=1; AL+hErFjsCCtAVsqBdvaU+t0gTRTD1hsJqyk1wL0UW+FAccHohnICumyElhZpJV2Nhr4Le3C/ei1B6BGb15a+PkJbPBk@lists.infradead.org
X-Gm-Message-State: AB4q+uHSyti9cVeBxZxyqSQylfcgmF85vK6bhcd2n5imV4i/rijycdSb
	4X1tZCtdrN7UHBDiLPuaX5pSxiQPnw0jWWYUhZzsZhqAiwNDCdO7oOfU
X-Gm-Gg: AZFdTZfw/5t7AQSgJuIJ/Ia8T1tJJ0qEmr0unh1ciJ3TNELIxtBpSHl5Ay/OY5Cl8qN
	4UcwKS6gsUFt0e8q0pUIkq3/4cG5E6Gt6gLbQJ62g2K93yqCAPYAO+C/ROaAylvaV9yY240aeUT
	RU4IQ2xrUbvjORS3dGhfI1PNO3ObYBikvjI4WMWzlZFXs+e4iOkRM223N+indlcOGBZLg+YxnLj
	wVpp1NjLbswTCoOvMPuZm+RfknsAf/TkqOUAKG0pJnASgWhv4s5OzYvi7z8nr3wjwlJul/NFBbo
	8v6h3Nqtje04RmPxBtj37g0tP/zN29k03MwMjsOH3KJY9q50G0nGI0jh0oXlmLtx4fEhsVKQ/jl
	lfzFNWM1oQiIXq8rrIJJaiJQFVUptP4Wmcp+INd1CnnsVFuFKfAgZSZIedknzfFAVN70j/ZWYpP
	TpsoBfL6GB+ITQrBKBHCjRaX9A4k/ABAOMOduYp9A7jVZkRQ7Cakg7ri1A1oP6PA/f6sG7AEsZe
	jz7sjcK6av2aYpslrN9jl/7NTN3O5HXAvnc47iJ6U6BuuNucyvKbdJ94Lt2fp7OKw+nRQEDH0j3
	tr371LsKc86//UYcHTI1fmsxlX3FusyvQXi/eLi2oGV5uyl0
X-Received: by 2002:a5d:588d:0:b0:4ed:e0f1:11d8 with SMTP id ffacd0b85a97d-4effbcc1aabmr40235452f8f.27.1798619024929;
        Wed, 30 Dec 2026 00:23:44 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:44 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Date: Wed, 30 Dec 2026 09:23:29 +0100
Subject: [PATCH v5 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-magicsee-c400-plus-v5-2-6e6472dd33ee@gmail.com>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
In-Reply-To: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_002346_944056_831BF9FE 
X-CRM114-Status: UNSURE (   8.52  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the board compatible for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box.

Signed-off-by: Josema <jomadeto@gmail.com>
---
 Documentation/devicetree/bindings/arm/amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic.yaml b/Documentation/devicetree/bindings/arm/amlogic.yaml
index 3c732230bfa1..5e734be14b45 100644
--- a/Documentation/devicetree/bindings/arm/amlogic.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic.yaml
@@ -133,6 +133,7 @@ properties:
               - khadas,vim2
               - kingnovel,r-box-pro
               - libretech,aml-s912-pc
+              - magicsee,c400-plus
               - minix,neo-u9h
               - nexbox,a1
               - oranth,tx9-pro

-- 
2.98.0


