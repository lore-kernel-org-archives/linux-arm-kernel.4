Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21915606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AiVIBusJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZgqUhN6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=; b=AiVIBusJrb1++o
	QHZ1TTRZtvOyB1eENDQonWojjUfuPCnCCz7R7wwg+5OkuwpZkfNUUc7YdWidY7ceiDO7gEAuxWvBm
	AYJSx6alPj9xPeJkz8eGEbs2dXjkSk9czp0imP/uQte5dGSd6GUH7Vz//1zvhFvZIvEOaa+bHkDZP
	Du7wgWUc1Ug2UFz4qh6nEdRE5w+DWsEqMXRdPlsUbSSWjam2GYtoJvMoltPJjIy0zPARwf/Z5/08D
	ZOIPyqAhPpMejnegMMmZcYYcxcUrC7qCG5mtL2k++yWhG9Ajb15Md6gGHcrFhWON/tDfusaoHoXnw
	c+vurtmg9D0iLM+8iceA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg3m-0000000Fj1x-2SQM;
	Thu, 10 Dec 2026 15:27:54 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg3i-0000000Fj0l-0gJs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:27:52 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f47a86637fso18765ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916469; x=1797521269; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
        b=XZgqUhN6O0cLujKkd2vl7ymNpMQi1qpjC/Cuu1yZodwbVIneic4YDly5nE/pMD7Kit
         IS8PNveLGUbtHqyWGknBQyNzsUwWFrhFEPfkYkqTOcaKxJhKFLkMxsBfNOrghsjtkPqP
         ep2K8nanwtZqcefPfFkV/nhpGnOjqvSx/Q/kDOvwdRG7oV0Nhyh7/qJlM4f+FZkTC/ZJ
         Xgpp2BgHGMU19pdGBFn8LFCIrNiKNmPibpQL61fTRJLOurtGb0brFeZia6/Db1torBtT
         8E+PgyNhZhjZrmAORJuqjwHhMJzVRJl+OfFB7gG3TK+bNxU7mBrVF7v+seqTmVVAM9Xa
         6PvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916469; x=1797521269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
        b=d/Lmr3xNVHWku9BHH75OtltFihwJlGdth1uWQn2YdT5i7mHCmBxWisHdAKwfp4341r
         lGFWhBuw+rNd1u3TE3ICeOTb9NvF4WwUgSqI1s9LIMaoxEX5SamHHJVthZc7Ozai6os6
         7ovg4UD9ySGd1Tw7DxBmVKmIgPHY26wA7dlJ3pWgt8fYqGakrfAESg7zxdQIkGaqiq2L
         3q1CSbBjgQDFF75i16199RDNj2320mZLeDYZEETQ2KXz2GtKa8jNc6CqGK+ANzyN9Wyg
         hcxnZ6emYS+dIfoBcgcEXtpqdeVynH0foM/I2rrIZzyE46kTtzG6jTbZxnBZUrcnaQyx
         QJsg==
X-Forwarded-Encrypted: i=1; AL+hErGD56os8Vp++4/zF6b9A7Y4kKMrrr1MTnfKolhSRDQBYS/upAzMmDDUlsUOrrLAy75JKw9hfCUWlnYAyubXEQgo@lists.infradead.org
X-Gm-Message-State: AB4q+uFzeDCD5TTQ28bAqZv02416fOyF1Rpad6vJ9jrqYHbiuv7IOw+l
	r019LknmdinIqmcsIYwW9wXzjUoKJo9K3mr9Zprq1pyLi8/tvtX+SIy4
X-Gm-Gg: AZFdTZezill2hrf8Cl7+l3qCloKkoHSr5lfY3TkWANJrIJ3byAXqGGR/EL+mf59tDl6
	EmVwXeydKM+8nRb1etTkNIwTnb/8IO4i7QGqjAtjidFqm82sJe2jz9ZOv5rOwbo9pwoyjhRO6nV
	FYdMoRmEsWsBIWvsms1fU9F4JrxsoGD9BUosLZf8XRUuK2UuM0B1Gm6Ey/hjwhWVnAAQNPZGG3N
	+gbq8TLfFiMeOPSD7qbqPDYFqRooFi3nn43Mxmd4g/q2WwDTdq4p2nltyogcRxvnzTX+R6klMsL
	RyuBcsa9p9yxTzLJSN7HGVUO7HrRKhHb025gKmvC6RjKudeQP/MC/SnCzckFmYmZOYaMsPN+Xng
	IlAl6RuCH6WFcosjnCs06QEFJEAuyTxr09JDFhyxueORdMsaNa3xPseNLmGuH91cFxAbMJBAUFM
	bvI1hcCKeBoKS1YCFEgN/6bwNrlUHv1NN8T5BBkjsLvb8EEY+208Ly8V+pkz1LR2TlL3M/Uec3x
	Wb+Uz0QAQCjcuDF/xabGrafgYYpJd8q5vm9kuvoLpzmtylple8cpUIjRIBBxn0CUJtWnyxP1pDT
	TKpV/ZLEA+/nflD6Qg69/YI=
X-Received: by 2002:a17:902:c403:b0:2f0:2e6d:f301 with SMTP id d9443c01a7336-2f42c421e79mr72409245ad.12.1796916469066;
        Thu, 10 Dec 2026 07:27:49 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:48 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/9] dt-bindings: vendor-prefixes: add phytium
Date: Thu, 10 Dec 2026 23:27:23 +0800
Message-ID: <20261210152731.95070-2-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072750_206191_99DADE55 
X-CRM114-Status: UNSURE (   9.09  )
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f10..374568acb2c74 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":
-- 
2.47.3


