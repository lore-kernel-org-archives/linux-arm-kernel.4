Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E096B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 13:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4p51pKOY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvptWvP2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hchyGhMf3Moje023MUg53+5jJaQgdi9trj/BBzzuG/w=; b=4p51pKOYyFVdkA
	L6wMz6zRKvHo1SCBKpWqmjRh2ICYIN6X3IoZ2cQ7jdefCGBndJYesZDAo31B9hQNC6zhNxGjYC3N8
	XphP8bNv701facalx6XJmbfiyEHQRzKBSnxUkPj3LOJXYPQVtkQwvuihvj5Dnn+bkMRW4Xlli7ZJl
	zR3c0gTU1X7id8P04jCFVlnJWg9yTUUpDAhYjz7hBIx5XlwLe2QgBfJDOi4wyJaOrH96mosYEhu9i
	+T2Il0Z2LTODEwJT4NpM1Q2wWME1Rg3eIjKTadgU3cNjv+S9Aalgj8IQechatcAP7DxPr11ok9GQc
	R4AKBLjK8l1BVmP6O5Bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitad-00000005gGK-2oBW;
	Wed, 30 Dec 2026 13:19:39 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitab-00000005gF9-2cO7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 13:19:38 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso2380972f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 05:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636776; x=1799241576; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hchyGhMf3Moje023MUg53+5jJaQgdi9trj/BBzzuG/w=;
        b=cvptWvP2LP9y63SBEjpxyJ3SecSTpGPxoDSljyhQojYw4DiMfSwfmGnvAdHM3g6h4y
         ICdpCsPRIQdeK1ZtQSMtgKdlKdjbvtLS+Y7h48g21pHX0wySGn7D3SNegn+VqFzkd+3P
         /tI3o+9bnwA86HrZBfG5ePnvd2Gm6rh+C6CiNsQh5i9Xp/vAi8g/umU9fxY1yasEXuym
         /Mq/CqYc4WJySSIUp+cNzqK4jDLhcpHca0MYkOhE+q8RLxFulA7GkyhsELBh/ZqXy5l7
         ex8FB7Y0+ew6OqdUMzEgPsJcTIHMrxgXMdV3bZrUtMiCbNDnZZlsx3ATPmFaoehv4xxL
         j2tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636776; x=1799241576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hchyGhMf3Moje023MUg53+5jJaQgdi9trj/BBzzuG/w=;
        b=K/pHA1nFbyx4wR+zWXepE/TW92BPZd5w2cotHSPsdpXNMM9b68krDXKPIWjiDdbrru
         juQufVqq9jB+yiSmiAZmC5XhRjdGzlt29aNTuowAIwlXt7My7wTKVnb5hFiSLgfGjYKv
         W78ss6ZbD61HqkjmKlOHV+jHsOvdzjuXJJAc0CyCpH7h65q8sJ0bJWXWwjPVGAQTmU/H
         stcOyo/UtluX134IZ74LgbXXVgjmuViJ4r4e+nplt9BRRlTnRiWriOw4xHq1jr72g6U7
         AAaTrsXpizFIyR7PeIvjYqS4JZyRTnQe74//mPv4KmM4oOt7aQJ7cnicNzTswgWvgLLZ
         VAEQ==
X-Forwarded-Encrypted: i=1; AL+hErFX5sGTSFoPcQ765sABNrW7WVuJQgONmuxevcjdVVQgmPceeeP957SenwAIY73Ch9rGLbfTZ13RPT/7mu75STKr@lists.infradead.org
X-Gm-Message-State: AB4q+uG+auFbgDddtKJBCNW5HEnGpay9F41YrmWevneoU+l2DiQG4ote
	sbFPLBQAZVvEx+QKTCOdpqXldi1JYgCDeob2Znf1DB9R6uSDUlT1D02S
X-Gm-Gg: AZFdTZe5Rj6pkc/GGoqggvr3W0PNxoGV+GhWM2Vm5csC4/z42cpCCeyOzk4Cw4te5bE
	GyrIF9WaP/e68aMUHxoqrecmQg0kMBxZXNrzIYUZvpazn+/zvcc1+YsCCWdbUO/QjPGvg5OfOuV
	K+bVC98N+MEU5Gd03oe6OO7zmxSzbVk8p05Pg1vfxSLPiKWaGhCcMxE/uPb/lrGhgzzd14a/eOT
	0yAXFOwKbAedqkujtmGcpsVRvFxFLLr819RSJjDEH+ALLBHA9yMDooFiBCci4htJvUP19pm+mM+
	jahBghnkBYAgWF9kf8rUtPaCNjib+PER8DChn8Wcte4nOP1gFP7jWAzd8FxcQu36dtA8sxRx0VX
	CSGWAH0qhB0xOrrvxlolL0NqTFUHxjHhAWp5cxPYGoCLbrxfEAjmGb1tXqsTL2mm/QN9uXA/w6+
	nVCC6KdUDNh5F5E63OIyfP2yfqR1Ir6T0gWFCVVzJ+oqCD0boLJDSgjcWZ6gwfAFMEmuRMtNHMQ
	nFGQSBd7x2mbF32LBeOsRH7FH1FVrBZsKJSI8xvPmRtLRt6Iqn0icJIfqKgN4Qp2uLJ9PrAMhKo
	6HKYjaEZvQMSTddHfEGUus0CC0sQYodkI3i+W5c+iyq83meeKNbYvladA5XS61b4EzyISTCyLGu
	Uf6jHk8rsTuLO
X-Received: by 2002:a5d:5f92:0:b0:4f1:6d66:1e53 with SMTP id ffacd0b85a97d-4f16d661f83mr13647968f8f.42.1798636775467;
        Wed, 30 Dec 2026 05:19:35 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm46532709f8f.35.2026.12.30.05.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:34 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: amlogic: khadas-vim3: add SPI NOR flash overlay
Date: Wed, 30 Dec 2026 14:19:30 +0100
Message-ID: <20261230131930.430874-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124111333.33734-1-jnieto.alaber@gmail.com>
References: <20261103164730.160593-1-jnieto.alaber@gmail.com> <20261124111333.33734-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_051937_660549_CC8A547E 
X-CRM114-Status: UNSURE (   8.74  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil, Kevin,

This v2 has Neil's Reviewed-by from Nov 24, but I don't see it in
amlogic-arm64-dt-for-v7.5 (up to 49db8ad2807a) nor in linux-next.
Did it miss the queue? Is there still a chance to include it for v7.5,
or should it be queued for v7.6?

Thanks,
Jose

