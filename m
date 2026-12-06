Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4695B606A681
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 18:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2veGVmZj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWWs09VU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=; b=2veGVmZjTt+kV1
	tyFIllsJYg78LCRvzlY8fpmtpi9E7/+p2TFjjsxcqAGUIoCT6dWmBHFt85plHLtYIPIOmA2NxyuoI
	Y38F0god9QHXTyUEkNdUux9Rytz/owvoibZbPj6IVcfEnWQa4gBn0jTESHpMpHuna1XMk9xPA8Hzk
	4nIF1t6KJY/7UZlYR2TyUjCTO+VscWc1hF2E9G/fRZHdT9YkSmtJtYT3M6D12S289hP1lcY5xfcSo
	JtcI+8uuude799bzNlI4TTbhD8cT00vYfQjvN1g3mLXhzTyjK/EvLRXbS5ZMmMAQp8ZxDzWa1XIUd
	tQEjWbHycTNkTxBbz4eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGuP-00000003vcV-18CJ;
	Sun, 06 Dec 2026 18:24:25 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGuM-00000003vbL-1M81
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 18:24:23 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38699cf08dfso3883543eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 10:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581461; x=1797186261; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
        b=EWWs09VUexS++Ugtv7jeTJmLCt3at2GyzujKWq/D/dr0nVi+z8XqQ8TcwvfeBSL/TR
         2TEuFugx6szlgKpB9lgMZcILNMn9fgi5cyZ6+tASjOwQSvFViW7KTeftsngf19cqOQDN
         sThAcorSkybnPUNnFC+5pMjfRueI//tLca+vT7jLY6utov8o+Xyg0tQee19nl3P8Lwe7
         +JgMOyxIU8wKbA7306ApB8Iqd7ByYes6Q/9Er3W2//3iyUUUPzS410WGMOeKmQIh31dr
         XokTdiCsaos7rM66lt0jAx1pUrnBdZvlVcL7iBMU2K+gzvFEsSPOU9D0WR29eaL0dZJr
         wglg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581461; x=1797186261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
        b=KNbIdSARi0mXYPUS9OcyG64hN4plsckRny4d/+7PmZ7ReahHt7QormYJ7is42fPryg
         XwYFmOQTGA2weJYLi/8cJq8sopYuXisymZhkJHbgQDJFb3/IIwQD1FpHHPl7gwX5DGlp
         gnhLLfAbQe9xOEldwvPCpkLqyeDC1AvNc0dru3ouR86W1OdHryJyNtYKjJUOQdOK9fIN
         Fhz76emwb5nAF7ngoJqBPwpE5xPePnhVGxQ5e4ei7k7cwjMOrobCDPemqTF7tnCyEe81
         B05FlC0yUN6K2fUgjsLkAn8oz2F17D+51usOAMhAgz2agDAKnZP5T9ITebEtVjL/BDjt
         dK7Q==
X-Forwarded-Encrypted: i=1; AL+hErF2eG0qhxiKSLUIb/7Cwda46SByqLLfPKk9Fp6QNIlx0YmsXZTumG/+2CopnX/XGwzkbCdEmOuempCyh06vVarl@lists.infradead.org
X-Gm-Message-State: AB4q+uEFBtxWasS9W4pk+3gRInynUcM9YI7S6RPUpinDos8ABzSMZSBu
	BEyEGx+xSZzRF1TfUzIAuiMoP9pih0Nd44AROftcm7UwmoS6KlRa/xC8
X-Gm-Gg: AZFdTZdx63w/EbBVbPYDfH5ZJLUi0mH2gkYuuHTIoPV5DEat+Zp7BxcDIHqohzGeSO2
	3t8F3diThYgvAoRXSYj9TLGuQjuBj+Ko8oIQD6WyKSlZC2Z2ncqWTuqcOCL24TQWTddCokXoPbs
	b1oYP95IQ+Be69WbRc1TpqKmX8TVMDvLvUEphf+rJa6TCCz/s28x/gfRcFWIcY9MYZ0nvSZO8rx
	xbEck7Z42rzmyWstGGL8EVj2xuVnM/LIoJFcp7XEtYLXwW+XjXA5jqDCQfcJcs2MXZ6DdOkbzRK
	t6CQVolzoM+1jzOeEfauhcFE1c2tLPHIDA7qDAK6hR9ttq4vtBK7ID1md7Ms9sx6JTw4e4txC07
	Fk7d/zsiI9D7Z/KNy7KC8eU9Mt49p3tbQKJ3JhlZxUC7SzVkrM01kZ8PKb0ZICByIUq4Lm+5r67
	un2l4nl/Wny9BehkA44w69bTOCCCuHI1G/sArQXOuNuhAiqgook1Z1HNUc6s1skbBGAI+XncsHE
	HUcUhzhRegGdQH+XOOWOCsDaQwDEHDEfIKPU4A/ph1IGRQYqetEDdtVLTRFhcmT2yyn591xigju
	i8BCaYdZLySdbpcTlxaJzROaghwMnKIdhzaEtOARKA3p51M=
X-Received: by 2002:a05:693c:60c6:b0:387:428e:611e with SMTP id 5a478bee46e88-38752147b1bmr8857530eec.23.1796581461450;
        Sun, 06 Dec 2026 10:24:21 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:21 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 1/6] dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
Date: Sun,  6 Dec 2026 23:52:59 +0530
Message-ID: <20261206182304.105150-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_102422_366413_7DEF135D 
X-CRM114-Status: UNSURE (   8.29  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the compatible string for the ASRock Rack B650D4U BMC,
which is an AST2600-based server motherboard.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index dd7996960de3..ab46a828f9af 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -81,6 +81,7 @@ properties:
               - ampere,mtmitchell-bmc
               - aspeed,ast2600-evb
               - aspeed,ast2600-evb-a1
+              - asrock,b650d4u-bmc
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
-- 
2.47.3


