Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479AE606A685
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 08:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3OLwegxL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hz7SO45R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=faqSJHmib2Q/GzNTndIz54aQylUQDAU7ZDyOVUkf3IY=; b=3OLwegxLDCzIQWfd7Uuf76kTiE
	XfstvqjztMsqu09YPH3Shk45Q9Fn4pvJ0uloglh5tgnXgojw13fOzsVd3WYuT/4GOzvIOR7P5WnBH
	kf6kjJSSSAZXfg2eDnVKpMxni2WAyaUxxqzPFprxcets1E1E3m0y9T9cTd+/pfLcpTtLVRys95qfF
	sye3FFL86DNq+pD42wtWx7ZVrn/PdAElMMJPz2YN3Okc+sRAi0TD8nFfWLeVDGeU/03O1XXqtpPBQ
	pkBJu1W58rlqpyWz5Xugg4g4jB4GC3/fOLLAxFAW7X0F6RaN0PUNGRxXFHwMOgiWCxvOiisERYP8O
	K89+BCdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjBpy-000000074Nj-1N7A;
	Thu, 31 Dec 2026 08:48:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjBpw-000000074NA-2dpN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 08:48:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0EDDA43AD2;
	Thu, 31 Dec 2026 08:48:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798706919;
	b=pfERVo8pqqBiHhBcdSB+CJ//1MzO6lTTnN3XWwFFpTRdxpVIbWz3V209D8p0b5sV76tR
	 RB9R9z4Y3GpWpgtho35ZBtxGNUslSV1Z9hFAbnnjP6sVs+d5i8dMobR7w9BgBG/wRNEfm
	 2uuavp942HCky8MXYDrm2gn+3RtLL5y0PkS0PU41Dso4U/fjR+3v7qkKsiM9YBtDaWtai
	 1YAPtTUGCLpTDabl2oRxcBBK96wnnKQwdezXHHWd8p989Q3NBpWRgSzCTUoP+GrXQmyiX
	 SgJobCg6VBLyxP8816sAJ2e3wImK8vGcHqDT3hVhf77ad2zUJ8d8lA2Iq9dmtj69pZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798706919;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=faqSJHmib2Q/GzNTndIz54aQylUQDAU7ZDyOVUkf3IY=;
	b=NnD/DfBOfR4O+OweZ2u8ZlDlE8TOpVf9L7C8hoFFq79tn8cAtD9LlRmhwqU2oM1JxteF
	 s8opdttqM9Myyrbujk8iWbO3z24eo4S8a7FeX8ej8sfea6ouA/i8vFTQIhHvsYQQbomI5
	 2ySYHzha8evwbx7WD6FVSDZuRpwYKxMbh71YGv1ex4qgxwStN8brUaopovcH65jJGmaem
	 5hfG+0+YteW0XEZ2V1vfDvCMF8phs6Iemlz3CNQXe/QsnP3hdYzc65rEr+82I4CQb1wq6
	 4P4wksqoSP4V2AMmqAwUPwzLfEeZlUekiws/c+IhL1GuxSWLhKmAqqh/qRzKUMCLIJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 662511F008B3;
	Thu, 31 Dec 2026 08:48:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706919;
	bh=faqSJHmib2Q/GzNTndIz54aQylUQDAU7ZDyOVUkf3IY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hz7SO45RTiVC4OEOYKdII252CTpJGEP4k6sGIWLBh0uLNKFwSNlcVd+gTFVyg8lOj
	 HWRpQiLPFb2FtPaFZBGRNfuzv3EwDVgiGQ9Q/EopXrSY2CKSJKBEvLJKFYhFaUWVtr
	 svo/UsSdB7gWXzmnHi8CNvi2/PZzYUqUENnZmq/7uxhDrLCQDYoLPAmQlU/MWnRXEd
	 QiBANhm0eHywoplyL0bFErQdzh6Pni7Q/ug2e8TdnyA8lQE82+jrWF9Lb/QA8rAYeN
	 IcQl7f1rN4n5QUqgSxdhnmckR7GfLaYSkTnDHTM/hLA4JZah+Yk1ZBLoFWTTqTFr71
	 Z4GxEhhM5g6cg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E694A58DFC;
	Thu, 31 Dec 2026 08:48:38 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Thu, 31 Dec 2026 16:48:30 +0800
Subject: [PATCH 3/3] arm64: dts: ambarella: cv75: add the SDIO IOMUX window
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-cv75-mmc-pinctrl-v1-3-0584847679f4@ambarella.com>
References: <20261231-b4-cv75-mmc-pinctrl-v1-0-0584847679f4@ambarella.com>
In-Reply-To: <20261231-b4-cv75-mmc-pinctrl-v1-0-0584847679f4@ambarella.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
 Long Zhao <longzhao@ambarella.com>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798706916; l=929;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=8oKu6DbDfvR5KOTs0vlc/mGL8d4fp0Jd0wbQ6tOmME0=;
 b=fzbtbfgZLB3yj0TxfvdDd6VU0iJyQZCWY5bBB+x8RqkoE2Ro1sAFlcQd5sxytJ8cYGm3q1wyf
 kVyya3+sMnjAqcgicDBF4QPKcYRpYvKxBw8mMN7BDqvGCY8G6LmCYMa
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: longzhao@ambarella.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Long Zhao <longzhao@ambarella.com>

The pin controller also owns the SDIO IOMUX block at 0xe4011000.
Describe it as the second register window so the SD pin groups are
programmed in the right block.

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
 arch/arm64/boot/dts/ambarella/cv75.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/ambarella/cv75.dtsi b/arch/arm64/boot/dts/ambarella/cv75.dtsi
index c36b6af48237..0222d2e031f5 100644
--- a/arch/arm64/boot/dts/ambarella/cv75.dtsi
+++ b/arch/arm64/boot/dts/ambarella/cv75.dtsi
@@ -87,7 +87,8 @@ uart0: serial@e4000000 {
 
 			pinctrl: pinctrl@e4010000 {
 				compatible = "ambarella,cv75-pinctrl";
-				reg = <0xe4010000 0x1000>;
+				reg = <0xe4010000 0x1000>, <0xe4011000 0x1000>;
+				reg-names = "iomux", "sdio-iomux";
 				ambarella,drive-strength-syscon = <&rct>;
 				ambarella,pull-syscon = <&s_scratchpad_syscon>;
 

-- 
2.34.1



