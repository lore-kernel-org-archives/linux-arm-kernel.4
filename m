Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFF8606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 22:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z7ZOsY0N;
	dkim=pass (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=g/5nQ6v5;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=NeU/VzCd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K1428hnbXx0lDKKwfer04kilimARKEvJ3l1ZQF/kI1I=; b=z7ZOsY0NNl5b5/
	7SDkA6evzuNI2GwIFRTdCSKd2qAOWq5pwBGfX0LQOrN2XdJWITw+xizKqFMIpZ3s7q6JkricOHJPX
	vtCFd3bDQh4DoMmeQc5rkuzCe9ezfyCDD87jpZf32o73TWxJWSD0pO508pJr4IZ3htcPch8u+jyQG
	ODf8SjxGvWW6PrsgF6uu25vtwH+WJO3viiN6y8B3/VdYYpx9/pICjMTRgoExyNgBpyX6Fu/Yavh3d
	MC/coFpOyho/0Ejcle1e8bX9i2riNls20k/BBVN1LCPhkKt41wAG3UXZCiYJ8PyORrEB3BZWDt1Om
	9p8BbLUULo55zcqbY2BA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQjr-00000001GoA-45RZ;
	Sat, 28 Nov 2026 22:17:47 +0000
Received: from smtp.forwardemail.net ([149.28.215.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQjX-00000001GdS-1tpC
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 22:17:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=fe-e1b5cab7be; t=1795904247;
 bh=K1428hnbXx0lDKKwfer04kilimARKEvJ3l1ZQF/kI1I=;
 b=g/5nQ6v5jCkX0WEeaam7Imiq/z7cyiYEWge54SQC69l9wnZanHccSZgUv98P1KUL8PqQ0QIgS
 plWrMi/Qnu6YS1oEjWAzNohKBVaPLi8WE7eKUIBuEdMFv6xCdLTetNpibSWLuFRSkw9VwJX/vph
 yt25maHmU8Hi5CF2u5X/CtWnJ8eGRecPSY0icW9b/+zgpAkJfjf9unarCnNvyJayDzhISkSwHHW
 lR8tBCN2bdOAlMYuCPW9E0FKtOToMci3sIJHUfUv4VOTr2qsgc1lYDJDdR9SA657KFJpQVj7gLh
 6mVHsDORWoLDoyddl/lY2ohHdD/IORZiLMlhWxRV9b6Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=default; t=1795904247;
 bh=K1428hnbXx0lDKKwfer04kilimARKEvJ3l1ZQF/kI1I=;
 b=NeU/VzCdH34evCFFQ/5CEZtIEnjatXnuYh9Tv0yBkXn/qqdaGbUo+uukH57aZ8ehpTdwjA7W2
 mdqSgRmLkS2Blxwj9NxRY/52MUUuQbKsybv2s2qt09TZF4ULNFp6M1JiSmgzeNUvHIrV/bzCnTH
 4eeGwG0kXSdyAbpU6THxc1Y=
CFBL-Feedback-ID: 6b0b52ef265b4cf8ece3f81c:c9708f9057531e14bb39eec7a8e59edb
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0b52ef265b4cf8ece3f81c
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.39
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Jonas Karlman <jonas@kwiboo.se>
To: Srinivas Kandagatla <srini@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jonas Karlman <jonas@kwiboo.se>
Subject: [PATCH 1/3] dt-bindings: nvmem: rockchip,otp: Add compatible for RK3506
Date: Sat, 28 Nov 2026 22:17:10 +0000
Message-ID: <20261128221713.47445-2-jonas@kwiboo.se>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128221713.47445-1-jonas@kwiboo.se>
References: <20261128221713.47445-1-jonas@kwiboo.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_141727_534039_CA79F5A0 
X-CRM114-Status: UNSURE (   8.42  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add compatible string for the OTP controller in RK3506. Similar to the
RK3528 the OTP in RK3506 does not have a phy clock or reset.

Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
---
 Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
index 7e4d5e1c4ced..52f2290a8a50 100644
--- a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
+++ b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
@@ -14,6 +14,7 @@ properties:
     enum:
       - rockchip,px30-otp
       - rockchip,rk3308-otp
+      - rockchip,rk3506-otp
       - rockchip,rk3528-otp
       - rockchip,rk3562-otp
       - rockchip,rk3568-otp
@@ -78,6 +79,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - rockchip,rk3506-otp
               - rockchip,rk3528-otp
     then:
       properties:
-- 
2.56.1


