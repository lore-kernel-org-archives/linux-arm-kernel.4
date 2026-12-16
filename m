Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E69606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 06:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dZBGFv3q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h324+MZB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=; b=dZBGFv3q9MUSsG
	b90Dqsuix7ZqzIiI047f36hdoydMJWqwtGPksVT/3Unqg6LyyQXndOXbNFm6TROjgW6drzxjiV/Va
	oIM4PiWjcg0+zb0qyk1adwP30dNwQZTkOpjKuwEG9jbyZD5UPjrYfq16IDI7xpGdv4qSi6jmb/Q47
	SIRflb9KahLnlRqahbBUVxjur8v7nhtArQsYidOl9oau77UyazYMh7C8QxzEAzAT4vVvVCQdKoJhU
	9jcZzyU1cw4+UnHBOtvKWjIDH/GTXGHLcV1WHf+XF6X2t0qRfA1dhLKEEGkqS9+/Aei29FzcOZgQ+
	8C+7WVVHQ+BX+Q+mgS6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdidp-0000000CjHI-1esW;
	Wed, 16 Dec 2026 06:37:33 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdidn-0000000CjEX-1R6N
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 06:37:32 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso9565745e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 22:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403049; x=1798007849; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
        b=h324+MZBm6sZKLfrnIYeGsy/JUurfzFCWVzq9fPoD7sXSuL+UXGTWA9WM3G9q7a8Dp
         BLLbmMb1XeE/IsD5+AFE9ysRM9XMFkYEyN3KwIYUlFgSqGWcop3E88dhz5lAOp8wzBwe
         OLTIXh8iIw7A3vDl6wU+Mjrcsy0cybam7XEvPlXSr40MH2cHHR+CWSHqXF5RI85HT2dr
         iQHk8u7ieJFZzr7nFr7jUrgYnVzLk6ywsLlq3y4254BkjLJDXMNwSanMI/jO9Z+kI/DZ
         FR1qwIvmLJKb8I5c7k7DybfgMkaW759uBQXJ5qlTFLl+4j28rpNNirLWHI/gUvR9MQsR
         4eag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403049; x=1798007849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
        b=0SyjvVr8veVLmQaT4YF54eo/5GwUDfV9pGE2+3eNS3NE0PxUFesMuqvsNEXI43rp6U
         JAcsq1W0vWDa0bM8v9C+CRMgj6JktBtcszDAil+lwJH6WHAGk8knRLmlJDdjo5pTcL1l
         DZl+lTasdlrowooqCe1tc00T++Lcj5IhvrrcdcaEeznUwF9LMmHjjIZncVHsYi7+8kNO
         /BMyIse/hhTcEvvRzjx84L4RDw2f0dk/uxP9U/kT4XUyc8D8eccjRLQmjiyURu6Db0I8
         5tEIikKq3Ih7ed18W5BlheJPlB2p+d9AvcsfNcWX9jzLOiNJqZeidq9xBAzN9FX0293T
         4t8Q==
X-Forwarded-Encrypted: i=1; AL+hErFM8GNRov4/tVcMyMhmVppFkDpXCw38VN2ty2x0NC6lEM31PlEr3EJn99AtsbDCrO8ea1zhXbJhGYyn7VX5b8zM@lists.infradead.org
X-Gm-Message-State: AB4q+uEXdR11DORCov/htLTh8ELRJSenfoVXTsZ7h8WISWrbLTcJneQ9
	2c7467uzJ1x9QGzdKNZB9dyWLX6mHhJDUo0Hxr8FBrdqQN8svPhCX6ir
X-Gm-Gg: AZFdTZeaHpnag4JpGAWWO180NEGxxSIu91fRx5UVZtnYxwnnWqhn5smptGVXhezytYt
	y/a0v+DELpLGagbfs27kHTNOVmJsIb1bW1XsCLiOSuh2CYJvRYzNRQGe0uhfLHT+AVDem7FgkvS
	rGgRvOL3vyLa+GD25PaBKZlQ0sCWRmImJMBNH6MszHb09xfzum/dCRbCdgg0eRAxD7y5SuASkr4
	56LMXDOS4O2IWltKy3OiLued011DdBHEnigvuScqOdLSFlr1xx6bH/ufDPZ/LE4CPD3zFVXL7vW
	/ICPWc6RWmdB26IPhNUCmVggJP/xA91X1k/MRfeNe9PhtMWTREFplSl41KeHsj5buX/K7stkQpm
	nObcWaCloN+0i/BnlX0GCLCSaX6jbdp0e8SwC4lYsea/gL9Tzb0379UnPwMgWoEDhVj1twprImT
	0KIAbUtx0MA/1Eo6Ih9Rgzbd5QKrcNzdOMoAdry43FdF65eaAFYOjngzEwEr0mh0ro2gPYJ3RYZ
	oDHRNlfmSAzIYgCeN6ozUWX5XcGa6FX0x0swI0nSL9Nq9uGveNMlEvb9FPEQBmP25Fo4yeP84IU
	mV+jYZ3jrPinuVE6Ny+SfqcEnkkCNAr0n62vksOFPNBjV+JnJcmskSh2qJeLMKbP5gxxt76FRv0
	ncokx0tsFAOpKMRZmglwHvU6pMbi5F/2OhCUJuLwNQ6bGjUzKOyCAcGw=
X-Received: by 2002:a05:600c:474f:b0:4bc:2f60:29e9 with SMTP id 5b1f17b1804b1-4bd92d1e442mr27219575e9.18.1797403049276;
        Tue, 15 Dec 2026 22:37:29 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:28 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 1/2] dt-bindings: net: airoha: npu: add clock and OPP property
Date: Wed, 16 Dec 2026 07:37:11 +0100
Message-ID: <20261216063717.1771359-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216063717.1771359-1-ansuelsmth@gmail.com>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_223731_506502_5F17AC16 
X-CRM114-Status: GOOD (  11.58  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Permit to attach the NPU clock and OPP table to the NPU node to permit
scaling it with the 3 state of idle, nominal and turbo mode.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b424..da47bb58ecfa 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -23,6 +23,9 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    maxItems: 1
+
   interrupts:
     items:
       - description: mbox host irq line
@@ -64,6 +67,8 @@ properties:
       - description: Firmware name of RiscV core
       - description: Firmware name of Data section
 
+  operating-points-v2: true
+
 required:
   - compatible
   - reg
-- 
2.55.0


