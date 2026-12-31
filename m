Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1822606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 14:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=15HeIinK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VOh3GIup
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AtMwx2l1qOjCCXMDKkKEgMnuK8SIPANMJj2AuBW596w=; b=15HeIinKu36AWS
	1Q/1TA1jrCmlODgRLCpTvF3M2pLpgYqnrRpdUT8mrcUmdOMKiTn0XkfBYEOxuZnP3LnNLNSU8EqpK
	IkZPZ++mgq5FsqcN6/ZsBhoahkktldA8fNSbEQmP91LAZnvgPOKPgbDBDpLHAsip+KaOqiY5ClZWb
	YBQaK8iOtz1qJsXM5mN5X7u97xEIvjbbB7iPyFnyfo9ex+PqE1Ogznc5x1IFuR+zUvz36D2G8ZZ5O
	Oj2JnoiM6GXv4FfJ4Afuus/dnEZgKZqbCKe7e6BuOxaG3ThMKOqyt2QW+sxAcs79f5HwroxdPYGU1
	Cn/bNvIcq9w/y2oIwxZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGvx-00000000AzA-2VT0;
	Thu, 31 Dec 2026 14:15:13 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGvo-00000000Awf-2ZH2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 14:15:05 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so2034515a91.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 06:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726503; x=1799331303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtMwx2l1qOjCCXMDKkKEgMnuK8SIPANMJj2AuBW596w=;
        b=VOh3GIup7hUrAcmfkH5X8Rkjct1cGaK524lcUkNV0uXN8EwuysLLmP3KAZ79LCpPrg
         Kl3DqlsgM7LOly482SclB7lqh79O0MgBdgVy2DIMwaVg1KnpFtJMFlgc7kHRcHNhf6dP
         JjsWVaW1/Hq61Ifmf9dmaev0FdzjrZZFwC3NTrQEWwcSClAvxGu/YT2aujg03cu1blL1
         dPSS3Aj8s3weErSVuyLpYBClAfgY+/hnDtkElBfYQ5oOgYIThXOCZIawKAPlyX0Xmtkf
         SOuRJozzzFV8ODHftgh2Z9nn+SSdYRTO1/mkKD8k3o6DywBFD39mlvfHi1RkB9zdb2Ce
         /xXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726503; x=1799331303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AtMwx2l1qOjCCXMDKkKEgMnuK8SIPANMJj2AuBW596w=;
        b=GXWKxaEkZJXz71mzZ5gQV25LUSVKZQnWtgbeD1VIcAM6QdadYiw+Bsob2fdv75tWAN
         PCEgpX8CEaR/oMpWV2ml+L4JLDbLMSf4FUGfAGM1Mindx6OSlT0orzNL4c5p9hzmpz0p
         938/4cYMUQ34HY++H9D/wsr9LKF70AI0XfbhLaHcxifQFvno68nkB8EdoYAQ+488/Vos
         NuqcP5W0PPpQv1dzbTh47+U2ugn08JuTKo4caXElyjnIZYwaI35V7uhEsZw7OM/iopbn
         eWUYh9ncYYjxYZxKMUYh64nnA5ByIrueMy3gGSjJ8Ks5sGsRcwSoCt4rxhOrfnfjaLnH
         SeRQ==
X-Forwarded-Encrypted: i=1; AL+hErGEjjSewsfZstlZzfqBNvwD27gq5LGrAvxrUHP2wwkWc9yVnY1kMzwYQEMKb2kWJ4oH9mT5lnoT+8w55SE856O+@lists.infradead.org
X-Gm-Message-State: AB4q+uHwM1y93ige2d5Tfhf4/bFIg7x/YjOpquaz1SWdKq9cJzQMtOyi
	2+NP43c9oOlaSc5IctMz9w8cAOIDqgfhb2S2/qbiHbyUeMQRH7QiQm62
X-Gm-Gg: AZFdTZfbqqk5pIURUzjHmM6l+Qgg1G7hlLuH0SnvTuAErQ67N2aMIWHoJAfr05l02YE
	8Vza2NrvBF7yt2+lgq7YSggPnz6rLCB54zLAiLXLrNFGqyPrVgwhnf6L36FUx8V8ck3FvTziQ6o
	DPLCfSW2VZN10jszhiMiE7Ik6sPsFeubYclCSK1x5Q7TsFf61V/XjfH+LywKhp7cijVhM9oL6o9
	TqkZSc2/cKcYlbXeziOCKyCiBSKuG0tJ3bMfEnqaJjSGAIZttYeZkBmNKsxacLIDPR7H4UwpaJG
	/d21qnK7JgLMuHzhZMYeY0xhfxTAu8jNiKct4Qw7wJ1TfQkwPL98GDr8pItNeIsb1tTrAHB7n71
	QB68ivX4ACUoQi+ia9SKUowj1q2hIcEzjxLhSgmzmoHIWZw1szfK6OJ8yOoAwNbFHRVfzm2j/H/
	rAGBsP20tUVNoMiu7ZmSsmGruHKTpsUc2/tXzWFPLCbMondH/j6t7YA2D2ofTo4dlb6mi3O8Ew5
	AyCME4vREuazT+qRh4NBiI9WQKpa19Xig+JBRq4yDtiR+Cgl3tvUgfn83ZWprjmdap4jur/E6Ma
	eTRt8ALk22ILqgRFOHFGcG3H4FQ2X03ottfDMHI7hQ5KkOPCRlUJUM8Go4HANhdIaVYjEZmURWW
	yhp3WqJRKbyeqoVBb2xHimj8pGdqQRmO9lhG+liYED4P8/A==
X-Received: by 2002:a17:90a:d88b:b0:3bb:b46f:3421 with SMTP id 98e67ed59e1d1-3bbbb7c3679mr23801211a91.36.1798726503548;
        Thu, 31 Dec 2026 06:15:03 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm58087308a91.15.2026.12.31.06.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:15:03 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 1/2] dt-bindings: arm: aspeed: add Facebook Baliisland BMC
Date: Thu, 31 Dec 2026 22:12:53 +0800
Message-ID: <20261231141254.3381544-2-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
References: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_061504_651854_26A09FAA 
X-CRM114-Status: UNSURE (   8.64  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add compatible string for Facebook Baliisland BMC based on AST2600.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index 0c53ed2bf420..2522bdc0dc4b 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -86,6 +86,7 @@ properties:
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
+              - facebook,baliisland-bmc
               - facebook,bletchley-bmc
               - facebook,catalina-bmc
               - facebook,clemente-bmc
-- 
2.43.0


