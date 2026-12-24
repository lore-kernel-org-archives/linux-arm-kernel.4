Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E187B606A326
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 17:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WgUBKBMp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA+f7jsU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=; b=WgUBKBMpYzVeWf
	+opGBfSBFaJUQS9lTI85EvhAlUOhs4zBS0w4wjnJLSKc8wS7GGs6XzIfz4nnr7kWvVqpYL4nM27f5
	E3CejjDrxGbWl0ohOlA7J9yMyyum7PtDgZ/ErAmkZAZxFJwoXEXLwXgdtc7PUb69P/elRxzrgRdHB
	nsdJMBKp9A3vMyktg3XJR8g+ZR/CmhWPag/cwox98G/wDrciAmue9eNk+PQzFP0qBOFMClMW93YiN
	6wdqwysSgO3LG34qWyKLrO+etiKJTL3xArYGfCAmQ24FA3ubF68tQlN8hGAYU1ElQ9JP8IlFABIGX
	mp6ysVCbo1lSj4fUQvvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmle-0000000FZIa-3ihK;
	Thu, 24 Dec 2026 17:38:18 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmld-0000000FZHg-0TwX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 17:38:18 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2022894c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 09:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133896; x=1798738696; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
        b=fA+f7jsUWbekAPkSkqH0SU4xGgFwDvquHVesb+z7EqwCHolR/gK4HNuB4sUX3E6+MO
         +5FSPhxGPv72lHylHLxL4PRWwVRFdVuVlmrrvD5ChbvCGMh8dIfUzU5wvXyNrsxWzuTt
         u2qaNokjOrCXIvSDz5/ki7vAftm1KiNX/OyukvU30CT1qreeDNQ13hzWjLTC+R2tJTck
         GMxir2Bds+XfaTuOCo7R26FQHAEp7WlDpz5JOoLDk0pFSU45t52QQs1hxuRwTstnMIo0
         M2SPd7qnplMPQkGTMPnMJmGNphx7wl2h2JI/CRbArcm/ExvnZLIluuGqFcNhwk6UJtX0
         DsUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133896; x=1798738696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
        b=oejTOu+rch5hTabzsvCHWxKAVYtOUBDjUgQ5chfuGGeqp6qCHg4rOxFldFAkLOt0ti
         HIu2iZCSceH242qxC5d/a9GYdvT8xUT0ORHNEDFLVlH+Ps7mJMfMc9lyx9uhR5EBRDgS
         HZlRGCYPmSVmO+hXIfCscLW+LiynFUPxumGGGSFcsMYZUPqkumggzfk56y+iZ7KXgT69
         SqNvYN6mSAjUGW+d9LqW4hHhMaFNEd/7doSSqvcG6IuWeAVbcxY92IBZ+XyDrfVj3PIT
         1LiWTT5MQdwhnPMOiAxr40ru3YQ9Dh8sdBnT3OmVfz+ulfUqaa7BMcoBHo/8HcQaQJIh
         Qifw==
X-Forwarded-Encrypted: i=1; AL+hErHONpIPbN9nZqQrO+FRhwVa6osS2Zz/UBpnP5zB38YW0FyX9S6Hy9IQx84ZWbVqSFL8FEhkCDHhqkyJn2eh8JTj@lists.infradead.org
X-Gm-Message-State: AB4q+uGRQDTfxuOH2r7NRINMOpUBKCmh5Mz9ZmON3TIJEESrX/HbfY2t
	Y+1uWhlB6hfifEK5RbRo4IaPcjE05yIz0WSyt5v0PINSlVjJ1o7IYIqM
X-Gm-Gg: AZFdTZdRYOSH9aADTVqbRVAHyPkWr2iGyRkAJEjOQ/EANs9zGCmoirGgMaE+gVlt8Yi
	DO3TydvNsSdMNqpPA6w6oYPVdl0Zp4Ux3wjPi5dGlYkmy6wAy4RGsU12Sy68BnfdQguX2Zbjszl
	5WZM0lUcLj/u03Vs68WYBbh5J76uP/A8Sm1FbEHuwTwRh7oQHK5GFqm9Y+tXHmmlbVImQOyq3G+
	60nvTW8Ns/J0Ff6wltmsPmsP5Jo28gxFBrUz9F0PUWFvgsTJtWhUTtdNCMVxpE5MB0/HXxBX0il
	h7IMkAAMVs94qpQdwRsLVOHzY///2jJ+QiGld9IwcvO1NJb9dAJ8rOZ/RouGVxey/mYQaTeZh3l
	4mWtT5DHkOuLYAX2TvXS8tbe44vln6cPSsvIJGJrwbdnVFygvjwQvH22v0IAxE7PD7uN9ksENJR
	zDusByGTmPjkXHt8Fr80ATMQrLf2mLFGaFn3tr2HGPBMrR1hqnr7NQVa0/gGs5CW5aOHJOkrY3M
	cv+Vw7v+UaBKTjmKu7CIndR58YodbGAhm1xWM3/tvgVECacQjJpk1oRVlxzCxPNYGfeONGAiUtZ
	BucwQOONBbIJ5bT6pghJN+CvVj3YgHcqsCbb6ueLKeMN7/nMrNiqNmykl3eO
X-Received: by 2002:a05:7023:e4f:10b0:1c7:1da0:9928 with SMTP id a92af1059eb24-1c9b89494f1mr8356129c88.21.1798133896143;
        Thu, 24 Dec 2026 09:38:16 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:15 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:56 -0300
Subject: [PATCH 1/4] dt-bindings: iommu: arm,smmu: Allow interconnects on
 non-Adreno SDM630 SMMUs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-1-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=1544;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=udpQj7HdhFOCCvNitOvoqoCcuUX2LmaFbvHTU6RoHfs=;
 b=iUtqWxLHc7zfU+O6/AkTkKdXHGx+UoIqqv9y4zTihqWl8aveeqd1SIE2Xm8U7G5V+KrdavO+/
 SQuiSd8MolgD3ctyIkqfLRWJen8Vz8JubIX5YnLZfneYqdhpHnyeFLG
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_093817_160953_0C384693 
X-CRM114-Status: UNSURE (   8.86  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MMSS SMMU of SDM630 and SDM660 sits behind the multimedia NoC and
needs that NoC's bus clock. The CPU reaches the SMMU's registers through
the same NoC.

Allow the interconnects property on SDM630's SMMUs, except on the Adreno
one, to describe that path.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml          | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..b964fe92af95 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -670,15 +670,21 @@ allOf:
         clocks: false
 
   - if:
-      allOf:
+      anyOf:
+        - allOf:
+            - properties:
+                compatible:
+                  contains:
+                    const: qcom,smmu-500
+            - properties:
+                compatible:
+                  contains:
+                    const: qcom,adreno-smmu
         - properties:
             compatible:
-              contains:
-                const: qcom,smmu-500
-        - properties:
-            compatible:
-              contains:
-                const: qcom,adreno-smmu
+              items:
+                - const: qcom,sdm630-smmu-v2
+                - const: qcom,smmu-v2
     then:
       properties:
         interconnects:

-- 
2.56.1


