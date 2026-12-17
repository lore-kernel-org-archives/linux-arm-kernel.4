Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D92606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NFLd5ofP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJnsbjhH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k7X4+b2gI1qVa01p4Tuu3BoMcn8Cev9TpP8fPG/xYmA=; b=NFLd5ofPsXSSEL
	q5aw4XQqnKBuoR4bFQxx9jM4b9t0W8Ze91FXix6vb2LnLB7L8EsyZDGUNM+QxSrfIpY8EOKcY5kmp
	a1RZ16BAletwjYmk+swKQGaATQj97UzT7nyibLobqmtH6bBK6AwRn4r1+nPjlMNJhUcV3sxrs48cr
	NuEUWeTi4JSEMRr1g7CsVvK4lC3fN46S6iQ67rS07mvizcD9Oi/pxEniQTYZuaZLL9J/NR8OFXzOr
	R2k2aMH+Xd++ek1WL8FS//wMv9kAhNazv+wtLf8iXejRmfXW024PvyDZuhzyfb2DD54Dvb0Qrcu1Y
	cyF/kjghLyrSY//HDMxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEj7-0000000HSC7-23z5;
	Thu, 17 Dec 2026 16:53:09 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEiq-0000000HS1R-4B7J
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:52:56 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38a3a7cb097so1574044eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 08:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526372; x=1798131172; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7X4+b2gI1qVa01p4Tuu3BoMcn8Cev9TpP8fPG/xYmA=;
        b=qJnsbjhH53gb18iSCiynfbiKodfcy0/vCRt8KMIPjr9iWJfgrEiJC6/JS/fjr8IplO
         9pDPhx2ROLgZyyzl9z+E237J2pQdkC9NiBG2X+sFdxQhD5ef8Z3JD+BWId0tgduCV4m1
         JrbD8XFBf37gJOKcFN+QlI1AoqcNZrCqz7OTDZZigdJKISHK2nVGosQCjSLD+g8gqRA0
         gVYFUraecPT5sIn0xFv4Wwlrp+6s5gb7Ayc1uK/A3aOsamvBpZyMrgufSvjOkSkDgc2Z
         KF5jDyrJv2t6R0x1i65yrf2WfL4KQ1RhWXbKlGBlr4P10FLy86n/IolqUr7SGmeR8BCO
         Jyzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526372; x=1798131172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7X4+b2gI1qVa01p4Tuu3BoMcn8Cev9TpP8fPG/xYmA=;
        b=yKpNnjevPllGAenvrvAzG+GB19ib5REwR2W80yVBKB4hss53sgmduDNB9bRJkwa4i/
         dIS76uaAUO+NgTBpFBZj9cUkMoN7nVkdUdZ1VrZl6hYJeEp7M0LevtVcD3APJ+++pk/Y
         3YmI3+wXW9fdixtDEcKnmxk5KCcsmgdGPAD8/t2Ylliv3sV4u7wSrlmGOm/fnUdQxs21
         avzz7T73mJMSYtNTiXLTs/39Bomkm1SyZFQSjS2+vmiflexioNwMebqcKUJvzBbosQNg
         ViirMvfqWvfmVzYsaFo8jpBgaMbjY7qm8/WL/JfBJWY8Bcc0qwm4u96od4R05ZB+uvqn
         U3tg==
X-Forwarded-Encrypted: i=1; AL+hErGY8VL3cro+YZ4rb2kSaKcY3OmE1aQXqo1XvMZTT4QEyR+eSJPGwP02TasYdpTg3WYcTV0pNP8rYrKLfENtaggi@lists.infradead.org
X-Gm-Message-State: AB4q+uFrnGTGtjBA84VR3gBRVoB4WWYt5Ed6p1gHVIpEjtMaDduMF2GI
	HO0GgsgRmJYyPMgIE5GLUoZi4qdvn2bHxkAPFs8DYCrvPLeIog4pNdKX
X-Gm-Gg: AZFdTZeAZelOye2LANZly0j4w3Fv25gqcd0ATtVXzOaljHmMQjMo8puNGS8r1o24ydq
	vh1bE+DzL4KxCGjyZ+09rTm/FERhXScdMbXrFtPG3e/xlbK7svasYtKB89a2Ll9yAbETHAO5oQY
	J01CT3Y+kSSRSRg2OCzrPWeZ+pAV/o3roKQAIwHOymWPN2NW7JSES4nNmdQZan2PKNgRpGuAdoa
	QYYtG0PXFNCRODuLkTybxlzg7kbneaGRIUmTN5llAZbA9rCOKtrm7vhMl+P/OE4bBuDgHg4Dqgc
	rHDT/0e7GFVjgQrpTOw/FRfPRZdaNw3MVWrNmrly3vmenSDKZvvu9Jva/xuXCTDL36YOSaZgl0F
	EWjbkzKCsVS1AeJ27z/aUgL5Qd7dcIeqd3YDsbntlvKUfxBBLcF/EdFCO7p/cwox6FzkOKJBqbY
	dciObqdlBdh7hbt8jWwxadZXpk+dS4pbXxsZ47LRljbWudHDO2XsnzWzN+4GgdmPRyEDYFiUEnA
	rHr/6ob3kn4l+ThubJ0CUBhnSNZn0PyS1AOYVn40MEKXoK/KA2oRAcOdXOQHD+Z3VWgeYZ7RlLb
	Ttj6rXARZA6Zdeh7sA7mc9TY4GhN+XKRXj1p1DYtbA46dSLW+2QtHTtxg0fov3CoCa1jVHILaFL
	VLHa3WBLvJ/yydM13PSBW7g==
X-Received: by 2002:a05:693c:a795:20b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38a725f689amr2186801eec.5.1797526371939;
        Thu, 17 Dec 2026 08:52:51 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm22600755eec.27.2026.12.17.08.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:51 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Gedu Information Technology
Date: Thu, 17 Dec 2026 16:52:42 +0000
Message-ID: <20261217165244.2284702-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217165244.2284702-1-weihong.guan@gmail.com>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085253_082497_ED85392E 
X-CRM114-Status: GOOD (  10.04  )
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

Gedu Information Technology (Shanghai) Ltd. (https://www.nanocode.cn)
makes the YourLand CodeBook, a laptop built around the Rockchip RK3588.
The prefix follows its website, as YourLand is a brand name.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v2:
- nanocode (the website) for Gedu Information Technology (Shanghai)
  Ltd., instead of yourland, a brand (Conor)

 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319..8d3adc1dce 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1176,6 +1176,8 @@ patternProperties:
     description: Macronix International Co., Ltd.
   "^myir,.*":
     description: MYIR Tech Limited
+  "^nanocode,.*":
+    description: Gedu Information Technology (Shanghai) Ltd.
   "^national,.*":
     description: National Semiconductor
   "^neardi,.*":
-- 
2.47.3


