Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89569606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 12:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=21kVRo3Y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ad2UFDuo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uQVMFP+kRMrFYvg3LbHob4qQX+62dEWnZ4zDZcaAH9M=; b=21kVRo3YpDTllt
	vQ1Ge+P+JrLak92uvJM4wkJI+LHa1gD8Bf4/m9gnCAmppmAi6e6aTIxv3arcSpiNNy/I83uxcGwdS
	hd7lPCrVswgw61v8fgeFyg8gY3zFDtV3t3nGDVrDLznUYqqZXWVzRP58sCYaPq08cA0gpEd5r4dIG
	W5FhNrvyOdtiDVlYMbXBZTzQ3e7onH9ZO90TgvJrApGyyltm1lMHGeznHs/gkCFffY148nEuDZIQO
	GlmB/+lFJmZr8g0To5nfjbMWwPqTP/IAgPzYLHqkXd2aupCbK4f2SKgzVWT1bZqj5Eyiv6x0Ymq8x
	3u6/A9/G314oZwfdEu2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xciy3-00000004pSA-2FJ0;
	Sun, 13 Dec 2026 12:46:19 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xciy0-00000004pR5-39pb
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 12:46:18 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-33fb4680717so6182897eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 04:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165976; x=1797770776; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQVMFP+kRMrFYvg3LbHob4qQX+62dEWnZ4zDZcaAH9M=;
        b=Ad2UFDuo7EEtz6JZQzF+ROdNlPIOD7lzaILx5LagFoFT36wawF6+AeN4uP6IaiPqia
         kxeIU+wtz9a7wFgRkV05Dgniieb7GT+kUqLsXl7pjbTuL5/iTl3aXMbxCvaq5TOVm69x
         6q+YqjtLcEW/7eCzvtZH/T3m7fHHGHH6JQFTiolEP7B8avHqg47S2Ol78YlAM1aQcyqg
         AkIx6c8ZnoCLsaKYPRAiPWo+uUHJbl6dKaCgcYEEUvPb4A8Dw6tygv4NuqaSVeWqjHq1
         5x1wXZNdqBIv86/X0Z5rmwN4hBcPOjbnTfCHVjpCveW2TFeH6xVQDLE9gH+b/DkQUg6U
         c5Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165976; x=1797770776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQVMFP+kRMrFYvg3LbHob4qQX+62dEWnZ4zDZcaAH9M=;
        b=cluybmMN6m3lf2cu9ifXT1tlxW+R+iHOBCER2QfUu4uZdPWAqws7mBjm/0ZWYUx+8O
         ovgr74Iwmwm5IaKOddFn19KFjkdl2wwnVvsQfe5XZA92fBq2rZXadG6IBIB+EOL8lsgj
         ZZet/AMrI3+3IrPA404Nu1uI3iYwZtqwuL3BSuJqfZtSd3Ve49+x/FX11xhKJeCco5US
         nawp6RY13pn/EizyC2vYIlOH0X4SAiU40XmbH9y7+U0idWbQK8VqntN8rS+RnclynT9k
         dFXAftLTiZvf8tD7V9d/GA/LYeF86KxRHURDuTh/JzpUMjL5QixGlZTPoutSf67AamBt
         tzsw==
X-Forwarded-Encrypted: i=1; AL+hErGbVOGwsmoTEL8oXddcxMWXyBooOuBRyNII+LDX74eknqFEBPl3SLcXLkgLXXfYQoQDnT3LYNYK/y+uKWFcfvLX@lists.infradead.org
X-Gm-Message-State: AB4q+uErs3wasoT4AgIFYH7egRfWjZF/nrT9U8hMMcu0BkQAdZ0R7XoX
	beAA1yV8m0vsKppdOlyFF4MPQExJBfPodmcJCNemkGbB2zqRC2lpPxLx
X-Gm-Gg: AZFdTZedaLgJ11hayv3AOuL5VnA9rIaus9pawDzsrvZkvJUvZ6xBQhuC/MeA1o3UVlk
	RJIA8QoRw958NFHIsUO9/qWekcFDNz2QFDioWm5s3jAJv7PQXUwc3dxC8taiwCvw6q/fZ5am+cK
	qsK/Yzj4vogkdTUj1bIfMpExEBpJGAT7fec70IP9gubIfIk3rjrX0BDegPnG4lVhilVUMPz9EHf
	fLsdGTGTkEdOpyGiHvqtXqHQLk2696706Tqn0u4xiaaWbC0M8o3DvImNbfzU7t535hHcbdUo0Az
	+AH818CQs2r2FuuNbri4Erej5nISYY2jC6O8VEyWB/TAUFBGHYhXJmWoLj5iz3xuf0B4IKFgy7n
	7GVmik412k3r47Gl271LtFIVEuyrQmQznws7gsWYfW0gMkHQpM59Sr6OczX14T/oYKgDY0mSPZn
	1RoBn8NG9Nl5yqCjrfoY2j1eZTDqqGTJq3gYAiC5Jzig6/dIKXqSxHoHOlpuAyDKrwXKFIRPz8B
	1t0qd8DgtUThJDn4EOnzgfFwxME9MNDiwxYVPjKzXMsmc/Q4IPxf3cKkE52p/DXX1Nj1qncvigP
	AbjuXsFA7viwHpU9T8Z44gM/yzQIU3axc4M2CSpWSeTVYag=
X-Received: by 2002:a05:7300:bc1a:b0:386:b3aa:77f0 with SMTP id 5a478bee46e88-389fc93c449mr3825090eec.18.1797165975813;
        Sun, 13 Dec 2026 04:46:15 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm19881855eec.26.2026.12.13.04.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:46:15 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-aspeed@lists.ozlabs.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-kernel@vger.kernel.org (open list),
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v11 1/2] dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
Date: Sun, 13 Dec 2026 18:15:40 +0530
Message-ID: <20261213124542.127482-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
References: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_044616_822194_48170B99 
X-CRM114-Status: UNSURE (   8.24  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the compatible string for the ASRock Rack B650D4U BMC,
which is an AST2600-based server motherboard.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index b7e70868e..c2275d7f4 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -81,6 +81,7 @@ properties:
               - ampere,mtmitchell-bmc
               - aspeed,ast2600-evb
               - aspeed,ast2600-evb-a1
+              - asrock,b650d4u-bmc
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
-- 
2.47.3


