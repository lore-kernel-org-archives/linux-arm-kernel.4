Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0815F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 15:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OlvtTqfx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6pnv2Ct
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=; b=OlvtTqfxCPLa+D
	bkcvMTRLTzjolXyyMP0cAkW2/jSVxAC46g7/plWBeqdlWv3gRHawSY3p0XexhBVnr5NaytNwkt890
	m4cCO5Wnj57ukygFpIc7SynxmgwIgwOgS4EPH8HrUJux/s4XjVvLKW372AgVqwlCAghx+RAzdso06
	zCGMOaZKLqlVfXvWlJHzqtenM1mVTE835kQGmg78VQZMakFQltZE59PANFsV+dMMJ1dEGj14dzTee
	7upY06no2RVuMLA6TpOowwRNO5hgzxGzvHVvLNiqaYPHTpepwmwq3tGcqD+f3AGM/WgM/plA0CquC
	p9gZTegGnMsIsAQJhxVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4c-00000008LTd-3pyE;
	Mon, 21 Dec 2026 15:13:14 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4S-00000008LKe-2fEC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 15:13:06 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso1299282a91.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 07:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865984; x=1798470784; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=D6pnv2Ctli4ysQ5GagWdDsuzWXPnV2w9N3VX0oZsKzrdOZb03kr6I3qcVVXw2ncGRa
         JtScKOMIOZKt92VRnTTvc6bx4rl8MhdkmCY6DdH/WvzaI183EZ+WDl28+2IDKX0CXvTK
         PUYn8xjohxxvcdWopnrwxHoukDEz3eG1DLM4V079uNY+/iEyD44SuVoWuMcqWmQhfZYq
         rzgNfKT2JJKn8W5tNS1z0yTxldxnu5TnXdx7VqRYP99HPdYZoAr6fBzmNWZbywMot933
         pHH6jPn+hi6OKL6+KRCYFvtE24IyYGxGfk+HVL714r7AXT6IjWXemZcutfWcHsKU12L3
         ZhnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865984; x=1798470784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=QZAoluNsjASSKA4hqi43dSzP5UMqBThQwHjyqQcZTg6ZKiWzKZWhbWg/DspBk1IvG3
         Ee4AggeHymnvgp5oqyemjQI0Qc1c1VtUjTSE0gq2sZ4yLMSgTnf/7JwanZqkgxnS7oNt
         Bh5hDFi+N8XLJAY7Ei9Wc34w/dCfT4uksPRcjRbVodG78vyFhck4jf+7lISVznCOw1qb
         5jm2IS8E29Ay88C94aV3WR8xH3asKuHpGQQuu73FJmNvL7dN4BNmlfwA9OmeXUTX/lrj
         Ja+UaBDQsQsYISATBwWR++AvVV6iCuzX8h4HwiH2taQcKZo7PBsL4boBvWw2UIDDgzis
         7+yw==
X-Forwarded-Encrypted: i=1; AL+hErEbiuGPZJw6yMoGtAJpRmEnQhUaIaWZDH/dTNs2yQ+z3xAscqNV85r4uafCOOnysVokU2sxWnJCKBfwfAuSyja+@lists.infradead.org
X-Gm-Message-State: AB4q+uFh9qawutJgfWzBDDe/DP44cQ9mZYn82LyYM0BRBIPQzhndjxGQ
	XnGNUvS7UkCq2yyAa6fGm+NssyfNU1ym1Nvd2Thpp4640JCMeFIyGjGE
X-Gm-Gg: AZFdTZf2GTqvpSzBBmYMtI9il0MnWDMkoSaMWhi/V7BFT5oZnrWJd2ir5EFbQA0GiwF
	thN3HIQbEJWULR2qYlgejnfaKrW+YHuw4HtQmhuItKbY2g8mg5mCf7jXt8F5mM46uVOSiB/YDEz
	Qf3maECzluSHKgSktqY6b+JOLoVjrMZ+GH5EiSNb+nzdSENioqtNfcK6lmsvsbtWYQWJrccMeg3
	XwDDVtaZ4lBClYeUKEOG2DhXvOJheOBMHYwuxQQ8KXmR9QeVSSMmxoHonHLy/7+xwpHZuq0rdQ+
	0SzVuMnIFCGvsUpOPs7xzneqIB/DVqx3qTjRj1w9uC04RTkNcupG5QvSS+pa1Ue6l/4Y4wSbMJY
	J7I8ZE5O6g6rqy+8PPXQlrD8vaW7NRpQNYas6LUjBK7KQgLT8eBHDe2/4P/DHeDbUEOpJTRImbD
	ED4It5UGNm5PU4cv3nsayD62yfkxQVB0olJC7qR+Jq7lkwBYWFlslI5I5lDRWiHb84NIF7g0jjT
	amuZdOfcd6WzQZtkFAr1CqMqO+bm6kdQ6d9PSJLJ7XcHnTgv1VMtslh6Cjy26gZjSGO6YckWKN6
	D0nI22LaJpUeWe84NbRKbZ61DGvI59WxMoKumHw4mdcVRli2ckJOEjs37vMrG86tH6hVX8LcVdI
	lZLv5Lob8i+qKKF+pWGRHlIEK5nApRRkSEuEppWR3uDj+/z4yKAiaAnP6yhaAMJL5I7XHLtNxWd
	is5uE=
X-Received: by 2002:a17:90b:4cca:b0:3bb:71fd:ccf7 with SMTP id 98e67ed59e1d1-3bb71fdd1a3mr3463579a91.12.1797865983648;
        Mon, 21 Dec 2026 07:13:03 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:13:03 -0800 (PST)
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
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Mon, 21 Dec 2026 23:12:46 +0800
Message-ID: <20261221151247.245950-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221151247.245950-1-jerrysteve1101@gmail.com>
References: <20261221151247.245950-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_071304_723679_1FAE129D 
X-CRM114-Status: UNSURE (   8.79  )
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f34..5bffb090cfb5 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -904,6 +904,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi

