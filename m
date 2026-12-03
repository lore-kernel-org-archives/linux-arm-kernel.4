Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A64F6072C67
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ssi0uY0V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bnPyiZYj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NL/Ep5KI7UG56kKA/JnbqRU8tbkh6S34qETNMKDF40Q=; b=ssi0uY0Veu5+hB
	2asQ60Y92HL4LcrNUIK4ve3xNhLxZmPM/vB4fjqv4CIxy7Qm70NMEZ572rhKEmoMWPGmhfVua/Djc
	iWwEPWGc4QtEZbanNKWMC1/toltJLIwm6lvuvXG+oAywT6vBJAMzvPFpCMV5kAU8ZUFNHjJl2JCWF
	Eab7Lb03rGezfBPNhqbMguEWHf7UWPAWRPOB24jC53Toz9su7c+STlN3c/QkkKG+rcV+7s2RTx6fw
	sBSolrLvr9jSBxJ9jsajmySb8VgDgPJN3pVw3BvltpW3usyPuhliuZ5HceE/UjwyKIvhT4Fptna+u
	kduBrsdHl7ePXXzb9tuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8I7-0000000F2xv-1YYl;
	Thu, 03 Dec 2026 15:00:11 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8I3-0000000F2s6-1haY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:00:09 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cc758830601so10329754a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310006; x=1796914806; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NL/Ep5KI7UG56kKA/JnbqRU8tbkh6S34qETNMKDF40Q=;
        b=bnPyiZYj/6rcPs4+kFRJgb2DKc+irzO3MPYK9u4Kl+KduuYH3kz9JAEa6u0yrkK3QM
         0d09nupzS6kK5eId1TMetBwrbktI6IDYGFN8Wkv8pEcIb7rH77C9zk0NXAVy3c/Mp+WC
         02cTMXfyHcMnHzTr5/eMkiNyiGJYjoHmfqlfNB5yjy+9GrEpbHa8j4q2XCv5SuAT9Y2V
         NlzNYCda1SmaU8HhjUNPd3yCcGeLKzPSrxPQrqminlDISTqZhaMseOQb3zgWFl5XMcMl
         BCFDnPaR/lhYg0XtXBb2QbmZijC97apscffYXoAWSr69UPSQOh8JxBhzSrvwjyw2cHng
         Wytw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310006; x=1796914806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NL/Ep5KI7UG56kKA/JnbqRU8tbkh6S34qETNMKDF40Q=;
        b=BA9u3dws2pB0aU22fyr6jUiFZNcooYZ5Bg5IF9FSpz5W8hvD6vTI0JK9G78xPO6Dtk
         xfdNqqsnwlFpgeT0kNtnR4c4JWZZCfxTgBnoiYBk9wCGiOByc8mBNZL3l5wfGU7eqMej
         QCmyiSdBmnofmZRn8aZU/Dw8IUVsw5WV2g7b2tHEdmmPQokwRafFvnyzbCKhSirajAQH
         ZRn1vR3rvI1blsxbjKrZweBfrqcdSz5sB34AANEWp3pyip5tiQXy/kOcstAoUiPjVHo9
         Xp9QbliRLfI8J1o78WKJdx7xZG4WNAFOW4XGGRTRsiYvT37s9DOZ8kkwlOViaUqtEOU8
         JuNQ==
X-Forwarded-Encrypted: i=1; AL+hErEIWQ+qDpPhEphEUEeOkIlLVQVGu0GZlXoXA0azBTcM7HhRCyk0lvT7kNrnLMPPkzlt6y6CDsavJ22ubR+vJogu@lists.infradead.org
X-Gm-Message-State: APuU4Z8IshfzpW8htijtOdiF+mHM+XuqxYx+u6D9Sd/Bck8oqW21f++t
	TUQG38ex68PfB0a6HBPULNdTDFYIIqaJXac8vFhoESH/XQxy42p022P4f86NRLOJ
X-Gm-Gg: AZFdTZeOOQnHg+8wQJ6EmEIhoG6DI4J58n0ZGj04vwtunwVLFR2OMdbGTRCcQKtZ7fE
	Gf3X4ZjxcQNMV30X3TRz9uMQzp2seQMNx01poCBdIZi2/C6ag4yq1KuFBM35y9Y1c7m8ngnhNXE
	IVG+HxpuYMdFTE9WGtGZp91sceV82VpzJw0tb+8+TEUHbNM/1FQjvmAGO8vnENVHim4HuD8lxi8
	2PDjHj4gqVHggILcp/ZslI7HDD74wlomILhxn4cpS9GiCAHazqs4LwKXcd5kapBhCac/83jiC78
	2bhepLKt82jdC4Ezjt8L3bk8l9mRqkf9Ai1NMlF8CAXm4VpakbnVjCLUrPkj9fTPoohV6iUs+Ej
	3uWiDpmUNEXuXCX75c5tnvRA3IIcUJNyL+IdW1JWbArbyBV3pPcmqK5lEt7nZkqxhhf2aG5J1Yu
	p0N9qrJTFAxBrCtwvlZ73QlFnQD2YHmFhmhGrkdONfLKUIgIzQnVC9GN3R8ztJTFmkDgI9GYZzo
	cnWUQaZNwbku//ONE3my/z4NfBBtlbKa0q4gzYEc939pjaZBA0mOWyRSjRN+vHwPwtPT8Vsn3kx
	/0ttSUrpg1JkyMWGc1fLiE6M1hQfQa8Eli1m
X-Received: by 2002:a17:90b:2c84:b0:3b4:a90:7f2e with SMTP id 98e67ed59e1d1-3b41c7c4e5cmr46517890a91.5.1796310005558;
        Thu, 03 Dec 2026 07:00:05 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm4713721a91.5.2026.12.03.07.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:05 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	leo.yan@arm.com,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
Date: Thu,  3 Dec 2026 23:59:52 +0900
Message-ID: <20261203145953.1889-2-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261203145953.1889-1-26rote@gmail.com>
References: <20261203145953.1889-1-26rote@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_070007_513636_E9687249 
X-CRM114-Status: GOOD (  10.68  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
CoreSight ID registers of the Kaanapali DCC TPDM hangs the bus. The AMBA
bus reads them to match a driver unless arm,primecell-periphid gives
the ID.

Allow the property. primecell.yaml is not referenced because this
binding also covers qcom,coresight-static-tpdm, which is not an AMBA
device; primecell.yaml still sets the property type for AMBA nodes.

Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
 .../devicetree/bindings/arm/qcom,coresight-tpdm.yaml          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
index c7301f1b28c13..7eb49815c26c6 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
@@ -83,6 +83,10 @@ properties:
     description:
       Description of a coresight device.
 
+  arm,primecell-periphid:
+    description:
+      Fixed peripheral ID, for a TPDM whose ID registers cannot be read.
+
   clocks:
     maxItems: 1
 
-- 
2.53.0


