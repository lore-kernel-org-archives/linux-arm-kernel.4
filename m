Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F110606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 20:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mGH47uql;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTtQvJCv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OQzyuo0jebgW+igPgZGNAGtEp5QAkR5xWOW2X2BmGy8=; b=mGH47uqljBCTNItac7ZFcqQzdS
	zDWAr8LdKeDnDrZawN8ujUVV9KoDI5C1qKW76E1VwvYBugTcA+2h0N4ohfKrBWTZLa4PBUfS1asHb
	L3TtZL/MUwnbmKjEK7Zq8EuBVXlng4kBs+2ICINHGUSWXpP4cAyPdX0F40GNA1EWfKa1cg8R8c7a0
	lq8CbUDVoqbNdGiRHKEVgHLl32OhYsBLzxnOBKbUEmgX/eGjuVAZqp6WkowL+KDsuROp7KNJ24G9q
	/XtxkY+nxEH9xUeapfofYBBn08/RvkCigVSJdPAmODTFkg6qGBPbWLxz0F80o7w6t5gvDVTzyoWNw
	1JImoSkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjgu-00000009A0r-2uuJ;
	Mon, 21 Dec 2026 20:09:04 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjgs-00000009A06-3apv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 20:09:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EDC8C60B51;
	Mon, 21 Dec 2026 20:09:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797883741;
	b=iCOunPF0q9nj33bqtHl5FD6nqIPlnmnYr0NmCNdPupqLKCw6GimXlkZf5tTbtyn8JSq1
	 p0u8sFypSsvAU9X2gEMi90yCtQgQszcvx2Ek83e6u0QnyNn3PfSdTYXyjlVBbI/jEHPHN
	 gmt9nivBWnF8ATyqjtbQJpxcQh0+6RcGTLGTjpGc5NQ0Qw7TcEOsiX5+Tf+bM/uGDZEfN
	 OADl0o6oTUQRdhqqDTG3JmEL9V0vLdSif8fz+n9idTmZzDy4BjGS4JBcQZcpLRj0lA6cN
	 sVlcN4S/g7vTtZCF9CtUi1n2ucSdKLWwVk9gOwQUbRZdaDar+Gw5TlJiuJ78YvtrHGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883741;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OQzyuo0jebgW+igPgZGNAGtEp5QAkR5xWOW2X2BmGy8=;
	b=hT43xXBRHjY04ZVtGnm0QhYhLXaw9CDNeCYF5rZOrrG4FZjhDviZNKmnktJW9yiSKY0J
	 zo1+cNMbyYd/ibiyGuK1qZ9eZcM2fCvWzd/nyeJkuSTgm78ZtTg/3kiFQHf43gJdZEvB+
	 +EHWac3615Or/AG8fo0N/mAOuB0f1U+Ybybi/C/wKtJ62wCh+KlTsikxZrQCU2u2EwQkm
	 y/fcWA/diBKG/USHSD9HcqfLue0CqJVk8jBFPKl/1SfU3uMZhJMO0nh2LBDLMSJ8VE1+F
	 GaqldAhCJ2cRNknLoYhJLAxKK1mHn7z5stLgRBWZ6ZwgmnM4+2EGAwL4c82IllBYCHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 24F581F000DA;
	Mon, 21 Dec 2026 20:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883741;
	bh=OQzyuo0jebgW+igPgZGNAGtEp5QAkR5xWOW2X2BmGy8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RTtQvJCvwK0qJz8glPSGVEs5JdBMt0CIm+IWrRPGDGpK3TO8d2gELND+1hIxw6e5x
	 nMwWqpaCRZJgt9gG+o3qCSgE4h7qBNB5brS2DXAkIdddvinzb/U+9MqnJkwPkwfHUl
	 t+dt/bhWij7Hwn+684LS9P+fwlQLJ6OuG8qS1KD3NMsBB2YCUJfyR+krmuqRH74U7o
	 DZqMI3frVMh/UUFXEpdA7DYsJ/ryf5xb/pTLkT2xtVHpcJf1Kqalp4+GMlAexlxzTT
	 GNYEr2nllCmNjY5AdhdpOKSx1+MsUtFeMDFfzqJ+cmKtbm5RKlO5uFjer+iq9lqa8P
	 yWmBNT5L+xrAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A50D65643D;
	Mon, 21 Dec 2026 20:09:00 +0000 (UTC)
