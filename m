Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0024C6072C67
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MCCN8aHt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyUjkyMA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5T6B8wof2Y9sfrCFOOBvJQjlH26bBqToo2SclkwBvEY=; b=MCCN8aHtfWVzvb
	oiK3Rl77Fk31YN2LzgZJRsbePk2jWNuKlK1L7yxA4njudvzoALaaFuSz4l8OXm3BNhz1c3nrynegf
	DC8REA/dc3exIHogork5CflUei8tVTX3q7OYdJxQao7cvpnS/H5iJQPPzTQY6P7u3UfvOpnnp8w+0
	9HfLWxgmQuWCRqjcEVlSa5OxRGrD+0SKLxYfrZh2Uucp1Bb2+YK9vQm9KKvyJ1zKevbMNZYfTDPIw
	U1T1C66dV54IEupj66sdpsmOVSd1prCi89cBbhoctjZknSeVTRAR9O63ISRk6kmFSlESIN+NR531a
	TyNBdLFBNG+ANp9LJuWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8IA-0000000F31i-25sf;
	Thu, 03 Dec 2026 15:00:14 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8I7-0000000F2xV-2DYo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:00:13 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso3321766a91.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310011; x=1796914811; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5T6B8wof2Y9sfrCFOOBvJQjlH26bBqToo2SclkwBvEY=;
        b=dyUjkyMAXfbNhr4nutrJKcBbNdetlM44p47IFwKnpaLocTlcE+5W1/R6/y8c3HasXZ
         JTJDLZwQJ3tPrFYmyolyuoBaZPa4bHbT3aOtERaeKHUIbtTge9zLRfoyf5Mb3YQrMDH9
         PIB7PztaVDZvma8W/mVKkknjLUXP9793b1VQsyjhrGsVK+XViu6/lSdW3p3MbLcMLlCW
         /iwL7Ct4bK1TBSV7YyKXDQHNgMY8L5TeBzukiottG3Alz0X5U7FOOPnoBFEuvlTtyMCO
         bpmqii69zC6eUiwPsBaCXKA4LQYRKvfsn+21grhSCbUpJQIUNR0jznLE8hM/F2TbDa3b
         shPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310011; x=1796914811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5T6B8wof2Y9sfrCFOOBvJQjlH26bBqToo2SclkwBvEY=;
        b=pByHE/97bxJqr2pEreCOzjCGr2KeQbeWU4TPSaf/lFOobUqiRxDoF3Z3O5tT7Fbga/
         G/vSwAoKU8jyTJpwgNqBl/w4hlUILs7hSHlh1UoplV1l5kw53Cu1rNep0JeitXB12LhL
         berUpurTTUIa8aByF0aDj0RXd0IOVzbSQuTOkm9yzWFavNF4hUCV4AgXwjuytKXVxZkx
         hgRdgnWUAVf+KsUEAFpHPiqq8rfgPA2XKK+W33GbCUKC5PU4nJra3YC6P76D4K9lrH11
         hyYK3GGglpk548dQVixwtGzeELztj8wqwI/3UdQNMXLNGT0aMskNYZCblepUnTrJ893R
         SNFQ==
X-Forwarded-Encrypted: i=1; AL+hErHp7pnfrq3bRAzVaGbxTBErX4Uk/Jl63AfoYQOlOAxQJ1HEkuBb/aubCcrhJe8kGCOOOZQCLfJWKyfGUHBZMw9m@lists.infradead.org
X-Gm-Message-State: APuU4Z88vsso16RBoGN7K+7Nn93lkQBkZg5PcZXK42firNi+W9NzzQy2
	8CRCc26/HxBE5lH1anG36gSEK9LEhLpsLxeK5+DvTFUOP+Mzfh9NyXKM
X-Gm-Gg: AZFdTZfmvKaWzBaSBy7DPTVCtpqnVxnyqZtJ3S0rR01mcqrkM8yAHfKrIIF7D9DUQq3
	eH9ZUMUC2x0jyteVAVHkswTdKQCnyZV010A0UzRmduNQYx/bfjr4I2Ss0g3qMZX/ZSYhe0a31wG
	9pohKKA2XvLJ84Z5t5tpyuhN68kCd45c3TiT4S6d1n5vdA3cP7HDsrQhzgCrNwINO3vSReCmeCn
	HubbIGZUMwMwZKF35wHocutctJMqCe0OjTMN3I5RsP0xEI5oJfCxktxGIF2ko7SQo/44wzkTBYD
	Eqc4iay73byvvvYGMStaLR9YagoqWq9PKLfFrAUea32Xj5ReVdRQhb+ZhmxXHlyH2ldybNNvahm
	BtvjfPwvUhOUZJ3UG6OxiSJT4/O7eC5q13vP7/PnsPbL0eSxvjlyVEjK5AfwOqfHiqipo9+o0D4
	UkCSGUxYZE04nBPf5nzBBQTjY9bHCGfuTzKB9d5Gs/Iaz2+pN2KToc/60U/DKbeep/c6zZQfOAK
	SK4QiUv05sIzkobpwL5zGZXZewpLcDFjqk9qwbF4zXCqU6TxN1S9CBVcDdFbMVEyOZdXh28L/Xf
	kmj6N9ZDOoYfNKbJo0L/bxZAZ3Z75TRMqGMqLsTjek7Wprz/9Wcj1IJ+5A==
X-Received: by 2002:a17:90b:2c84:b0:3b0:9fbf:894c with SMTP id 98e67ed59e1d1-3b41c8fe256mr41609285a91.17.1796310010379;
        Thu, 03 Dec 2026 07:00:10 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm4713721a91.5.2026.12.03.07.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:10 -0800 (PST)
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
Subject: [PATCH 2/2] arm64: dts: qcom: kaanapali: Set the peripheral ID of the DCC TPDM
Date: Thu,  3 Dec 2026 23:59:53 +0900
Message-ID: <20261203145953.1889-3-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261203145953.1889-1-26rote@gmail.com>
References: <20261203145953.1889-1-26rote@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_070011_584686_6C881F64 
X-CRM114-Status: GOOD (  13.37  )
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
AMBA bus reads them to match a driver, so the boot stops there and the
watchdog resets the board. Older firmware on the same device allows the
read and returns 0x001f0e04.

The vendor devicetree for this SoC sets arm,primecell-periphid on this
node, so the registers are never read. Use the same value. The upstream
TPDM driver (0x001f0e00, mask 0x00ffff00) does not match it and no
longer binds to this TPDM. A value it matches would let its probe read
TPDM registers, which I could not test on the affected firmware.

Fixes: f73959d86c15 ("arm64: dts: qcom: kaanapali: add coresight nodes")
Suggested-by: OnickerMeow <277483795+OnickerMeow@users.noreply.github.com>
Link: https://github.com/joonhoekim/tb323fu-linux/issues/9
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bfb..ab87d6b7ad295 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4761,6 +4761,7 @@ stm_out: endpoint {
 		tpdm@10003000 {
 			compatible = "qcom,coresight-tpdm", "arm,primecell";
 			reg = <0x0 0x10003000 0x0 0x1000>;
+			arm,primecell-periphid = <0x000f0e00>;
 
 			clocks = <&aoss_qmp>;
 			clock-names = "apb_pclk";
-- 
2.53.0


