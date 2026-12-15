Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF1D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hOZhpTMF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=aNP/Vj8u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=; b=hOZhpTMFuIQF/w
	8WOoMyM1fCKx5Cb3ZCla1nvQfs5fpu4exortm7llArLrCnwx8cqgg2oSh8bzNY5APQ+vg0IrhDnDH
	fJH+XeBkuSGicqbjEGKHPlheVtcDi6IyKfEDihAyLHPBLhDC5ffg6r6KiKD5yLX40M69py3eKGCo8
	Dv2CM+jv+cm0D7ki9gabVy6RccuaGougd1tOecQJWs+Hw9ogtoKVcuGrUs63rAuqt/dyRmFuyWZhy
	zMMn4leAMTYxuvQv2IB0mcJ95Xwf3w2WhJGspCfRfvfc8NkXYZrGduIEdqNdP1+hLd//8f2vEStJD
	fugnUYFAeDKdixYXCjaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtc-0000000ABC6-3q36;
	Tue, 15 Dec 2026 10:36:36 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtO-0000000AB0I-39TY
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 15 Dec 2026 10:36:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=; b=aNP/Vj8uV3BOAKA+Gl08Gclx0F
	QubJ06rCqROVjVJzi+VdtMhYjF8j0WFc3SMW3OX+SrniBRIrrWOGQL4Pb8qWiwRF2Xz+ytffsBN/d
	s3u0sFP02wBcwjTIHce2bz3ZS5gbebV5TeHxAO3p+Ka+EUqAY75fNP729NfnOpm2JyQm91ZDYhVSX
	CKgcltveGPUBnFP6GGe+Jbwk3f0W2CHXAtU/MuS0R/ZlWnuEl+V1WSUEfIKZiaHfMKa8GpUN2m5Sc
	QepZ5fLR2DA+f5dyV/I5AyqR6azp8ecHTAF7Zfn9/H4ON5F5R6Lcc2o/bhTW482TzW218ey9H5YdP
	6STBXkZw==;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtL-00000005VDO-35Ac
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:36:21 +0000
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so387359f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:36:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330977; x=1797935777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=;
        b=aESE+rDqcQmQ56EJYl2iapfoFVXPbYHxmy7UgmsA6zmSY8Dybk8qxd7t1p4Tetjwx2
         e92zryfqx7jtDwpLjZhgVOifAZMh+2Jb/rE5lLlelvhoLL9d4QcrENXTd5DCA8JVtl9m
         +Bz/llAqonBm+As/1b4hHlPbSYJvDBwDu+wyfuj80DosOG8ttY9l/FBb4i50GuN4S1No
         PDjxye6321zfcYPMBL3sijV3B4tUCURS+njBIFeio3lFZabAH1dYbgdkDxSquK9wCel5
         5JpBhYsJLtIvlG5T629Grw0921NUIuFrYPB2sMvnFFNsblbEeoZEiEs9AxUzakrq2Jth
         nvJQ==
X-Forwarded-Encrypted: i=1; AL+hErFhILQDoYPvKYVqCFX+h3yA/K1vqF6fFP4NqOlrreSr9WaOUX9/z2+Uh+j5Kv9ylJ7dt0YrqWzI2sT0cWkSDEV4@lists.infradead.org
X-Gm-Message-State: AB4q+uEG8UP2E6JfX9vYb2BPS9BMY4e+hvKtDaf7EdOyGylB/yyxqC/U
	rg/vKNwOLBnAmS37hwzpgiwTOtEXHhcmnVnsc0bcnDDH9WzNF6oZB6aU
X-Gm-Gg: AZFdTZegPyE7MNzVQOwgVPWyws/cfkcdvOFAEWwSpZYaC6zfba/aIy0Z75I8BkJIMBM
	FE6Gnh1AwJNFIJzcgDpQXU7NsJ38P0YrLiKZctCrdzdbVx7HxOMewup8SsJYyWfMZqY3arTsrJS
	D2q4v3qv3pyYZfj6cd4zJV7cSp33qEfVyBtd7Vyw4yMocya54lbdlD26yVjm81D3MX7M+9UbAvo
	XlAH/hB8+I8Ipdio3BsandV00WFhLEDe8xyxD0oUamEju1paLpKvJTZse3nEA1eHinb9rubffzi
	lVGXz4OaK/zK8JqP2jQYKnVc5w+nH8DGmMQzgfIwAGWZ+i9Os8aUMqTHGxKAwdvs3mE4sed45fY
	Dasjzz82LP0Kdg8yRz7LqwzthMXZemHW+H7/VJRLMYdRfCGj/F1zBpGcMka91ih0s8vSiyBZzRz
	JZfWzV8oXS0QMaco+EXzIqBuy001UmV6ufJsK6sqL5pLk7L16AWJHUbBk+GtMOYknx3pR5uAReG
	baiTkxouCw3hnqOQgBzG78lAf7SdFsZ1ANENY2UZEGzvBfFEgLqcMwxxsCQgnXsrHosszgXkzSO
	AJw2L6a3bLHXGCoscZTMQnOyrHIoAUcMlXCEdmVesNlYzLYdrfO6uqJlfVQtjXSL0nDy9dMIq7b
	mt2n81XAgB1b9ek3PjlAjwD5d
X-Received: by 2002:a05:6000:3c7:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4e92496ecd0mr3034441f8f.28.1797330977207;
        Tue, 15 Dec 2026 02:36:17 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:16 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 3/3] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Tue, 15 Dec 2026 10:36:11 +0000
Message-ID: <20261215103611.49320-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215103611.49320-1-tanure@linux.com>
References: <20261215103611.49320-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_103619_967517_D3FCD096 
X-CRM114-Status: GOOD (  11.15  )
X-Spam-Score: 0.9 (/)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7ebd0cbac227 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -337,6 +337,11 @@ khadas_mcu: system-controller@18 {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &nna_thermal {
 	trips {
 		nna_active: nna-active {
-- 
2.56.1


