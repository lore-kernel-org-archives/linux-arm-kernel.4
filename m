Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64B1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 02:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LIAtLx+W;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oc2igvDk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=; b=LIAtLx+WvYPw/3
	WgCqy5R/MQwuwyMvx7x9TsIwG+CiZPNdVl63pwh4v0DcR2tE2NCz0h0S/9jD0LuI/3gaN3ERpa++V
	1CFLPcLx0cjOks8f7eqHH8BxBA4mxZ58IgDpZlo0mveEUpg+hCdvNCzXg1IEGpKUUSUSK3M081+ov
	/gkVjIUGuytK+TiBy8E7rzkoYSA7AJ1ZkZyo1jXfeQenjKdC+Hg/a3GsZG7H1QSYnZ/t2mXq83jy5
	9GIk4zxfbF00lEBBxxWrzZlgKU8c3hnGsB2EBRTCCSxlpJ94CuAtZw5ofpaRAzUgA941JIJM8f2ke
	b7EGObqmem9EL6QLAvjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqIm-0000000H5jm-2Rgt;
	Fri, 11 Dec 2026 02:24:04 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqIk-0000000H5ig-1QsH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 02:24:03 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1290958c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955841; x=1797560641; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
        b=Oc2igvDkP/8cajSCG3Z7izoXLtE+7q2s1432JQEjzMptkyvZO6tDUsGUDT1khBXYZR
         S/OcStGIjwAVrUcpul3Hvlo0FTS0jE8TDt1/1TEAjaEnUsDBbTAKoBxVhB6/bUbprcGS
         Yz3NWFZS0i7yZ7ICJRtKZzx5bGZ1WeoVAkBSDc39KoRqOAsGiHOAQoudcO+ywRWQeYgs
         +wJzn5c/FxrC0sdP/nus4EQlGjU1DgEtFD9FMR/X4HYg+uTkL4LI5MwUTObGkRauVc6e
         jgrwBZQyzYV52LKcrhwI1zlVNgOJXV6QIZdL49Mykue6giKgMIV51b3kws3WMAtuAbD+
         Ak2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955841; x=1797560641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
        b=UQ3LqTsYQmCDdxlVrh2Xez1y9CLpvufnH5g3Z9MtJOVoDn4uHeRUFu2q+fKJ1187Vs
         VlX4PxkX+XzgBIK1d2biGtkB9PifSUQyOgyLWV2B9tPAjNVwDJ1MxKyAdx5klj1QDcd4
         uXCu085+TksrAoaOs2HHlbvvlftL3y6uKJ9JRSo1gurLySwySiuEJUNVB3pVI2mCA7pq
         rLa2X5Z88bU6ngHMiAmRlOYGj15pApoMu0+5xWDPq+JTYk1RhAVl+nwhcH1RKhLFSpJP
         lJw2+hVIwSS1UCAXyEnzi0PTYBXtbauNQayrr2O/I2TRu3S03ikqDoaZLEuskK0p5K9W
         HK+g==
X-Forwarded-Encrypted: i=1; AL+hErFSiQappUO9i/EeYeZA0NxiRVfJqY4ObcVb+x5RRRNjciJ8oBrwQujSShNgZyPDXoK8FQ/SHDCNf6jFIxHjkeA7@lists.infradead.org
X-Gm-Message-State: APuU4Z+L2x3IH4NNU9fOjHAhtFS/bFeRnnwYg2YEF2/UhrqrCuoIxTb/
	TA0z+DqHo39aGHRFOttpMwpDFydZ8pFK4Zz23ERoogDA+IVCgrk5KfBk
X-Gm-Gg: AZFdTZfSe0oHGW1FutomQOUbEbx8eSQQlEfuDTOVQ+U0ZwoOuQSBFRhfo7MkcAllUys
	v1eOV2IfI5XSf1ZkUk6aJdQFsqu6qqCplILTHYLZSsbfo7fIpWXFxuppCD6VtuO+MWbRMp7zp/M
	4RipRSHHJgMjHZoPTe6ucO2C50/dwAA/9gR+dFaquw7ibbwIq/6YTVgxjCy9HU44vGZ/f/8ak4/
	Tb1dWhQKZxzlenVkegz8oB/RWf0wXCoI6UrLwsfXYqKQkoZ+wPzA5M05ZTWiqugC2rbOpGhWHXi
	JA8xwbEKvR6LTyfoEKYl2DtV4cHXESl3OhNeN2vnMp14xm5cMQ3209irDBOrUagAyGBs+IUz/G+
	l3s+poII4NdfrDMP/Ni/cJOj6qy0RXNzfpQeMaCa+PVIGBc6glZxdNziRsgSw5n4Q+9xmvvagjQ
	DjokxFRQkqt7RE2J2c40OcdhXDo3qveLcWFcL/Ab+0LM0hp8DHjTBm1XmaynKvRfzlpIH+rAYL4
	yk/DAHyIbbH6zMS/DAKzAag0bGo0T/fqg/RMaSfDTCFoWbik5xolcb/5jX+dX1lmlHJW9Y4rVeV
	iK7WaAbIo0MvDvAbyDXpDmMQ0jvj0HDv2qFwS+5SveJ1a4Q=
X-Received: by 2002:a05:701b:4248:20b0:1b5:d768:4ca4 with SMTP id a92af1059eb24-1b614dae8c8mr1305211c88.24.1796955841399;
        Thu, 10 Dec 2026 18:24:01 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm655142c88.4.2026.12.10.18.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:24:01 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: andrew@codeconstruct.com.au,
	neal_liu@aspeedtech.com,
	srini@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: joel@jms.id.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com
Subject: [PATCH v5 1/2] dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM provider
Date: Fri, 11 Dec 2026 07:52:26 +0530
Message-ID: <20261211022228.124778-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
References: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_182402_386304_11EB0A74 
X-CRM114-Status: GOOD (  11.10  )
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2600 secure boot controller also provides access to its OTP data
region. Reference the NVMEM provider schema and use unevaluatedProperties
so common NVMEM properties are accepted while unknown properties remain
rejected. Cell offsets address OTP data rather than controller registers.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
Validation: dt-doc-validate and the selected dt_binding_check target passed.
The binding target used dtschema 2026.4 with a local diagnostic lookup fix
for trailing # in schema IDs. No validation rules were disabled. Two
unrelated TI type diagnostics remain; no SBC diagnostics were emitted.
The valid example passed, and an unknown-property negative control failed
as expected.

 .../devicetree/bindings/arm/aspeed/aspeed,sbc.yaml     | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
index b8c5cac..d8e19c2 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
@@ -13,7 +13,12 @@ maintainers:
 
 description: |
   The ASPEED SoCs have a register bank for interacting with the secure boot
-  controller.
+  controller. The controller also provides access to the OTP data region
+  through NVMEM. NVMEM cell offsets are byte offsets within the OTP data
+  region, not offsets within the controller register bank.
+
+allOf:
+  - $ref: /schemas/nvmem/nvmem.yaml#
 
 properties:
   compatible:
@@ -27,11 +32,12 @@ required:
   - compatible
   - reg
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
     sbc: secure-boot-controller@1e6f2000 {
             compatible = "aspeed,ast2600-sbc";
             reg = <0x1e6f2000 0x1000>;
+            read-only;
     };
-- 
2.47.3


