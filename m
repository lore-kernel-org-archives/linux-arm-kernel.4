Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0518860A2619
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 11:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oT8ccQzf;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=V0K3RjRs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=; b=oT8ccQzffPQ2x+
	D2eDQOXPJW4PoAqIXE6oFXF11DSS4UYLNZVOG/VxlebwyGRVAR0TpuZqWbYMBuPoxv2wQKIGjyb5S
	DyJogvU8ZfJhVX1PR7bhP8NbqRdCjXqQcLHlrNwUiNXb341DRsOXVbelqPj40+DPFv83/Pi/comH8
	yz9PPYKA2Wkk0upIWekBrLeJa1Pccnq3oHJe9gpwRDwxPc+8Mt1EkHE9w+M5XyufuYhIvzAzwNwRb
	/QSCyk01Opu2hv+G/3RCi/sSt+8x9WfCdUNoCwAMF1Rat72Eyhkqh0zaXNxklLtf3S57zncjvpYhA
	tr073+JGPzV7vD24Y4fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdDV-00000001tNo-3y2f;
	Sun, 29 Nov 2026 11:37:13 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdDL-00000001tJV-2Agv
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 11:37:04 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso90860535e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 03:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952221; x=1796557021; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=V0K3RjRsYYraTyiV0UAPVvgdvL0hTZOVHfr0aTq20UJt5QalyHrNUrTTpTy2erICpr
         Tu+KoWEl8lt8rktaHrzIfZbzfxrInXr20ybABzC+LJRNzW4snI78gegxYUnGHuZdqKXw
         j3zceJLRq9JIQ4IMynHFw0ds7KVW1sud4ZNIUQeGm43t7uVdPcUHACDkI36Xk1PO7LuJ
         a62NyUlSe5pSNqBM+350UgQWpQxTAEbiRFNkmFUtAyEOdZCLTspRcTbWjXBFq/etokFq
         zvanZvRdeCtfN8AjibhmEKZFTAdKm7CdmL/JUBFR1y0blLoMfqvnXXL1/CMrsy3IpKOX
         Viag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952221; x=1796557021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=pjrFGOisllMat6z5E+VvmTWX868WWIp5OdEpLbvAcCJVDJ/Iq4RpXfJJh1HzYhGA9y
         LSEuFIB6ZI9p+DBXSOLE9BkZbqOp/EXvJkFCCgxLmxKvShXPVYfXbRrfHgNaI1p1PAh+
         f05pAEhHvJy6nEhE7BQ88hdY4JQy2O2xIHiJCTu+of9DGKLtt0eKv9U/ACYfp8z02zCi
         nSeld5C5Im/Or+RQ+Tx9XSCMlrX1vt5Bxlm3lP71RZ2eAVkHtehn6WE80eXcgqjfLfvp
         nZI2itzJB+Wk+37buG0Tgp1A7pkQYO0r7f0NOAx9RgAQcM4Nu9vRynugkdjN+IbAL0wc
         EbDg==
X-Gm-Message-State: APuU4Z9oQ5WxD5D7gEGcVcrKDmMN5jwNyDF5wbS+fNp3iA1622mlqYr9
	MULFIgllW1eUAzA7tAquz9O3hUh5m3ut/FTX5xN9vMSC7sG2bbWpYo8vHsTmTDAZ1L0=
X-Gm-Gg: AZFdTZdFIOvIfyWMhERFHWeqpDWyh6n85O6XSzvTkmG+MJnvD2C1WuR3pwJw84E6t52
	Wh9QTfcK9cZ41KEHTLLqFfR76DOpQ21Nb174dOy/V7fYqFs1O87Xr+Oqw/VdqHMd8Z4z/lGgE6u
	2RMx0KhbFJj04zhIs7ubOks4IAkn/a04R/F952ZnbUNDJoeMuaHApOvg3dsA95BDi20qjOBVgVa
	nlImpTWBurQQrkVSCMhiTTD4lk9AcTrsS7wa63bFJHOawUKQR5InchAtbQcUPtHOjSS1PWO1cse
	yNcj/9tHhrOu/mFYt2U/T0CkcEb5h1YNiG+ucziblsk22BkAIJLq7+XjMoISfksdXp/c9Z6/iF2
	jMlo9g6q1ENXBsbXrmHU3dG/aI4Qz04ZLvxvRLMqyv5qmZRYAOTuhIN1FshQRh5hLyfAoqizG/C
	s1yJz0+OCkPlzJp8xfwvJSr63ih8leW7qIsjN+NbByF25EWbYH8w5NFF7nWCSwgKgWlRkcNOpj/
	MsHEsl4zI3cmFZSHhaJqaTXpQPbGlbNsyda6AGvcO+9mIjCnoFwPM2dcsBzK8hgKFu8wLYV9MWB
	anfhpk5DFJN34aV2+3QWKx6FNNGByUQy+s0VG/1CYHIpqWGNvPCIGOv1kVH26gx3qwOG7kzotGs
	cXjXmXrjRg+aH5x098Vi3OG3VeEM8fIS0uPWbzoGFK4A+vGPz3A==
X-Received: by 2002:a05:600c:6744:b0:4bb:afae:150d with SMTP id 5b1f17b1804b1-4bbafae24acmr202647815e9.33.1795952221531;
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:35 +0100
Subject: [PATCH v4 02/14] dt-bindings: remoteproc: k3-dsp: Allow a second
 sub-mailbox
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-2-003b1e3365bf@tomeuvizoso.net>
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
X-CRM114-CacheID: sfid-20261129_033703_582205_108FD13F 
X-CRM114-Status: GOOD (  14.80  )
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

Allow specifying a second sub-mailbox that could be used by the firmware
in addition to the first one, which is taken by remoteproc.

This is required by firmware that doesn't use rpmsg for their
communication with the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- List the two sub-mailboxes as items with a description each,
  minItems 1 (Krzysztof Kozlowski).

v3:
- Initial version
---
 .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml      | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 278b88b7f906..61aa27a6bdb8 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -51,10 +51,14 @@ properties:
 
   mboxes:
     description: |
-      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
-      communication with the remote processor. This property should match
-      with the sub-mailbox node used in the firmware image.
-    maxItems: 1
+      OMAP Mailbox specifiers denoting the sub-mailboxes to be used for
+      communication with the remote processor. These should match the
+      sub-mailbox nodes used in the firmware image.
+    minItems: 1
+    items:
+      - description: sub-mailbox used by the remoteproc core
+      - description: sub-mailbox used by firmware that communicates with the
+          host by other means than RPMsg
 
   memory-region:
     minItems: 2

-- 
2.54.0


