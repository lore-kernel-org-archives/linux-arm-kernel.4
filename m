Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C704606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yPOYK+Ie;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3+FB64V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AQezZ1vBLAGuZtwXMrp3th7VH1W4syJsi5F0WkoXayU=; b=yPOYK+IequYHnX
	aDecyW1cUaIP+sJNWCMBLmGygvNxLEtWWERo33ZiI/2nzUqS508Wveo3uILVE+TAj1AK4/kyj7CHy
	mPb0DbB8ziYyxxD6g/p58V6qciqR6RcJfQb8UfFFyd4pRAkuG88jDH6ZTdkIrJb9eurTyWKbx2wTv
	gmC31Jpwhk5kn5bqWJLhgSCV/2yhuCXRgnpK0Q2m5UWLwppdnaX6ypHY487O/t0nTlWdKoN781aM9
	v6B8nYJWxn82/wdmqzP5/inLlFxGb0Vl+PUlUzsyb6rwQC0ovE9MlNiH2H1FgsoWPcEcFM70wVxEU
	S4vMTe+UIPdiZW2gTz6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbir7-0000000GIUS-2K6P;
	Thu, 10 Dec 2026 18:27:01 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbir5-0000000GISZ-2C0G
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:27:00 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4c84abcb549so46994f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927217; x=1797532017; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQezZ1vBLAGuZtwXMrp3th7VH1W4syJsi5F0WkoXayU=;
        b=W3+FB64VGRMOQ3lJQ7ULp8f0zQZHXYUomadr1Kfde2a/frhumBqz26CdAxUQeEfh9N
         /bIyTcAKC6FGttG+7xDmxcWWm9Jvrmsc0M25ap6x24H/ZlnD02EjzpGjBaola1xoxeHp
         xJoy0bMg8YUbKstpZLOrj+VtTGf3HSYybnNl/vdsjoF/gLAMAqBB0NzC1xvUv0ndkoO7
         124uSOm9vsDK7LKIfnIgxfX79HMwaTx1DmqUVF5eqXOs1ttd/E1dSpIEu/x2/+hkykrk
         BbILkdSVMmYEU63JFqD8KsX6C6dpXGEy4+M9bD1nZ72xTrsSpkqyP/BIRhr8AaujJHGp
         hVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927217; x=1797532017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQezZ1vBLAGuZtwXMrp3th7VH1W4syJsi5F0WkoXayU=;
        b=eZa/KGJ/JJTZAaQ2yTijWXpcaiWfAtmZlKIBFhEqb14N+5OAHXtS3/tDwZeuzwLCNF
         v3M6BTlON3Ei0u2pMDyMpvf5woVb+SDNPxEQp/Qc1p4uHEciMLB3MafF17Ug/sEg35sF
         KNR0XFMvMB2RFV2QFNOBgA+vuLDTD1xc+tTfecJytWc/g3IYhIJ2iP25LahWOa+VBcCE
         3LfOzArhsn+Px2G2TKl0DnW1aiH2PRHqImEgxiHUM23UJzjmsDP6E5+C0LT3i/mOutb6
         pxCJXomuU1WV4zYWYzB40z6/kbmMhXegbvc+krORLc7X4ltbP5FkcgwpOzBZZRrqf9Dj
         Y+Og==
X-Forwarded-Encrypted: i=1; AL+hErHkYoD6FAyhM7K7SovlXc6pOIHFg3cFh+QudhPZVg5aNfruoTLri7AUhNW7F3wrT+BktH3uqi+VZB83dtJzY8B9@lists.infradead.org
X-Gm-Message-State: AB4q+uF+yCNp7Ajtb9jr4DSx1H0PGR1EpJmO8z+SdDCbVLZnWOs/CRFJ
	+MiiHQBK1/Z+Bh3eme9EMXVq+olx7AJDIPbn2iJWSa3SMyQlabPpFcGG
X-Gm-Gg: AZFdTZdnIeJmt2NrHptKpN8eM7ReibHz0QZY1X4dl6vBDw1rXGlCOGXS4wuStWNgwmz
	eRSRuHsnOJNQKdx09w4814ujWGWB1RO33Qz1dseGdPm8HFsf7U60S3mL/zD4gKalu2/RO5M/hmc
	PF3YIOepX2gMwvAW3CJDS/CPinYxQ4Vcec+3hHV+v62Tr/4qB3A0s3gGJ/loXvLo7z597JhNCQA
	82GCNHXE2Yp4h91IIZJo6LhdDO96jK9kRYRpYJ100TQ3ZmOYS0pLFngFY/SFmJb225JDNzPUc2P
	DioDbPpNHjU9WCcWuBsP8TunlbRbrhujxqNsnP/JUKaI58/TL3nn/Tens0AmDZ972RoR5l51Wlg
	/EtTCTmTcmpUVCPp/5gdYRavzAiAlCuf2huWNCeE6B9N7fSuUdmJmnWN3O/hpbpk/QihfFPOtGM
	GEL4QneN/Cyfml+Mfq/O9lau4gMJO1CQJBTswNE5R8KzTOf5TLY0880ySJQN1Twv7SlelZKFdlA
	zsjXcioS0rpQ65qQAyV9x9g7HL4D3Jql3PDQrKZNy3oFqMgsw9QzenmJRelIQ83OKdxFzEDxbF1
	PniRPSIzV+66POCsQk1czfN9DJjDkgPgKaFVVjLQyiAXOKVb7qwljdEI+yMAHGVwSjHxKreGhMX
	K
X-Received: by 2002:a5d:5d0d:0:b0:4a9:df02:6040 with SMTP id ffacd0b85a97d-4e33a14c8aemr209001f8f.3.1796927217379;
        Thu, 10 Dec 2026 10:26:57 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:56 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH RESEND v5 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Thu, 10 Dec 2026 18:26:19 +0000
Message-ID: <20261210182619.377618-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_102659_575204_6D0537E9 
X-CRM114-Status: GOOD (  10.63  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The binding now lists one interrupt per implemented IRQ bank, and the
A523 has no PA IRQ bank. Drop its interrupt.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interrupt")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Acked-by: Chen-Yu Tsai <wens@kernel.org>
---
Chen-Yu asked for this to go through the pinctrl tree with 1/3 and 2/3.

 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ffeae..fc4d714a96ea 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.53.1


