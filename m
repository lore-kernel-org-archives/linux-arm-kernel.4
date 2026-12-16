Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BA0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qDGREZGz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehKtv3EB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=; b=qDGREZGzNmAqEO
	+bpRh0g3gcoAM9TKI1lfmmmsndJOFoqGvJU6b9uNQPp6Nrl4GhwV7GwIvwTL+DvCiNdbzZGfGZF94
	l0eGmTXJ1XpxoRLB8quYSFrxl3BmxYLt6g+ebHk8AqZBixc2evwNZY9+TQz3+JWEft0GPSUQ/HyUC
	oRbS6HJQXBeJm0TISQK09z5n1Q0Mw1NmTMeoVo9rmk4PXlucaRv7uka06v5/TM6Qzhlc09J9UaqZ3
	62eaaomqBMcCSa7Pdr/KSMlnSveuCI6rfnGDIA05w/Hg1ohDfkZ1xpngt2+HdUh9Ppncgz4fWIRGw
	FUbwnLjUBbSu4z3hSzPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpX0-0000000DxA7-1f3P;
	Wed, 16 Dec 2026 13:58:58 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWU-0000000Dwok-2l99
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:58:41 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-3874cf7625cso2782221eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429506; x=1798034306; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
        b=ehKtv3EBSm//D24n/Eghf4peQ5gbYMsbVzWpx28rbKK8zlHXMhjlUM8qPka9qjAhqz
         E5q/dzWdg22+ZjGs+UiypwvtSNBK8MM8NmutrpJlvJ/TuH00de4y3sbt+oU+IUzswga2
         nhfP2Mh5LDdPObHBDjhDcgsOBmux7gAikCr1wn6Zm/F0qrDfy+Lwkx3C/Ym3+AvDuL2i
         BjCIbT/RQ9HUZHyk9VBBrt4iPVHDKhjUR1B5JrY7wkgSpyEge2ry/H8W6Ru0VxrPOgMh
         Wjh36AkYxcwkkGr9dMPNQCO5psiZ/Weumb9v4UmJdcm6aPdIS+Dmza8eguo2DOUeQTnA
         Ck9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429506; x=1798034306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
        b=RGdkwnbYSAPghYI4dTU24LKDdeRO8QXSUc6o+ykUOVo2yYhlXl5XXOBE84vEsX5xrK
         82onAoEDP4OUUu/lqmGiblLMvJc0Yp+Dz9VmFbJg64Q7VFeYhCT9kIzDy6C8FwAKJCGp
         xssdDyWfnz5ytH8P1lCfwN6noYyA5CEXbsY+t4zPK1fMorfU6b4EEIRlClRU7GqdVEsZ
         P5dUbRUCUEldP5uF8EENh2bqdPyKJaswPt/pvJs7qe59cPJ+okqnXmKmtF7q1CipR3E9
         dcDdgRj5y0hU48lvCWVJKyj/Wa6dbbu5MJgrXpDTQ5PNbOM/eO9FO4gUFdDMqOosOhJX
         6g8g==
X-Forwarded-Encrypted: i=1; AL+hErFDdlnSuMBz4Yk8dt4oZFoYIQMHBSJEDi8JfsDRAQ1jgeRV7pPr9Bf4XsoSoE0c378/8xjxiCauOajVCHQS/R1R@lists.infradead.org
X-Gm-Message-State: AB4q+uHH0GG/rOD9NfDKYdtrg7VqDV6Lrxc/1wAhbRfKMf3woj5ylf2P
	dq5VHpjIh5sW4LOXiw8dDvAi5g8HU3cusHiwqDq4aixk+dufuXG70ATRt6cL9GLO
X-Gm-Gg: AZFdTZc3zSjx5ml8aEluMrnDJwDDy01iGg09S3s69OeA0csTGuxVxD7Z+P4ie3K/NUo
	GJj2A9erqXlIJF40U1QpRWoxwnruh5PigAW96S2Wxt1VoGzyX91mZLPRipUjsqOCUHMod/6OTgp
	nGorDPj7o5DKyJMEO5sxdiY//7tuCPv7RDQYdnNhGOTAAB+t1JSKSmyJRNIPZkSmdnRHYvHJ9Tr
	GaeN84/jDyIcspiIpmgA0N36rp7T8fSz95PK4Y8d4gqUahlsDcQA4J7+oZDLtVUseFjNPzikZOq
	5j/ucsTTzBMdsxjzsSt8DXLLmn3B3r9kclrNeuXsfuaVSMq+hDRUMKs0ZR0ivkrsCPwsCAmkJXt
	E+KyZ2J+hQVjEdFXlsScaVQNKmSKZqMOMMQGQakDWH4JyBBaUiDRB/OAW/I44Vq6V3B+GlxMWzp
	T9IST+TchV2P3J65mbqf9d2urTz7WJ6EVxjv57YIiwO3ix6hstB+tw/YfLsKZFElJ3NqWz9666l
	bD8zJPap8qM6iGOrcBJYoNexrHpt7i8Sy+dubS2Cky2AOiiO6rzBhhOL7WAL9l937nXrDK4RCGa
	iKoD66D4LyNabtZ9K+Vjk8JGzPw5guD42qAqHnhLyYIe/wt8lIAHJECYkbc3miUuIunp0HfywSX
	WdamPq1Hd1uY+5zz42goV
X-Received: by 2002:a05:7301:fa06:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38a5734c272mr2805557eec.1.1797429505635;
        Wed, 16 Dec 2026 05:58:25 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:25 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 1/4] dt-bindings: vendor-prefixes: Add YourLand
Date: Wed, 16 Dec 2026 13:57:54 +0000
Message-ID: <20261216135757.2179563-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055826_783111_D06210CF 
X-CRM114-Status: UNSURE (   9.48  )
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

GEDU Tech (https://www.nanocode.cn) of Shanghai makes the YourLand
CodeBook, a laptop built around the Rockchip RK3588. YourLand is its
brand.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319..aacef48553 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1981,6 +1981,8 @@ patternProperties:
     description: YSH & ATIL
   "^yones-toptech,.*":
     description: Yones Toptech Co., Ltd.
+  "^yourland,.*":
+    description: GEDU Tech (YourLand)
   "^youyeetoo,.*":
     description: Hong Kong Cybodev Tech Limited (youyeetoo)
   "^ys,.*":
-- 
2.47.3


