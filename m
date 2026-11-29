Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68A1606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 12:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g/tJO1pR;
	dkim=pass (2048-bit key, unprotected) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W2oNe5o2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=; b=g/tJO1pRq5ZOn6
	4PL65R6GD3RA5O4PUdduzLWOtOF3u+gnL0LEe8d5g09GXc85zPK2l1xXfnmaXYv/g7jurFCkvZxL0
	LHufqEdDlZiozBPcdPLgXYh7NdPRzS9AriZ49THK1uVWFkInAfIaDZv1y2gX5SV0Cv1tLO7PRcYZs
	C4uDOY25SUfTD3DD0UlKwa384PFKNJ7QybyU9GNsTs8XcdR4+EBwx0VeTxzV5THJcq9skrMz3Vf1U
	AGShrO4drpN+27HdwU4MvQg2Mye0LjOApYgdANTRn2ed7/Fg2EYg3e5ClZbhxQD1QPeN6oOV0Ncba
	LnLSoFp1fiP13lE/bTAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdDV-00000001tNb-3Oge;
	Sun, 29 Nov 2026 11:37:13 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdDJ-00000001tIw-0AMN
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 11:37:02 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so77724315e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952219; x=1796557019; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=W2oNe5o24eHEQag3hStbpCQrAbne1FczPjsIqr9M/ZXvU5oWL3fE7j+vOhGx2lwlm/
         onVH2MuiqoP2t7BH3Z0R4FDk+iFoHfNo7RCi8uXuEiQp4kmVXtPdjRs1ukrwcXt0O+Pr
         xrFTPdFG6torwoBzK1EarzXc+5ssLCQUi1/KH25JTbduEPGfQ3XABesA9KQF/w0c2tz3
         WEyiEv1wGVrykkf3ZSYIIjw/2Mc+D5Cj1MwUfjnMMVz9b7awWmiSJNq2sHBSqsNiCLXJ
         Bcne1Fj7HN5knIhGb85PGuzX+YLY+sAHdkpk374gRnJJXq7dY24cEcwLF4gqX47xmJEW
         L4wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952219; x=1796557019;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=sGNNvawjQwvhn9K7vYcuephm/y5DEtXr1HWbkaVKy3zgeN7gZl9rUnoL+oKnOfqdP6
         lWRYzRo54ZpvSzyQIc8cGMI8IUVf+gKHIgUH4MkVoAZBQ6TQ6bFL+74grR3Li88tlBad
         CYWRJaBCzlR/SW+Xu8thnsJRMVejqpbdZ6bxvLYXhB6pgK5OepuTQ0ip+Qu1QpEOaRHn
         G0VXQNNp9gEnUV8fs7K3EFCKe4o+e3A3kJ7e8ntIcCrVmIlYGfQDjSsjqM5VedLpW9TV
         nW8m4bI6H+fyy5JSTwmh1HLKpXaHNLIayiq1K+G911Hzcv/47rLVBTii3ecpBjr8abCX
         NDog==
X-Gm-Message-State: APuU4Z+75p5ZbRBuoSQLk2O949931FD022NvUNla48xi2ZdUNOyKL4H0
	RLgxCdRfNGt3LTHA82+YuhL8TI9ZZ9vGppFfGl394E1KKGhcT0GHxJOHnsPS2lohXG8=
X-Gm-Gg: AZFdTZe1HfMqpiykCntEi5riHilFoYTQ9qNHyrs7GeEUCRJP40KURK65/6GO7YPNoQt
	9Q25tDE/3Q+ueLAmRfBFmKFPIBJ/LfYKuLTfpSrRsWSUBTqDS8Nrsv6fVOpychNM1O+BS8w10cL
	+96AQDFJfjOJlTmEvPs2ZuO+8wdDO4zNf9YK7qM8TRBrAEDSMSykciGPtiJFFLutMWKaxzMBsZF
	KAKQp7BBPZghr6hVHnUrOxwcRkTTwsH9zIloXpROKbRKWCIjdvURKF9LHi7H1AYzVhgG16zbBqk
	CiuuuM4wtk2Ej5zg3Gydsm3oiMBoLGu1Dy4zy3d/iaoVUON6xeZPzmIaMXNrr7IdVJL86WaL5aS
	C+L2LyQiVKyHDrDs48mWUGX1XKsOEculLSp+J4JmfqJWzXCYI5ZPcz8RIpbPgoVQmeMng9YDlrw
	xitQ/UpnTSw5btLIAo1ZUbdc4/ZBD+yvXVRawkBTa+ixpfahd0PJBg9VDoDF7ASrkDH9ylmEfWD
	K6eAofzOh+FhHTKhAbR/xIyr7J1TCtqQJvXOWfWMVc2Osy23LnLNa1Vh4ia4T+QqohiWoYvozr9
	tB3C41DYyWZ0sUjE3ovR5Wy3v0OAis+vKmZfumsl2LnIPDz0uNRcazso9M2Z34cI4BYiYhikl3U
	owTHei87tu7jTjgOgqtRyuUFfaqzJtb/0vPhJpq3Hd0LHaSF1Tg==
X-Received: by 2002:a05:600c:848d:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bb88940f1bmr599635895e9.34.1795952219141;
        Sun, 29 Nov 2026 03:36:59 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:36:58 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:34 +0100
Subject: [PATCH v4 01/14] dt-bindings: remoteproc: k3-dsp: Add the L2
 auxiliary and DRU regions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-1-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_033701_099769_A6A0DBE2 
X-CRM114-Status: GOOD (  10.35  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Besides the existing L2 SRAM region, at least some C7x DSPs in K3 SoCs
have an additional region called in the documentation "AUX L2 SRAM".
This is just some more SRAM that is accessed separately.

Also add the memory region for the control registers of the DRU (Data
Routing Unit), which allow starting DMA transactions and polling for
their completion.

The two entries are optional, so existing device trees still validate,
and are allowed only for the ti,am62a-c7xv-dsp compatible, the C7x
generation that has them.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v3:
- Initial version
---
 Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 8b1ed384ef22..278b88b7f906 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -122,11 +122,17 @@ allOf:
     then:
       properties:
         reg:
+          minItems: 1
           items:
             - description: Address and Size of the L2 SRAM internal memory region
+            - description: Address and Size of the auxiliary L2 SRAM aperture
+            - description: Address and Size of the DRU real-time register page
         reg-names:
+          minItems: 1
           items:
             - const: l2sram
+            - const: l2aux
+            - const: dru
 
   - $ref: /schemas/arm/keystone/ti,k3-sci-common.yaml#
 

-- 
2.54.0


