Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062CC606A6AB
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hhChaWkO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVWJVCxC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=; b=hhChaWkOjyB846
	gBMcIe6g4Wuf6sA+Nn00i81nSikevMLVigjF14LoyZMGIqqeeWhPKXwXPSgf0HHy3nRxW7Bq6XgU7
	b9sHDW+uKz2tPk41rPstjylDwqitMKoq5EswMdNsJOuFZz84hvlRI+da6PKzEXhY7Qq97wiXPd8wb
	w+SJZAnVR9LU1Uw7lJp4TDEoEq0kiSv4Fhr++LNvL5XNCmuyk2HjsL/XTVWUXzPVdzSiwgHDXtOBW
	8Rk9KEldoaMcrDmlxo457pYI7O63T3Bq6yzyhWXC07lUghRFOB4EvLZSN7khkmdQN1Ptb9mbktHw0
	vl0pjmLHaBgEhwSqOhGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1R-0000000FSml-3PJa;
	Thu, 10 Dec 2026 14:21:25 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1M-0000000FSfs-0rEE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:22 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso9066245e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912478; x=1797517278; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=uVWJVCxCvOil41auvU7Qmaw8y/9rYWdBtDXVio8Xr9G4SQ+TbGBVVAfY+IZJ6tWnqP
         wBMjZqbpemgh9zAb5saMhMfipsp0T13mVnEa3qBXXD2cV+mJPakb/bHTzrCM6JyHzuVY
         h0vw+ulsLXk4/lSGtfAE0gLf1J6d0TZ1gRGwY1XPw/cKbmbc6Tjk02gLKpfGKRCufbc5
         R64EYSQ79V6hpFBgX/fF0AhPo22nUpAz2hmLYUpQ5DIWOb3YHCECqWDU5u0qrNfNO6kV
         FJRO4rOG3XNwLdLNzsZXYglC55nBXIMKFmy6PN8YPFFoyIIUrsV0Z4CzY/L0P2GywiVj
         +VXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912478; x=1797517278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=o1M4YGZxNdMmHv8+uyTzpeEny5yrMN/SzwzsaX19nFvNhnIV54J4pEhYJtNGOseaKO
         ttmy8bit7WQ4EdSWM5T8hat1WiZBbqP0ngPt5+zzGyFRicxRAabo2zt+mseV2wqDg/iO
         H+iUyNyFnAvpTaPltXFuAjA0UN+P1+i/zI+h7QmOp85mI9JxmAJPU+UxFi9bDcvmScCq
         jtqD2JPTVzxyBvwGw39rKU9ZRX0uUQf0BRL922d7DkemshfWMquy+c7oxaneX/yeFJkT
         B93I3icy9YeAhnmEmK4GWPzV857VoDjOVXoN2aWltVBtqhlrvt5NB0MAEztOXkx2vuvo
         4bXQ==
X-Forwarded-Encrypted: i=1; AL+hErHy3KGD64iYuMeWT/WFghJP2xZl/a7qTAENEBueHgXdrswN3XnFnKkNzcVo6pK8zHabbiduwj7WEcQYCYq+0ReX@lists.infradead.org
X-Gm-Message-State: APuU4Z/p59gKwxtojTJ+KpKVZV7vVWmHDefaUXpr6DxBOAy3Ol/YvsJf
	HdWtJcI0Fa9FYlqRKJumWZWbN5Bg5dTgMeG7kw+8vw5H7wX/pVr99su6
X-Gm-Gg: AZFdTZcUesoVM9rs7+ys00++kIZgL+vvyuwa8ZhGAN/W/BfHwMgdNu4Yxndt5oPfaM+
	Pg0+wlTQhbMjJKVOKQ0/q3QeEkKPoGIyAcGKPAaGSzVLnvPeU8G04+HUeK6k3sS6QtWWFxNwEoq
	JaDwN7h69ABlbY0uRDwXHUnJMH6SCCivYg65FS5OpOOsiuodjRPsD7MQrJ33BNkAPk+rBqZCN24
	0GcIUnhOOZioJtRdyyp6gs2eZGACfsrvfLJ4/62y7jiOrewixHSYsfYycb3gWqV0ZBhaJ+16uwY
	mahkqJfogcfkmPotDSS4xQfzPDpOPO44kiCfCNPIC9tzaRyjSIztHgwEit/eHjpjB0PIoO+xYnw
	mYxFhr7cCYVwVM7EVQlZTtNO5zOaysk9m7xlFXKtk2j+tLgjc5lgqP969vU+xaIx2hg2DvFLw7I
	62Js7UcoM90yGy/+jCszdYZSWo5UMdh1HRjLiVUNc41kxd+GLNY1X9ddbYiT+kqZm/WZyaylcEg
	Lc2RnyuF72F4JZe6nhMamG5NZrSNZk/qxKN5QLaoNm3T0RnZvp5GXIhg00Osnovegw4ILwpM6MN
	ip3DvqYUJ9pQscjgO+VS2csey/6wZ8S6RYs8wr7xw6TDPxqmJsaw8bMn+Fcd4wJh/DgUffPNK99
	Irc5UOUgsK+GZDoxnJpP2iQ==
X-Received: by 2002:a05:600c:470a:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc19d60ae7mr52442275e9.8.1796912478068;
        Thu, 10 Dec 2026 06:21:18 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:17 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:41 +0000
Subject: [PATCH v5 01/10] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-halliday-dts-v5-1-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Kip4egCvC2ShmIl9JGdEFwxfnwreF5bGvxZlW1rZN2w=;
 b=4Tfk9/RSFflOoqE8RTVKApbIG8ClOnFJW+ojwBmm+AQazZn/WVUEeTNDIxtifGTFn+DD2UqNr
 QAVT9hioRWRC7VlC0IzbOCnh3LJkVJfn6TZX33oYsJ7QLortWMBlcs/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062120_284407_9E53537B 
X-CRM114-Status: UNSURE (   9.06  )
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

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.56.1


