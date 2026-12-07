Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D305606B293
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FA+kXFf2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqLp8jqN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=73/XvJ4L0rv5olN6sDZY55z2lGdblxrqbANaPhLs3qs=; b=FA+kXFf2xOhqqM
	Mc6e33R8X7dqcg+64KfI0cVwtOZznY0Urv+11PXVILYn6tJaDDdw289E7iBYTvBeXiIV0JAJLRmHl
	O0Ftm11V0q5RnOEPlPaAgdg8hrhAJhsF35Hskrs6JLeQ4o/RoGErP3BEuRh4p+0nQKjgxp89LE5Am
	nngRkVtNOQmhS6fXDZekMrL+L/dul/2u+2ZWUYsjR8auovHb9g4VdnxJxyyvTdhU8NmHnnyeoA9OM
	NVxJ//SvAYayESgrIXrL6HWTBh2YXtazhaBYKRypNuIhFQFH+W9/ISpiyQ2gOSSg0akCrbLb/dniL
	sp81uQHpCHxkQzHjaJSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY9E-00000005fzG-2DLZ;
	Mon, 07 Dec 2026 12:48:52 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY9C-00000005fwu-2FKV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:48:51 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so1944109b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647729; x=1797252529; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73/XvJ4L0rv5olN6sDZY55z2lGdblxrqbANaPhLs3qs=;
        b=kqLp8jqNoMNfTeG76Hg1MYCKoWyKOA73PRy7WzCVqpJUfMx2AF50hECY+1fFO9hj9c
         L7thEpjj6unPRUd3xDUtU8XXKfidTVekMiXKwy8T5qyaQX86/tUF9AyoJjyAbyIrdBxj
         oeWLCqshw0rz2hq8sF1zfr170DO2Tx/ITJ73ulmgV6WfiXOSafE0pBzU2DatCZDTYLYw
         TObCPtaxsJS5+EPZiK/leAswtyBuRPrCNMqoGmQKvQ0WUmAikWy51eUMg/8IDtpgW37W
         jqys6uSw4eGYhOKS2qmXAntHLeGRHSakgBXaOlyD9iVzKR5CqIOLfHbedQC9WYaEZAZK
         UC9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647729; x=1797252529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=73/XvJ4L0rv5olN6sDZY55z2lGdblxrqbANaPhLs3qs=;
        b=EtL5Zw0M5mcT+J8G7bfaJFnyzPfs8JpM48tKI6ERHdK9WDe++IFxSFaG2YYI0k7JLQ
         WEi5BQq5KgRKsfANKrg/ykJDtDg2Gs+WbDUShGfVQyvxVY+Irn5fobf4Z7N2A1iU0UER
         DpQbwjZ8mIdRefl7ZKtS9IpWUj7jTawiCJQQFWOSPYEZPgYTcOo7bhgIMiYesGfEdddH
         DiNjFdpeP8MdgAOya9v1hKN0IL8VFNRi8ULMkUbIOKFOnrNejDCeC/jn4Lcur7bgjGe2
         4M7oBrY68LE8nNXWaL9wuFO6XkhizqfLhPR2uBn1+iFZRx9DNsLkVvFxLzT0YTESJsxF
         8YCQ==
X-Forwarded-Encrypted: i=1; AL+hErGi+kgp6WC8wH5iRqiF2gPaiI+4sG44bb7l/wz2XUbkKcEYPThVybeiZ26B8/Jd+rcwnUCNQ35zlaNEHM9/xQn+@lists.infradead.org
X-Gm-Message-State: APuU4Z/vtOcFm50+8m/Xv2/olxM4jJpeMV9WH10c4Xr+U2p2oZvC8vtz
	5n2403xdMuxr/PP2AUfl+3PpJfx2eWP8ySeoJ4hrII95stRODl+8m+g8
X-Gm-Gg: AZFdTZc0+dW3/8vwjpUac7OiYXRpY1Efp0NOI4fKX+55okbpVRSm/wpvJ+pMm1lVZK5
	eiAUoM72HevFAVRbcQkjjTVm9Ws5O5Mbpuk+WdPitRUIJWuyM9pV1EbAhGRMumTLkiYDfe5+0pE
	J1HVchDTob026CYj1Ycq23DkLHFGlpTrHVYp3mhD/xWvKz6iV+vGtWMECx7HFZTw4f7Rncbjv5Q
	hVb1j6UukpdCVFYRz4R6asWKWDYIZWMgY9C0yKqBTz6zXLmJd5YjqgrFnf5ScxHivuuzh57Pic3
	cnRUK/8n33CVQUpwT2hkLhRTu0xzxAe3uS+g7EXMgyml3p/Ey5tG1LVD1KTVJgWWPy9NN0Z+6ZK
	TxpIQ6wWqljaOhidc0lmgiyExUrO09oBe+dseEtghG16cZ5WEP79N+QkdhX1FzJ0muvFC2DJdEk
	FLoyw2wNkD5Rv+EJlNl28nxyZ3FaXoO5Ni5omnEP91H3JAVf9UvHkSEZ55BYdQBfoaP0S/0E9W0
	goQt9eW0VTZ2P0lqS0QeCi0XXMb8AbT5Au5sW8ZT4QsEWGhlI+I+906PUelZoNpnR7umZBAjtyf
	IUXT/K4ePxtJZVcTTqtt2v5CeRBxHLYzfL69tHQ=
X-Received: by 2002:a05:6a00:174b:b0:886:84b:3e92 with SMTP id d2e1a72fcca58-8de2e9bc391mr9997544b3a.56.1796647729506;
        Mon, 07 Dec 2026 04:48:49 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:49 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Mon,  7 Dec 2026 20:48:36 +0800
Message-ID: <20261207124838.434594-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207124838.434594-1-jerrysteve1101@gmail.com>
References: <20261207124838.434594-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_044850_577887_609B5660 
X-CRM114-Status: UNSURE (   9.08  )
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":