From: Aiden Isik via B4 Relay <devnull+aidenisik.member.fsf.org@kernel.org>
Date: Mon, 21 Dec 2026 20:08:55 +0000
Subject: [PATCH v4 1/5] dt-bindings: soc: samsung: exynos-sysreg: Add
 compatibles for Exynos5515
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-for-next-lucky7-v4-1-53db140646c2@member.fsf.org>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
In-Reply-To: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aiden Isik <aidenisik@member.fsf.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1491;
 i=aidenisik@member.fsf.org; h=from:subject:message-id;
 bh=zEl4I5ZlDdifoHWsylxZ+CyGt8cWhHWMTQ5XNeaMXf8=;
 b=owEBiQJ2/ZANAwAIAUknAbLEetfrAcsmYgBrKYdaFL1zmocQcj/fvDnoQUBWq8zOZH98Xn0Ow
 B3hPoYWnmuJAk8EAAEIADkWIQSDy8UkXGpc3JNbEaVJJwGyxHrX6wUCaymHWhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQSScBssR61+shNQ//ROxR5JCElUu6fIJvSaLKs9ryZZz4AE9
 ekTczE8GTF6fQRbU3nDbxJyNlAzUkhNoLB/Zuh67iFRKmeyQeCs6BsWEiiZkKSOr8/S7EPB3MV9
 cY4bfJ49yZfvmVpjND4zg6yJIi0OUIjaUUdwDhkQqKcJquh/bkhznoffwF8P++/kES/nrIYS6VW
 2HiBKLqzT0xkbGOO8CJte0FL/ERhJepaWNQI9r7WIB4QRScTpRgZUapjLMDtV6wdKgJQ98nW9tN
 Q/csPxamcNNzVwJ2+qmhCIA1jMr4E0VSkhUcZjY62zejJ4xRanThmf6A6t0CFPl/9GBQU7qOxjn
 g5OFRZ2PURpq1XZDbmxdQHqSDLAcjlKhPBtAYyAtNFEIAkI7O1Oq72/fF3UmmpgI6DZWICoPupu
 0bYLVGeU9RH3cArWDzQdMAcyWPbI7n7isUNTgDm4+0JiVqVVSBYOpP1tPIXjNXlVTs9R0ocuD2o
 dQpY2bvcu3rdqIxCpUkOY9qxM/SvpRCOPkByucQ3OfYhLbVOf1xhwgJHyl6O3JKKJzmuQy/TcYf
 PdFw891VmSDYR7Vhha79KW6EP3j3aO+Cl9llvQ7SdR6QZJEuPDP2fcNgWKMtktJV33rNT+kU/LS
 zd0NZelNuck5VkvrEm/aZ2iHVviF1EtJpzty+1zKw7qt7KRHEMXY=
X-Developer-Key: i=aidenisik@member.fsf.org; a=openpgp;
 fpr=83CBC5245C6A5CDC935B11A5492701B2C47AD7EB
X-Endpoint-Received: by B4 Relay for aidenisik@member.fsf.org/default with
 auth_id=956
X-Original-From: Aiden Isik <aidenisik@member.fsf.org>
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
Reply-To: aidenisik@member.fsf.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aiden Isik <aidenisik@member.fsf.org>

Add Exynos5515 compatibles for the following sysreg controllers:
- top
- peri
- fsys

Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>
---
 .../devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml       | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
index fcdb9ffd2644..9e698d065820 100644
--- a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
@@ -29,6 +29,9 @@ properties:
               - samsung,exynos3-sysreg
               - samsung,exynos4-sysreg
               - samsung,exynos5-sysreg
+              - samsung,exynos5515-fsys-sysreg
+              - samsung,exynos5515-peri-sysreg
+              - samsung,exynos5515-top-sysreg
               - samsung,exynos7870-cam0-sysreg
               - samsung,exynos7870-disp-sysreg
               - samsung,exynos8895-fsys0-sysreg
@@ -100,6 +103,8 @@ allOf:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - samsung,exynos5515-fsys-sysreg
+              - samsung,exynos5515-peri-sysreg
               - samsung,exynos850-cmgp-sysreg
               - samsung,exynos850-peri-sysreg
               - samsung,exynos850-sysreg

-- 
2.55.0



