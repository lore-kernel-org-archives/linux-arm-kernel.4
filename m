Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15A0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b2riYjmQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tf61xi/A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=; b=b2riYjmQeWHTir
	wIFKnmMApVNMdBlk7y/0Ai0+AiWqKRds4PBLGvNablAWd6FgXZK2QMot0Zq8dUXjK/iW+r+wv1wAV
	tmzMeLlRVc7baVGBLd4ZiiObtex7mAWuJuKDYoapNlq+UHLukyde4e1HJUkt3tGEzkP+gmuvY2A+0
	uLXRcP8ZPvlhlaaaUBQGHWj58NMwxXBdCSh8boXt666TT81jc4OR36SryVW8R9vKhMI5mDIWl4B2c
	TXX6692wZZWODOcMZholtHW0cU8l/p8K5XARVTBoQCco5LyeC193RNsXDKXAAzdlBe16rqCrQZPe/
	PSL6QcQFv1MIN5upMDTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5o-00000006sbB-2L6x;
	Sun, 20 Dec 2026 23:13:28 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5Y-00000006sLf-2Dp0
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:14 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1333141f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 15:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808391; x=1798413191; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=Tf61xi/ARcH9p0ttYjuq0O/Pr4UEO1l2erc4lDbzaloAVb5sfScAn+/U8J/YwAxJIe
         X/7bZ0TGF7mzQnP94fmj5qEbG75cH4tkCfhBpIsVjM90pjBcUfZ5H+c2gJxG/CzFyijw
         WSA2vsPkx5gdzw9qaVpr/VlJ4nKWkCl2rMymp182TXTAQPN4yIV95F80UN3IegR0KWxS
         QeOe8Uq06Ctc9KTHhaEj6tLjYsjI806Zz2MVoRXGJfx9rW0kJCGmNNGc5OVZzHytAFca
         KW0fR8quMmYI6A0qct+ASalgmiW6TZvSSAd4Q8ENVhVpbWMnsFJWMG3wrZAszDrN8dHv
         j6dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808391; x=1798413191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=2SQmxaOgXvLgJiZNvzbL1p9kDmAzqBF7lrQPRm6pFrvhZdWFb5syUg4G3xvzZEtgM9
         a9dXHMpvacqT0sNIOIuKPX7zsN1Jg1b+a4ShA6kPqpOpTRbWQSUEqNC/enxfeY6liKpH
         AzuSdbtP3CjvpEhe9v13YeaQeRrixwnfUJrUxKGeCuwP/IF/GQhJRfTY9A55uWFxokBs
         BFRTgnAUAjCt2cUPmBv+AXIGRciNNScFPOJt4OiHfRthvBr2YcUHgnaZeFlKsGS2pMaB
         7PDh/wPYIiSR7A7HM0J9VT9lUUPHxgn7vtHkJyi3w3UciU8mvAJhrvgexpbO5aWjhYbr
         PV1A==
X-Forwarded-Encrypted: i=1; AL+hErGK3b+GCIr9Ext5xRmjDzjA/wz3UFfVKy1kxvGZXZyESiwToBfwjVTRYQDmSUSlZ9bEPdKJWMYS2zqwMfRcDs7j@lists.infradead.org
X-Gm-Message-State: AB4q+uHLSE74kaaA/zZ3sSsfLPoHjZTUEvtEknlGePie+vqnW2FR4qrd
	vFl/5bxyyIdEVTbMTkAsNOHWyzZrEt6X4za/0eaB0ModuKm6gG7AhCHk
X-Gm-Gg: AZFdTZfUDe4YCpwpmd+qWdk3S1h9/RGqjUd3kLS5rwX/ivRSn8dWxo/Tt+Ft4hsDSYr
	AWjWSd/Hqguq0jvFr5Pu4FlFbMdweSqh4TOIKRS69BhAkcKVUMX7IQyQTj0t/cfxhFN3FI2/DDT
	s36Tr3s5hdUnX69R+Q5qQbiVxqv0uxGtESmsRZ4isrp92zuih/QoLMC9oK3f8vjOj/u2EjFPwjO
	bi+LC3zRpBjCwXwZjJbRcFOujrQTqRMpV7gdDahsf16/0ZsR5hV2i/rOLvo37Vl7juUOLNprkOh
	obVzYbGC8WSvFY3+BkcblfQg6m5MzH1yctcDJ3ArcWOTJnnonV87BuPi0d7YCVrZDQac0J/EHmI
	pINFNeuqqc8YtCiawvjTR7Hxias+9A9kNUns+Det6fEXIGC37fqR3AY7D8k59rLiJ+OTwH0j4rR
	6QHqX5RPMY8rxRyMaY14aoLQNaLHSXB04ODa8o0yFV5oI4sH0XWX91xXoQrVbbjQZ1+lByUHe1F
	S0f0ulTxkuZ1qWI0DsPJmbNdsRWJEYIUJB9tRDUf3UtSeNwUzXBHln/s7L66u5Y3J1I8Py9cwHJ
	en+i3E0Oqljz6xoWmOZccNDBn757qoYAaiQwTrwIvNr1FRrX4SKTqPZxpyDCttfHCdcq9lM8tmA
	nkqVwCBiugRneja15xYxCYjU3DNUiNYUHN2hJofigoofVwg==
X-Received: by 2002:a05:6000:4519:10b0:4ef:83b3:fc0f with SMTP id ffacd0b85a97d-4ef83b401e6mr4271165f8f.47.1797808390545;
        Sun, 20 Dec 2026 15:13:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:10 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v9 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 00:12:56 +0100
Message-Id: <20261220231308.40951-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151312_590648_995E342A 
X-CRM114-Status: UNSURE (   9.49  )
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5


