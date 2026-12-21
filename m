Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE966606A681
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 15:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kbnvwywH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o0Fw2JP5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=; b=kbnvwywHxj2lYc
	a7U38pWorK4OhU6ba0m9YpHKErcuUuAu2LCpkwcDXlzKlYI3S5Zi4KU0776coZxVZGn3xNwAFW9+/
	FIumtiCp5C+fdKn06cHgtiAZj2T2ZbllkXUZ71Bg9IjhIohnXbmANPtkUCkkXtvAdGfiQf4oZc2mT
	dxYvsnq5ks48BDz4AcRh6TV+tsgGNfzREfjm72Yl8/j595qwDNKxZ8EZQb37+4GH/hPDgdP4WYe4O
	6nbRQP3rhniPL3FeSeO6WSzfez7Wv6Qcvn9Zct5pB+G+KjE/zY+0LT57UDQJW/Rind5mhWkE0WgEF
	LrYScJ9eQPzFkexFvdTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4U-00000008LMX-27Ni;
	Mon, 21 Dec 2026 15:13:06 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4O-00000008LIb-1aYA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 15:13:02 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so181007a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 07:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865979; x=1798470779; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=o0Fw2JP5M6pJ86xFduEhiRJSc5RmT2DVjjrLGVLuwanBFBvC0bzCBrFNs16WeYNy48
         obFFlgLEjTK/BV0Q7uruUJjCB8MnAkgLAox+aFF/4uL1i0RgyX3cdM84aSnu2yGeYBMW
         TXLdgD5ZfxKXZglR+8Cd/UhG7cA/tqGkwGjVpNmstalINNND7nI78WbvNUu4UlpYebyD
         Brx7vwe/tTp9hX+OLwOxX5ViKDejK6pVEgwIZcBMwDLpdtpdUA2czcoj9GQKImGngyxQ
         0dO7S6bW/4sdnvpULTfoYjEK6nbW0gL5g0RP7qVs8jA++8Aa5ieTRCqh7uDUiFDg3wOR
         r/CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865979; x=1798470779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=KxrkeovH/7KDmFNhpdvPJ6N5pWLyEGxY+XHB7/PTluEGlIPPcbaFhw9zaXDNE71et1
         TGT0dsR6nM3yTJ9YBdjKKIQ9VPwJ5sRshRPL30QuGyaN05sd7HTa4S3qpb/1I9mbeddc
         C2JdfPiImp5zYVcUIqbbTK5YAvSlAJka6+WpdDenuC4/8x3GbZW/Sct8GFqCHTLt08b6
         6LhOWHs/i2gDSHb93XpqSsg+cOXFyTUA5CUzNfRhWN6v7wKkR9AACnEcZosPkr9sjvXP
         am1AzaLn85RnmOoLt1NnfwaUpO+LhIYNz/XRNUZJSMAkXN0GCYVcAVbtYU/VLCZGmo3L
         KVCA==
X-Forwarded-Encrypted: i=1; AL+hErH7b31O+uc+zCLTdNHNSf3rM6UDQKhgK4eOub0Lm/9/ZKEKgdQWgJVN5ihK9LyZuL5oqOu1DBlKW5mAL3yPaFP0@lists.infradead.org
X-Gm-Message-State: AB4q+uGPwVuYcNICwlNSGPTneolUyxtYFXYC0GdR0Nu8iFQWf3wCqhvM
	jXwxV6uaoS6EdePjLSOMcoRQxdxttKd6iewhdtW4v5IB8iVg67K7kXV6
X-Gm-Gg: AZFdTZcLdheJMTcILYss7pFztmDORaUhnSDHab9JPWTusGVvMBHgL8W7b+iN5DcKwU1
	uLRHsZXJfZrBc3rJqwpPFJBNAuRVbM52xfqfFF6n7i9+stqknWWqZdDZLi4+xo0YuV2cbeAOLge
	Sx3BEHeBCmYveDTK7EjAGUmWkZFaBYAsD43KuNY1PVwz74iAVdEIPxrAXkezyScxrWyVzjj3YKF
	VWj3LN6JXWN44wvdF4wPZvoHFb54JGSFwekzPZ/w5BBp2KBGZl5yV79S/Yz+XcB1QUl0j071cg3
	+srXx9OMWdy58qapVzi3sxV62Z6Uxm/g8ilcWPpcn8gw1/2AkmmjcvG7aV2We1wpWkpIKHkzC4B
	lLG95LCrojpHeKlLlNJcAOIyKKwWkspuVcK+NVFHsutBYO40K68a6+iwDtqNPbD3AC4VTeTNtgV
	URcOc08u9g+vnefW7o2z9uAyVs/yXFz0bpJkkUT66PGZpw3mzPjegtrBcbESqN7m6sllQF+lUHX
	cX05ACU86jka7IdQCHFHi5ALK06YNVgA7rBN16ZOOAJKUd1wh6wTmMaS/eUjwe35YvflTnrrcjM
	MBIneFKvUwyXcKGpvK90y9Af9QoxNz+v+0pbF1p6Y67K+0Clus1kiCkC5Ajo9xF+dK+7pEIpMwA
	J5+PLlmnzxFof5sICOx/9BYOZBlQ1+b8rSMDjBCaqwT9MqkjVlOjOUCnAu6UuzK6H2kXXF7bK3g
	0/i0g=
X-Received: by 2002:a17:90a:1057:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3bbada0457emr122532a91.29.1797865979399;
        Mon, 21 Dec 2026 07:12:59 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:12:58 -0800 (PST)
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
Subject: [PATCH v6 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Mon, 21 Dec 2026 23:12:45 +0800
Message-ID: <20261221151247.245950-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221151247.245950-1-jerrysteve1101@gmail.com>
References: <20261221151247.245950-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_071300_421329_08DE759D 
X-CRM114-Status: UNSURE (   8.67  )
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

