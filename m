Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A04606A69F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ImTqIdHs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqlVRp6o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=; b=ImTqIdHs+csj17
	GmbzZM2Xv4eyIvFtP49//bJAZaAwW4w8UMhMWHNGIZZxXIaVj3HORnlnTDnhucBqMW7QKgLEoguGB
	Q97zzks5iFgTPU9aSmuMo3bBRSRMdILGoN3Kuc1UKofAsY55yXYyVjK1N8OToL+kKr7rpMucUuMlX
	2Y2+MAJyf8qE68qYbMMonG+ofI4DoVrE08kGtoxcxIM7Z4R+nYrfbypTtcuFaHA9r1HQsr611q9MG
	wo7508rStU6aToWnUsjky5QPD1Q7Zgz5e7nXyPkEtuRTovOvNLWvNzQ2ipMJQDl6DwYdAC+DpBIV3
	dlG7pNDhECBou9yzuWHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIX2-0000000CEt1-1cHP;
	Wed, 09 Dec 2026 14:20:32 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIWz-0000000CEr3-2x2j
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:20:31 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b877050391so423415a91.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826029; x=1797430829; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=vqlVRp6osNTzd8+8ckfje1vrYwKeg4PO48YcFRjA9j8Tb0REHesaEUiLf572UKT5k2
         iLVN1UhQKIfx3ohcDHUEYOvh/HWTEeqVq23qM0pFpiDAamuiGuNLGc6hPPIdD3n0q6I2
         Vbf0y8E6+z58NAgr1UHBPnfu95IwFO90108cBwoocEd+Twm/Ri84QEHa+oV5/eHxmp6L
         gEuXqbsNoABIrmhptNWWI+zMWvQEeN54O9PeCB7EHIc6CiXsNAUp7UrqVpY7aNFozxqZ
         h/DJTCwdVI+NR5UPuKQ1gMQm31zm8K+BkOy0z30HOPOC+rEWzWrpI07ZD1reo14wP0uI
         /cSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826029; x=1797430829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=QM3xXnHL0jBNICdzJCG1RndbJ6lly6xWNI3UjdeKlCGeL4NrbqZ/cX87oL2kvnbWnT
         em0Y1ysz04bj1Kx/bIh2ZNXEePaRpV/IxGY2LIav40ckcGwiGb+efigQqUtlJEfBHJDN
         TRi/iBQ58PlLeADy5oXpC9IO37iv2IdQV7zopqz0UMzO6aoav+1ptSzF00Wfm6oNIGh3
         UbyjxkHcKPoEncomWSxPnlOvY8gOwtVo77GVBnnyfFY4rsF4tEGKnuatcXCXodFfNrwn
         r9iV8bqpqAQe+udp2Mz77o/RZkl6/b9BAYOdCMWerUokfbSp3pdj38yL3SdlO9N+wneH
         L3bg==
X-Forwarded-Encrypted: i=1; AL+hErEzLM2lEARAd7LPcC54+7dN/bv8uUU9tFEsbi0jSxfnY3nuhhUXIHzWJ3ihc2/d85VWfm/29snccqr3F/AUQ88D@lists.infradead.org
X-Gm-Message-State: AB4q+uFAYFGwjZ2TnJ6LJOsxJqGxfxp4m+B4ckdPkH6z+NVx/35qvpxx
	NCRz8dSnBRaDAeYUCA52uO8PjR1Kw1MQadklu+7QEyeZLiSozYlyYBum
X-Gm-Gg: AZFdTZcTb86HPbcKEQve176wpEqFKna+NUYWtGIu+GKw2oCpsGkvBBKwDr4e9Ns1okl
	+crpshY9H1CZjPnBRsMxo0WPus05GUN+6YsZEPFi3LF2tJ69brhsV9qKvgBlYbhjYuz1fTWmWsW
	mEfjd7VeKTIZpM2Kmq9XNcMuBdhYPEh2sLOpb4RQn1Jqgn/BP+X027TXP07FnYnBYrpTHK2PSe3
	N8CWUBMFP40NrJacbbjegIbldN0R3jJDlQOCsXEnh58XRdLPoDn1LYSAy/+5vlW5ohzEFmSuiAu
	zxd1Mp1bffQfKuUQy3uJVwSEQJ7CiHF+gpauXWoBx+5D2R+HGHg/2gapPnEEZhpIKns9pRZwYyf
	RY4SYZTN6zrnkOBeu6g2KRV71+NXeXJMqaq3ObR+Gy64LNC2Hm0ieS+VGzgtcNfefH4fcArOvcK
	OrXkrV5WoLCyM/5jN64J2aZDvARaficz0xY1Mwx0b9UFZz1Xwbt0BSn2w0WEzpFnjp7ptSrSoGB
	9LX+sS1tkb47l/fN4Qfuq8/6PqR9KcYe+z49z3Cm2Os8CDCpHliDuOJl51p+cK6GesimLLtQils
	B1VjOYgUeHqh7PPxEqbQNUZrjJ5ALpxiLgTKiLy5DLG59pzKNQ1ORovMvbOB1vQUh2ABxpGU0qE
	=
X-Received: by 2002:a17:90b:3848:b0:3b5:35eb:5ea8 with SMTP id 98e67ed59e1d1-3b86f3494cbmr2231475a91.24.1796826027959;
        Wed, 09 Dec 2026 06:20:27 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:27 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Wed,  9 Dec 2026 22:20:13 +0800
Message-ID: <20261209142015.722249-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142015.722249-1-jerrysteve1101@gmail.com>
References: <20261209142015.722249-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062029_792383_0F78C930 
X-CRM114-Status: UNSURE (   8.64  )
X-CRM114-Notice: Please train this message.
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":

