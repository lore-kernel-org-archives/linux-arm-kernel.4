Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2ACD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dQ+mXxdN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=VbTK3cop;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVSvkr5/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=; b=dQ+mXxdN7Su8MY
	GRoQYOMWdKm8zHX1Kmwd/Q5gMae0GQeh2+ZDVbwjZiR8gW5BF+61G671P7jcVi69JRIdrir92NBjt
	JrVlkV/+SWhx3OZdMk/7JTfU6EFh9VBWllG/oGmhbVcSKx5gwiifnLmv+KB5Lf3P0HMZTN/45Yzvg
	SDe2/P2HFAO3R8+bbdyD+zxg82QHPNfVj8bz7nSoZjLywSH9VDHv56oJgrubYoBDnIvZ6XbVIr9xX
	g50Hdax1iwF/o8PtlGWywlI4jOvZlyaaI6qeSjfgwH6jbpAjp2daTDHAEnhY9uN/bmYdrEdFHG5uu
	pyf8rqme4JEq9C7/C5Kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIt-0000000B52j-3spm;
	Wed, 02 Dec 2026 10:11:12 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIo-0000000B4rS-1tsc
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:11:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=; b=VbTK3copHC+/OkDL+gtaVaBe0J
	kJqZVrxbqDzZ4SuILix0mdiiHqL6WqCtZ2v35fm1UxQEJKff5TX4d0xs0lAOBH58P51PaittxZATh
	VuZpG/aQo+s2IW+qXYWBMPpbY8eyDSNX/mxaXxznK3POuYLu9F+EtGyr5HdhmjlZnxchuil7GjvM8
	m8pzeMMjhYfZAEKjzdR9ow0eRcgoky4ztDw0Lnb5EOAjVrse49FJmg8d0B4hSKJqha/rbhooNP37e
	LNO9GCqSgLxqo1jauQoyDozWLLpwPRNohC6j1gKiGe8pWm3TlhWfgu4fiqZ1z9amgTmHuvqeA6yFy
	o4H/8FeA==;
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIa-0000000C8eF-2gYg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:04 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1534129f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206250; x=1796811050; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
        b=XVSvkr5/PjNyEgl1AUG1deK2/FFCvhDEQmqDL9ZfXI36kciCiwBU0Wi+c01B13AK5w
         t2p4WdXlUmBVPU6PfwfaGOEUQuCZ4/FWpPNI3YXb4zKUcLVzAUsLTbBm6MS/NjbMM4VO
         /ByVNpS6r/6qpXU2Pbj6jPbmlgHYB74qabfuecMQALmPzCl9Wpimq0/BbON+13iiRhBJ
         gdCI3f57fjMzGappAFDcU0YX4GUauSjYK2O/BaFnadobIX4xXsd0yXhm0QiSAXmDOGjy
         DAbVv2lu5HKi1LRX7e1xAvLizODdpnrOKa+5MEbhl8LoI3JpFAxH2A/1M1oXbXB/h03N
         /gMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206250; x=1796811050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
        b=V/h/O/w+U2fRw0opAMP/3MckcM6RgVo9DpxZweNR3Bz00/Gojuus88yz3Bm8FbunnV
         B/sYpcKGba39YCMUKU1OoSNc/uh3rYZzXeOTLlJ1AyWBRbHwd/gOZtB2vQXf6A2IS1hf
         iIMtRUpLeYnWjB0bDkz+2KngbOZezaRjSd+TtrcrhIDTalL7+oDzZxkRoZ+pNo066UgK
         n1nk4Q6XV8xmQlK8tOYXTylEpBdcTMMm9OsuhyYDE9tEFy9VOSB6RYQWHirf+jjBpH53
         thfQ+HzrBX1IAlkZv5HvYdHo5L0RUeTq3pHP8LzJS9U89cFGkxAwSjA13Wba6mKtO/RQ
         Znzw==
X-Forwarded-Encrypted: i=1; AL+hErFoj4bL4bx4NIaYKpiMF0gYPOw9KuV406DlfyO4HDZ2R2l9WsKygtjUMoMHwrVhBThYrD52509HS8Uqe2HjKSVq@lists.infradead.org
X-Gm-Message-State: APuU4Z/Ai8i0aMknTaBVz/OiqpueJ+0Js0MCMxmqgzgyPMDUCfbmu+iG
	jfuVaQybNtp3BDak6aqR/5srQ7Mn0XgmrNVTqZhgQBYwkX9BXQ9ESWF0
X-Gm-Gg: AZFdTZdXlvYZcT/x0X2tsIeE+FIaO81j8TuSZl+zdM8GmTG0IURD/2scz1a4CcGcO6X
	xMmE7Gwjng1c8Lq2EhAtl341lPKQSOhffToxV/gFMjMfGPN4QKOkhELqBnILSIcyPIP4614DT+u
	0ZkgWPXMFWkIhnlX0eCgp/CJ3ZKWHgM3/kmFrgZCDLjSsUMdSLfmWo/Lhlwb8q4yXO8g2OXVO3j
	hH99fuz1Yac6ZSoke8HIt406jtsffmF3xibRmm+LeWLA69JEv0p2Gi/xKweqRotmvmBatF4Xi4x
	EprJ+yUeqwLMU4NfDYS51DdcpKAHZVQ0hHwl0ChYdoRRKZnS45C4ym4Hgk/lK10dP7a2RTrgY0V
	aFGW9pWr8YaR/61LyfFs7yJXfwOHjS/GR8pB4r7iR8yjobpCUeQ4vEI10g47NYAiQ+Z7bc6Opsv
	6qh72z1IWHn+7O+KnZy+72uRzz9NMDQDZKG+/m1z29IBb/rsZzzjnF0sU/Yj8c+AxH/fEuFKjgn
	rrqc7NrO2WlhOhRNTc4MEMJkyavxZsmVb+aRhyyBoSIKWYpEAfdhBrlretKB5m48RVL2ZH0lMse
	gZb4tecDXLL/QtILgr+kSt+ZOU4uPmT4jY5NOjOrcUFlYQ==
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr952199365e9.5.1796206249826;
        Wed, 02 Dec 2026 02:10:49 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:48 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 24/35] arm64: dts: amlogic: g12: add crypto node
Date: Wed,  2 Dec 2026 11:10:25 +0100
Message-ID: <20261202101036.116145-4-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_101102_634350_57272FF5 
X-CRM114-Status: GOOD (  11.71  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexey Romanov <romanov.alexey2000@gmail.com>

This patch adds a crypto node declaration for Amlogic G12-series.
With the Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 3135566df880..df1383f86366 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -1742,6 +1742,13 @@ internal_ephy: ethernet-phy@8 {
 					};
 				};
 			};
+
+			crypto: crypto@3e000 {
+				compatible = "amlogic,g12a-crypto";
+				reg = <0x0 0x3e000 0x0 0x48>;
+				interrupts = <GIC_SPI 180 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clkc CLKID_CLK81>;
+			};
 		};
 
 		aobus: bus@ff800000 {
-- 
2.47.3


