Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BC6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BmQqSp7O;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUAuyDN6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3c8ThEP1j5y+/BVuWYUmIX/ZLEECBDruBfVhom42TkY=; b=BmQqSp7Oy6W9hL
	WJe4vWrb5AC0CuaMXxk0LR6MPRtNDcC5pEhbb5h4ydniGnkkwKzXpPG4DdwUXUtWEZkzgMZclcjGt
	ka2Ns+nuX106G0TzgodS9LWhlJoIx/Y6Zg9GoCPRAQ/rRYATk51Npuo7dz8suPOgLcV8YXotF5RS6
	6WWCF4+qJ2DudMMT3guCHd/Dd6zfaV6nCE85k31q3zKJ5NBXgbQDW+yy4k8mMGekjo0rK/gSPV9xr
	InfAbIRpVTmpVGGvEK0wnejjHpIfXz1I5xLW0tUS6ZnC7L8dP3P7XwNbdria7U9P3JJz2g+MjwRig
	UiQRczdqKEXb7akC7/nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUwX-00000000i6o-17mr;
	Fri, 04 Dec 2026 15:11:25 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUwB-00000000hzH-3UPd
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:11:23 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5198302d38so176638266b.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397062; x=1797001862; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3c8ThEP1j5y+/BVuWYUmIX/ZLEECBDruBfVhom42TkY=;
        b=mUAuyDN6GqBEB3M15LGaLF3gGps7gniRzljLLYqlP/p+P/ByHsCOydpzbNT/OX1nbX
         rJy8vzhz0AZEjrK28mvnpNeBsXG5Y+mmeKtOKn0Gy+QZLi+Sor9GdKui3x7TjZkvhgVd
         uMAVu4EFm63HUwq/l06wHobvP5UUA4yBido4UeK6fc8wSAtYwNhAD7wnnIgq9r+TtER0
         q3kAM79L5UwP+OMUBrTLYOcxTvAE9Rt6erzYEEhpoTG7Ks9ltOeIr35eZotXKRoqeLzt
         Z6GEyj5aQCoUDbGpOYO2+7AmxecgcJFazMWpQvAZBZm8/++Tz4mNTCkMIG9zk8sAC4Eg
         XjqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397062; x=1797001862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3c8ThEP1j5y+/BVuWYUmIX/ZLEECBDruBfVhom42TkY=;
        b=hH7lhHG+zKWLAUESBDTWiPudQQOeAPRG+tFBAuv0mC2QVQfT9A1v8e5z5XpOzqxJs9
         16dH81DYmG8pfxPNfaPLuQQJzfHan/rgilCBesa46vX9iz4W89E51xgV13DEXslC+Tgn
         U8I4yzcTKXY9EAZkVMcg2gvz3BchZXFaUIz0dF8dp9rKvyOlLEjXLDA+aYXEGWbgLowQ
         EL7EyBgTy/nt9BvFQ+SYGe3o8gMlMfd4VZR02KVImxqQbEe2vB9tkEv5peI6ci/RyoA0
         xuBC0YJC+46tjJZ+Frhk7SCqP/qIryu6jYo0dMk5fi80TcIsg1A/odClYHImdkQPymfV
         CX4A==
X-Gm-Message-State: APuU4Z8RehUNje1Zu4aDvU6n37ARtHZ3zL3R+8AV6/5dh5eWq9nF92FW
	DTfTPsYxhHCJSWFnpxdHYd2BWsba1K32/pSh2pSPc3vO4fngk66HqJa1e6pztjd+
X-Gm-Gg: AZFdTZcK/NvvMl9K1XL8BMknAGsdvFofDJ+oLw40/B2JSTKNmUsn+sSKSBQJVGXM2Lp
	kDXir3jHuO1aJG+eHYiKe6G7CwDOZgR9v6CF7w6t8xrkeTVr5YGNUH3hLhtAxEAThLIAa0l7o3X
	uW1bu0/YRRVkVYOF7Sgxw9X7DgUZpjbzIBC7+JbFvITaguHqRGBCXYFv51pFs2fOBdS7U/qoV3C
	D9E9IhF0jBY5ab5+4Y5cmPKS0vM9BEhoOM/GW+JL3ydbkhulBH0S32RfnJvroSLsuqm8mOGTh2w
	iD/2jMAG7ykJUY3q/R/GuCszwSQJkK2XyDUbklGameGLmI2s45oVmYiAxxfCQ7bn8OWlOMtC9OD
	r3lEzVRGWrNKEcjH7/VMK/iM6/XuO70u+BsRWLQYt6rHCumNfm/x4xf/YhHGPnN890lDycbqTqs
	uwM3jfZNiwpV3r3WOnuWCRfXmWZSREdShOLYzsa0Kz4ql8LhtHRHSvU3GXHDdjmvk9hQ5LgPOIl
	R9J/xSTI+Qg6wKUpmjXeKndSvIp2lxQyJvSK/hR1I4/uO2obk5ceMzak9OIsJULXeA98k/4kb2q
	6HebWPfOxlZ/N/S33ds/hhxUsCmI
X-Received: by 2002:a17:907:73c2:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c526200212emr173743566b.3.1796397061803;
        Fri, 04 Dec 2026 07:11:01 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffe1bsm128070866b.50.2026.12.04.07.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:01 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 3/6] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Fri,  4 Dec 2026 16:10:49 +0100
Message-ID: <20261204151052.393800-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_071118_271277_8EF47532 
X-CRM114-Status: UNSURE (   9.90  )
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

BCM47622 has the same timer/watchdog block as BCM4908.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
index e5136a37b..217f621fa 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
@@ -20,6 +20,7 @@ properties:
     items:
       - enum:
           - brcm,bcm4908-twd
+          - brcm,bcm47622-twd
           - brcm,bcm7038-twd
       - const: simple-mfd
       - const: syscon
-- 
2.56.1


